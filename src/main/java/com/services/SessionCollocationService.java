package com.services;

import com.configs.HibernateUtil;
import com.daos.LogementDAO;
import com.daos.ParticipationDAO;
import com.daos.SessionCollocationDAO;
import com.daos.Userdao;
import com.enums.Genre;
import com.models.*;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.List;

public class SessionCollocationService {

    private final SessionCollocationDAO sessionCollocationDAO;
    private final ParticipationDAO participationDAO;
    private final LogementDAO logementDAO;
    private final Userdao userDAO;

    public SessionCollocationService() {
        this.sessionCollocationDAO = new SessionCollocationDAO();
        this.participationDAO = new ParticipationDAO();
        this.logementDAO = new LogementDAO();
        this.userDAO = new Userdao();
    }

    /**
     * Règle métier :
     * Un étudiant peut créer une session de colocation d'après une annonce d'un locataire/bailleur
     * (par exemple 4 étudiants peuvent louer un appartement partagé).
     * L'étudiant initiateur est automatiquement inscrit comme premier participant.
     */
    public SessionCollocation creerSession(int etudiantId, int logementId, int capacite, Genre genre, BigDecimal prixParEtudiant, String description) {
        if (capacite < 2) {
            throw new IllegalArgumentException("La capacité d'une session de colocation doit être d'au moins 2 étudiants.");
        }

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
                    throw new IllegalStateException("Ce logement a expiré.");
                }

                // Si le prix par étudiant n'est pas spécifié, le calculer : prix total / capacité
                if (prixParEtudiant == null || prixParEtudiant.compareTo(BigDecimal.ZERO) <= 0) {
                    if (logement.getPrix() != null && logement.getPrix() > 0) {
                        prixParEtudiant = BigDecimal.valueOf(logement.getPrix())
                                .divide(BigDecimal.valueOf(capacite), 2, RoundingMode.HALF_UP);
                    } else {
                        prixParEtudiant = BigDecimal.ZERO;
                    }
                }

                if (genre == null) {
                    genre = logement.getGenre() != null ? logement.getGenre() : Genre.TOUS;
                }

                SessionCollocation colocationSession = new SessionCollocation(
                        capacite,
                        genre,
                        prixParEtudiant,
                        logement,
                        etudiant // L'étudiant qui crée et gère la session
                );
                colocationSession.setDescription(description);

                session.persist(colocationSession);

                // Inscription automatique du créateur dans les participations
                ParticipationId partId = new ParticipationId(colocationSession.getId(), etudiant.getId());
                Participation participation = new Participation(colocationSession, etudiant);
                participation.setParticipationId(partId);

                session.persist(participation);

                tx.commit();
                return colocationSession;
            } catch (Exception e) {
                if (tx.isActive()) tx.rollback();
                throw e;
            }
        }
    }

    public List<SessionCollocation> getAllSessions() {
        return sessionCollocationDAO.findAllWithDetails();
    }

    public SessionCollocation getSessionById(int id) {
        return sessionCollocationDAO.findByIdWithDetails(id);
    }

    public List<SessionCollocation> getSessionsByLogement(int logementId) {
        return sessionCollocationDAO.findByLogement(logementId);
    }

    /**
     * Règle métier :
     * Les autres étudiants peuvent s'inscrire à cette session de colocation.
     */
    public void rejoindreSession(int etudiantId, int sessionId) {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            try {
                User etudiant = session.get(User.class, etudiantId);
                if (etudiant == null) {
                    throw new IllegalArgumentException("Étudiant introuvable.");
                }

                SessionCollocation colocation = session.get(SessionCollocation.class, sessionId);
                if (colocation == null) {
                    throw new IllegalArgumentException("Session de colocation introuvable.");
                }

                // Vérifier si la session est complète
                Long nbParticipants = session.createQuery(
                        "SELECT COUNT(p) FROM Participation p WHERE p.sessionCollocation.id = :sessionId",
                        Long.class
                ).setParameter("sessionId", sessionId).uniqueResult();

                if (nbParticipants != null && nbParticipants >= colocation.getCapacite()) {
                    throw new IllegalStateException("Cette session de colocation est complète (capacité maximale atteinte).");
                }

                // Vérifier si l'étudiant participe déjà
                Long alreadyIn = session.createQuery(
                        "SELECT COUNT(p) FROM Participation p WHERE p.sessionCollocation.id = :sessionId AND p.etudiant.id = :etudiantId",
                        Long.class
                ).setParameter("sessionId", sessionId)
                 .setParameter("etudiantId", etudiantId)
                 .uniqueResult();

                if (alreadyIn != null && alreadyIn > 0) {
                    throw new IllegalStateException("Vous êtes déjà inscrit dans cette session de colocation.");
                }

                // Vérifier la conformité de genre si la colocation est spécifique
                if (colocation.getGenre() == Genre.FEMME && etudiant.getGenre() != Genre.FEMME) {
                    throw new IllegalStateException("Cette session de colocation est réservée exclusivement aux femmes.");
                }
                if (colocation.getGenre() == Genre.HOMME && etudiant.getGenre() != Genre.HOMME) {
                    throw new IllegalStateException("Cette session de colocation est réservée exclusivement aux hommes.");
                }

                ParticipationId partId = new ParticipationId(sessionId, etudiantId);
                Participation part = new Participation(colocation, etudiant);
                part.setParticipationId(partId);

                session.persist(part);
                tx.commit();
            } catch (Exception e) {
                if (tx.isActive()) tx.rollback();
                throw e;
            }
        }
    }

    public void quitterSession(int etudiantId, int sessionId) {
        participationDAO.deleteParticipation(sessionId, etudiantId);
    }
}
