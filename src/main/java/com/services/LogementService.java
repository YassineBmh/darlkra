package com.services;

import com.configs.HibernateUtil;
import com.daos.CompteLocataireDAO;
import com.daos.ImageDAO;
import com.daos.LogementDAO;
import com.daos.Userdao;
import com.enums.Genre;
import com.enums.StatusLog;
import com.enums.TypeLog;
import com.models.CompteLocataire;
import com.models.Image;
import com.models.Logement;
import com.models.User;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.math.BigDecimal;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

public class LogementService {

    private final LogementDAO logementDAO;
    private final CompteLocataireDAO compteLocataireDAO;
    private final ImageDAO imageDAO;
    private final Userdao userDAO;

    public LogementService() {
        this.logementDAO = new LogementDAO();
        this.compteLocataireDAO = new CompteLocataireDAO();
        this.imageDAO = new ImageDAO();
        this.userDAO = new Userdao();
    }

    public LogementService(LogementDAO logementDAO) {
        this.logementDAO = logementDAO;
        this.compteLocataireDAO = new CompteLocataireDAO();
        this.imageDAO = new ImageDAO();
        this.userDAO = new Userdao();
    }

    public void publierLogement(Logement logement) {
        if (logement == null || logement.getUser() == null) {
            throw new IllegalArgumentException("Le logement et son propriétaire sont requis.");
        }
        publierLogement(logement, logement.getUser().getId(), null);
    }

    /**
<<<<<<< HEAD
     * Règle métier importante :
     * 1. Chaque annonce coûte 10% du prix du logement.
     * 2. Le solde du locataire/bailleur doit être suffisant et est débité automatiquement.
     * 3. L'annonce a une durée d'expiration fixée à 30 jours.
=======
     1. Chaque annonce coûte 10% du prix du logement.
     2. Le solde du locataire doit être suffisant.
     3. L'annonce a une durée d'expiration a 30 jours.
>>>>>>> a44448d5547fd53f0601adf95a44182d87dd33a2
     */
    public void publierLogement(Logement logement, int userId, List<String> imagePaths) {
        if (logement == null) {
            throw new IllegalArgumentException("Les informations du logement sont requises.");
        }
        if (logement.getPrix() == null || logement.getPrix() <= 0) {
            throw new IllegalArgumentException("Le prix du logement doit être supérieur à zéro.");
        }
        if (logement.getRegion() == null || logement.getRegion().isBlank()) {
            throw new IllegalArgumentException("La ville/région du logement est obligatoire.");
        }
        if (logement.getTypeLog() == null) {
            throw new IllegalArgumentException("Le type de logement est obligatoire.");
        }
        if (logement.getGenre() == null) {
            logement.setGenre(Genre.TOUS);
        }

        BigDecimal fraisAnnonce = BigDecimal.valueOf(logement.getPrix()).multiply(BigDecimal.valueOf(0.10));

        Transaction tx = null;
        try (Session session = HibernateUtil.getFactory().openSession()) {
            tx = session.beginTransaction();

            User proprietaire = session.get(User.class, userId);
            if (proprietaire == null) {
                throw new IllegalArgumentException("Utilisateur propriétaire introuvable.");
            }

            CompteLocataire compte = session.get(CompteLocataire.class, userId);
            if (compte == null) {
                throw new IllegalStateException("Aucun compte de solde trouvé pour ce bailleur.");
            }

            // Vérification du solde suffisant pour les 10% de frais
            if (compte.getSolde().compareTo(fraisAnnonce) < 0) {
                throw new IllegalStateException(String.format(
                        "Solde insuffisant (%.2f DH). La publication de cette annonce coûte 10%% du loyer, soit %.2f DH. Veuillez recharger votre compte.",
                        compte.getSolde().doubleValue(), fraisAnnonce.doubleValue()
                ));
            }

            // Déduction des 10%
            compte.debiter(fraisAnnonce);
            session.merge(compte);

            // Date de publication et expiration à 30 jours
            Date datePub = new Date();
            Calendar calendar = Calendar.getInstance();
            calendar.setTime(datePub);
            calendar.add(Calendar.DAY_OF_YEAR, 30);
            Date dateExp = calendar.getTime();

            logement.setUser(proprietaire);
            logement.setPublication(datePub);
            logement.setExpiration(dateExp);
            logement.setStatusLog(StatusLog.ACTIVE);

            session.persist(logement);

            // Enregistrement des images associées
            if (imagePaths != null && !imagePaths.isEmpty()) {
                for (String path : imagePaths) {
                    if (path != null && !path.isBlank()) {
                        Image img = new Image(path.trim(), logement);
                        session.persist(img);
                    }
                }
            }

            tx.commit();
        } catch (Exception e) {
            if (tx != null && tx.isActive()) {
                tx.rollback();
            }
            throw e;
        }
    }

    public List<Logement> getLogementsActive() {
        return logementDAO.findActiveLogements();
    }

    public List<Logement> getLogementsByOwner(Integer userId) {
        if (userId == null || userId <= 0) {
            throw new IllegalArgumentException("Identifiant utilisateur invalide.");
        }
        return logementDAO.findByOwner(userId);
    }

    public Logement getLogementById(int id) {
        return logementDAO.findByIdWithImages(id);
    }

    public List<Logement> rechercherLogement(
            String region,
            TypeLog typeLog,
            Genre genre,
            Double prixMin,
            Double prixMax) {

        if (prixMin != null && prixMin < 0) {
            throw new IllegalArgumentException("Le prix minimum ne peut pas être négatif.");
        }
        if (prixMax != null && prixMax < 0) {
            throw new IllegalArgumentException("Le prix maximum ne peut pas être négatif.");
        }
        if (prixMin != null && prixMax != null && prixMin > prixMax) {
            throw new IllegalArgumentException("Le prix minimum ne peut pas être supérieur au prix maximum.");
        }

        return logementDAO.searchLogement(region, typeLog, genre, prixMin, prixMax);
    }

    public void changerStatut(int logementId, StatusLog nouveauStatut) {
        Logement logement = logementDAO.findById(logementId);
        if (logement != null) {
            logement.setStatusLog(nouveauStatut);
            logementDAO.update(logement);
        }
    }

    public void supprimerLogement(int logementId, int userId) {
        Logement logement = logementDAO.findById(logementId);
        if (logement != null) {
            if (logement.getUser().getId() != userId) {
                throw new SecurityException("Vous n'êtes pas autorisé à supprimer ce logement.");
            }
            logementDAO.delete(logement);
        }
    }
}
