package com.daos;

import com.configs.HibernateUtil;
import com.models.Logement;
import com.models.SessionCollocation;
import org.hibernate.Session;

import java.util.List;
import java.util.Objects;

public class SessionCollocationDAO extends GenericDAO<SessionCollocation> {
    public SessionCollocationDAO(){
        super(SessionCollocation.class);
    }

    // trouver tous les sessions associer a un logement
    public List<SessionCollocation> findByLogement(Integer logId){
        try(Session session= HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    "SELECT DISTINCT s FROM SessionCollocation s " +
                    "JOIN FETCH s.logement l " +
                    "JOIN FETCH s.proprietaire " +
                    "LEFT JOIN FETCH s.participations p " +
                    "LEFT JOIN FETCH p.etudiant " +
                    "WHERE s.logement.id = :logId " +
                    "ORDER BY s.id DESC",
                    SessionCollocation.class
            ).setParameter("logId",logId)
             .list();
        }
    }

    //trouver tous les sessions creer par un proprietaire
    public List<SessionCollocation> findByProprietaire(Integer propId){
        try(Session session= HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    "SELECT DISTINCT s FROM SessionCollocation s " +
                    "JOIN FETCH s.logement l " +
                    "JOIN FETCH s.proprietaire " +
                    "LEFT JOIN FETCH s.participations p " +
                    "LEFT JOIN FETCH p.etudiant " +
                    "WHERE s.proprietaire.id = :propId " +
                    "ORDER BY s.id DESC",
                    SessionCollocation.class
            ).setParameter("propId",propId).list();
        }
    }

    // trouver toutes les sessions avec détails
    public List<SessionCollocation> findAllWithDetails(){
        try(Session session= HibernateUtil.getFactory().openSession()){
            List<SessionCollocation> list = session.createQuery(
                    "SELECT DISTINCT s FROM SessionCollocation s " +
                    "JOIN FETCH s.logement l " +
                    "JOIN FETCH s.proprietaire " +
                    "LEFT JOIN FETCH s.participations p " +
                    "LEFT JOIN FETCH p.etudiant " +
                    "ORDER BY s.id DESC",
                    SessionCollocation.class
            ).list();

            if (!list.isEmpty()) {
                List<Logement> logements = list.stream()
                        .map(SessionCollocation::getLogement)
                        .filter(Objects::nonNull)
                        .distinct()
                        .toList();

                if (!logements.isEmpty()) {
                    session.createQuery(
                            "SELECT DISTINCT l FROM Logement l " +
                            "LEFT JOIN FETCH l.images " +
                            "WHERE l IN :logements",
                            Logement.class
                    ).setParameter("logements", logements)
                    .list();
                }
            }

            return list;
        }
    }

    // trouver une session par son id avec détails
    public SessionCollocation findByIdWithDetails(Integer id){
        try(Session session= HibernateUtil.getFactory().openSession()){
            SessionCollocation s = session.createQuery(
                    "SELECT DISTINCT s FROM SessionCollocation s " +
                    "JOIN FETCH s.logement l " +
                    "JOIN FETCH s.proprietaire " +
                    "LEFT JOIN FETCH s.participations p " +
                    "LEFT JOIN FETCH p.etudiant " +
                    "WHERE s.id = :id",
                    SessionCollocation.class
            ).setParameter("id", id)
             .uniqueResult();

            if (s != null && s.getLogement() != null) {
                session.createQuery(
                        "SELECT DISTINCT l FROM Logement l " +
                        "LEFT JOIN FETCH l.images " +
                        "WHERE l = :logement",
                        Logement.class
                ).setParameter("logement", s.getLogement())
                .uniqueResult();
            }

            return s;
        }
    }

}
