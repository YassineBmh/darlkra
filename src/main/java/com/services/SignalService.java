package com.services;

import com.configs.HibernateUtil;
import com.daos.LogementDAO;
import com.daos.SignalDAO;
import com.daos.Userdao;
import com.models.Logement;
import com.models.Signal;
import com.models.SignalId;
import com.models.User;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.List;

public class SignalService {

    private final SignalDAO signalDAO;
    private final LogementDAO logementDAO;
    private final Userdao userDAO;

    public SignalService() {
        this.signalDAO = new SignalDAO();
        this.logementDAO = new LogementDAO();
        this.userDAO = new Userdao();
    }

    /**
     * Règle métier :
     * Un logement peut avoir des signals de la part des étudiants.
     */
    public void signalerLogement(int etudiantId, int logementId, String description) {
        if (description == null || description.isBlank()) {
            throw new IllegalArgumentException("Veuillez fournir le motif du signalement.");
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

                if (signalDAO.alreadySignaled(etudiantId, logementId)) {
                    throw new IllegalStateException("Vous avez déjà signalé cette annonce.");
                }

                SignalId signalId = new SignalId(etudiantId, logementId);
                Signal signal = new Signal(etudiant, logement, description.trim());
                signal.setSignalId(signalId);

                session.persist(signal);
                tx.commit();
            } catch (Exception e) {
                if (tx.isActive()) tx.rollback();
                throw e;
            }
        }
    }

    public List<Signal> getAllSignals() {
        return signalDAO.findAllWithDetails();
    }

    public List<Signal> getSignalsByLogement(int logementId) {
        return signalDAO.findByLogement(logementId);
    }

    public Long countSignals(int logementId) {
        return signalDAO.countByLogement(logementId);
    }

    public void supprimerSignal(int etudiantId, int logementId) {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            try {
                SignalId id = new SignalId(etudiantId, logementId);
                Signal s = session.get(Signal.class, id);
                if (s != null) {
                    session.remove(s);
                }
                tx.commit();
            } catch (Exception e) {
                if (tx.isActive()) tx.rollback();
                throw e;
            }
        }
    }
}
