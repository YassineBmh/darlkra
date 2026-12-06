package com.daos;

import com.configs.HibernateUtil;
import com.enums.StatutReservation;
import com.models.Reservation;
import org.hibernate.Session;

import java.util.List;

public class ReservationDAO extends GenericDAO<Reservation> {

    public ReservationDAO() {
        super(Reservation.class);
    }

    // Trouver les réservations faites par un étudiant
    public List<Reservation> findByEtudiant(Integer etudiantId) {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            return session.createQuery(
                    "FROM Reservation r WHERE r.etudiant.id = :etudiantId ORDER BY r.dateReservation DESC",
                    Reservation.class
            ).setParameter("etudiantId", etudiantId)
             .list();
        }
    }

    // Trouver les réservations pour un logement spécifique
    public List<Reservation> findByLogement(Integer logementId) {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            return session.createQuery(
                    "FROM Reservation r WHERE r.logement.id = :logementId ORDER BY r.dateReservation DESC",
                    Reservation.class
            ).setParameter("logementId", logementId)
             .list();
        }
    }

    // Trouver les réservations reçues par un propriétaire / locataire
    public List<Reservation> findByProprietaire(Integer proprietaireId) {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            return session.createQuery(
                    "FROM Reservation r WHERE r.logement.user.id = :proprietaireId ORDER BY r.dateReservation DESC",
                    Reservation.class
            ).setParameter("proprietaireId", proprietaireId)
             .list();
        }
    }

    // Trouver les réservations par statut pour un propriétaire
    public List<Reservation> findByProprietaireAndStatut(Integer proprietaireId, StatutReservation statut) {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            return session.createQuery(
                    "FROM Reservation r WHERE r.logement.user.id = :proprietaireId AND r.statut = :statut ORDER BY r.dateReservation DESC",
                    Reservation.class
            ).setParameter("proprietaireId", proprietaireId)
             .setParameter("statut", statut)
             .list();
        }
    }

    // Vérifier si un étudiant a déjà une réservation en attente pour un logement
    public boolean alreadyReserved(Integer etudiantId, Integer logementId) {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            Long count = session.createQuery(
                    "SELECT COUNT(r) FROM Reservation r WHERE r.etudiant.id = :etudiantId AND r.logement.id = :logementId AND r.statut = :statut",
                    Long.class
            ).setParameter("etudiantId", etudiantId)
             .setParameter("logementId", logementId)
             .setParameter("statut", StatutReservation.EN_ATTENTE)
             .uniqueResult();
            return count != null && count > 0;
        }
    }
}
