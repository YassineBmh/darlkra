package com.services;

import com.configs.HibernateUtil;
import com.daos.ChargerSoldeDAO;
import com.daos.CompteLocataireDAO;
import com.enums.StatusRecharge;
import com.models.ChargerSolde;
import com.models.CompteLocataire;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

public class RechargeService {

    private final ChargerSoldeDAO chargerSoldeDAO;
    private final CompteLocataireDAO compteLocataireDAO;

    public RechargeService() {
        this.chargerSoldeDAO = new ChargerSoldeDAO();
        this.compteLocataireDAO = new CompteLocataireDAO();
    }

    /**
<<<<<<< HEAD
     * Règle métier :
     * Le locataire charge son compte avec un virement bancaire et remplit le formulaire :
     * nom de porteur de compte, le montant, la date du virement, l’image du reçu de virement.
     * La demande reste en attente de vérification par l'admin.
=======
     Le locataire charge son compte avec un virement bancaire et remplit le formulaire,
     nom de porteur de compte, le montant, la date du virement, l’image du reçu de virement.
>>>>>>> a44448d5547fd53f0601adf95a44182d87dd33a2
     */
    public void demanderRecharge(int locataireId, String nomPorteur, BigDecimal montant, LocalDate dateVirement, String imageRecu) {
        if (montant == null || montant.compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("Le montant du virement doit être supérieur à zéro.");
        }
        if (nomPorteur == null || nomPorteur.isBlank()) {
            throw new IllegalArgumentException("Le nom du porteur de compte bancaire est obligatoire.");
        }
        if (dateVirement == null) {
            dateVirement = LocalDate.now();
        }
        if (imageRecu == null || imageRecu.isBlank()) {
            throw new IllegalArgumentException("L'image ou reçu du virement bancaire est obligatoire.");
        }

        try (Session session = HibernateUtil.getFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            try {
                CompteLocataire compte = session.get(CompteLocataire.class, locataireId);
                if (compte == null) {
                    throw new IllegalArgumentException("Compte locataire introuvable pour l'id: " + locataireId);
                }

                ChargerSolde recharge = new ChargerSolde();
                recharge.setNomComplet(nomPorteur.trim());
                recharge.setMontant(montant);
                recharge.setDateVirement(dateVirement);
                recharge.setImageTransaction(imageRecu.trim());
                recharge.setStatusRecharge(StatusRecharge.ENCOURS);
                recharge.setCompteLocataire(compte);

                session.persist(recharge);
                tx.commit();
            } catch (Exception e) {
                if (tx.isActive()) tx.rollback();
                throw e;
            }
        }
    }

    public List<ChargerSolde> getRechargesByLocataire(int locataireId) {
        return chargerSoldeDAO.findByLocataire(locataireId);
    }

    public List<ChargerSolde> getRechargesEnAttente() {
        return chargerSoldeDAO.findByStatus(StatusRecharge.ENCOURS);
    }

    public List<ChargerSolde> getAllRecharges() {
        return chargerSoldeDAO.findAllWithLocataire();
    }

    /**
<<<<<<< HEAD
     * Règle métier :
     * L'administrateur vérifie ce chargement de solde et approuve le solde.
     * Le solde du compte locataire est crédité immédiatement et le statut passe à VALIDE.
=======
     * L'administrateur vérifie ce chargement de solde et approuve le solde.
     * Le solde du compte locataire est remplis et le statut passe à VALIDE.
>>>>>>> a44448d5547fd53f0601adf95a44182d87dd33a2
     */
    public void approuverRecharge(int rechargeId) {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            try {
                ChargerSolde recharge = session.get(ChargerSolde.class, rechargeId);
                if (recharge == null) {
                    throw new IllegalArgumentException("Demande de recharge introuvable.");
                }

                if (recharge.getStatusRecharge() != StatusRecharge.ENCOURS) {
                    throw new IllegalStateException("Cette demande de recharge a déjà été traitée.");
                }

                recharge.setStatusRecharge(StatusRecharge.VALIDE);
                CompteLocataire compte = recharge.getCompteLocataire();
                compte.crediter(recharge.getMontant());

                session.merge(recharge);
                session.merge(compte);

                tx.commit();
            } catch (Exception e) {
                if (tx.isActive()) tx.rollback();
                throw e;
            }
        }
    }

    public void rejeterRecharge(int rechargeId) {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            try {
                ChargerSolde recharge = session.get(ChargerSolde.class, rechargeId);
                if (recharge == null) {
                    throw new IllegalArgumentException("Demande de recharge introuvable.");
                }

                if (recharge.getStatusRecharge() != StatusRecharge.ENCOURS) {
                    throw new IllegalStateException("Cette demande de recharge a déjà été traitée.");
                }

                recharge.setStatusRecharge(StatusRecharge.REFUSE);
                session.merge(recharge);

                tx.commit();
            } catch (Exception e) {
                if (tx.isActive()) tx.rollback();
                throw e;
            }
        }
    }

    public CompteLocataire getCompteByUserId(int userId) {
        return compteLocataireDAO.findByUserId(userId);
    }
}
