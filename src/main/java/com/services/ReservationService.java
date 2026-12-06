package com.services;

import com.configs.HibernateUtil;
import com.daos.LogementDAO;
import com.daos.ReservationDAO;
import com.daos.Userdao;
import com.enums.StatutReservation;
import com.models.Logement;
import com.models.Reservation;
import com.models.User;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.Date;
import java.util.List;

public class ReservationService {

    private final ReservationDAO reservationDAO;
    private final LogementDAO logementDAO;
    private final Userdao userDAO;

    public ReservationService() {
        this.reservationDAO = new ReservationDAO();
        this.logementDAO = new LogementDAO();
        this.userDAO = new Userdao();
    }

    /**
     * Règle métier :
     * Un étudiant peut voir les annonces et réserver un logement.
     */
    public void reserverLogement(int etudiantId, int logementId, String message, Date dateDebut) {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            try {
                User etudiant = session.get(User.class, etudiantId);
                if (etudiant == null) {
                    throw new IllegalArgumentException("Étudiant introuvable.");
                }

                Logement logement = session.get(Logement.class, logementId);
                if (logement == null) {
                    throw new IllegalArgumentException("Logement introuvable.");
                }

                if (logement.isExpired()) {
                    throw new IllegalStateException("Cette annonce a expiré et ne peut plus être réservée.");
                }

                if (reservationDAO.alreadyReserved(etudiantId, logementId)) {
                    throw new IllegalStateException("Vous avez déjà une demande de réservation en attente pour ce logement.");
                }

                Reservation reservation = new Reservation(etudiant, logement, dateDebut, message);
                session.persist(reservation);

                tx.commit();
            } catch (Exception e) {
                if (tx.isActive()) tx.rollback();
                throw e;
            }
        }
    }

    public List<Reservation> getReservationsByEtudiant(int etudiantId) {
        return reservationDAO.findByEtudiant(etudiantId);
    }

    /**
     * Règle métier :
<<<<<<< HEAD
     * Le locataire/bailleur peut consulter les réservations des étudiants pour ses logements.
=======
     * Le locataire peut consulter les réservations des étudiants pour ses logements.
>>>>>>> a44448d5547fd53f0601adf95a44182d87dd33a2
     */
    public List<Reservation> getReservationsByProprietaire(int proprietaireId) {
        return reservationDAO.findByProprietaire(proprietaireId);
    }

    public List<Reservation> getReservationsByLogement(int logementId) {
        return reservationDAO.findByLogement(logementId);
    }

    public void accepterReservation(int reservationId, int proprietaireId) {
        changerStatut(reservationId, proprietaireId, StatutReservation.ACCEPTEE);
    }

    public void refuserReservation(int reservationId, int proprietaireId) {
        changerStatut(reservationId, proprietaireId, StatutReservation.REFUSEE);
    }

    public void annulerReservation(int reservationId, int etudiantId) {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            try {
                Reservation reservation = session.get(Reservation.class, reservationId);
                if (reservation == null) {
                    throw new IllegalArgumentException("Réservation introuvable.");
                }
                if (reservation.getEtudiant().getId() != etudiantId) {
                    throw new SecurityException("Vous n'êtes pas autorisé à annuler cette réservation.");
                }
                reservation.setStatut(StatutReservation.ANNULEE);
                session.merge(reservation);
                tx.commit();
            } catch (Exception e) {
                if (tx.isActive()) tx.rollback();
                throw e;
            }
        }
    }

    private void changerStatut(int reservationId, int proprietaireId, StatutReservation nouveauStatut) {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            try {
                Reservation reservation = session.get(Reservation.class, reservationId);
                if (reservation == null) {
                    throw new IllegalArgumentException("Réservation introuvable.");
                }
                if (reservation.getLogement().getUser().getId() != proprietaireId) {
                    throw new SecurityException("Vous n'êtes pas le propriétaire de ce logement.");
                }
                reservation.setStatut(nouveauStatut);
                session.merge(reservation);
                tx.commit();
            } catch (Exception e) {
                if (tx.isActive()) tx.rollback();
                throw e;
            }
        }
    }
}
