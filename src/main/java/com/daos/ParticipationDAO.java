package com.daos;

import com.configs.HibernateUtil;
import com.models.Participation;
import org.hibernate.Session;

import java.util.List;


public class ParticipationDAO extends GenericDAO<Participation>{
    public ParticipationDAO(){
        super(Participation.class);
    }

    //trouver les participants d'une session
    public List<Participation> findBySession(Integer sessionId){
        try(Session session = HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    "FROM Participation p WHERE p.sessionCollocation.id= :sessionId",
                    Participation.class
            ).setParameter("sessionId", sessionId)
                    .list();
        }
    }

    //trouver les sessions auxquelles participe un etudiant
    public List<Participation> findByEtudiant(Integer userId){
        try(Session session = HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    "FROM Participation p WHERE p.etudiant.id= :userId ",
                    Participation.class
            ).setParameter("userId",userId)
                    .list();
        }
    }

    //verifier si l'etudiant participe deja a la session
    public boolean alreadyParticipates(Integer sessionId,Integer userId){
        try(Session session = HibernateUtil.getFactory().openSession()){
            Long count = session.createQuery(
                    "SELECT Count(p) FROM Participation p "+
                            "WHERE p.etudiant.id= :userId"+
                            " AND p.sessionCollocation.id= :sessionId",
                    Long.class
            ).setParameter("sessionId",sessionId)
                    .setParameter("userId",userId)
                    .uniqueResult();
            return count !=null && count>0;
        }
    }

    //Compter les participants d'une session
    public Long countBySession(Integer sessionId){
        try(Session session = HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    " SELECT COUNT(p) FROM Participation p "+
                            "WHERE p.sessionCollocation.id= :sessionId",
                    Long.class
            ).setParameter("sessionId",sessionId)
                    .uniqueResult();
        }
    }

    // Supprimer une participation
    public void deleteParticipation(Integer sessionId, Integer userId) {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            org.hibernate.Transaction tx = session.beginTransaction();
            try {
                session.createMutationQuery(
                        "DELETE FROM Participation p WHERE p.sessionCollocation.id = :sessionId AND p.etudiant.id = :userId"
                ).setParameter("sessionId", sessionId)
                 .setParameter("userId", userId)
                 .executeUpdate();
                tx.commit();
            } catch (Exception e) {
                if (tx.isActive()) tx.rollback();
                throw e;
            }
        }
    }
}
