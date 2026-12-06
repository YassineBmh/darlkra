package com.daos;

import com.configs.HibernateUtil;
import com.models.Signal;
import org.hibernate.Session;

import java.util.List;

public class SignalDAO extends GenericDAO<Signal>{
    public SignalDAO(){
        super(Signal.class);
    }

    //Trouver tous les signalements d'un étudiant.
    public List<Signal> findByEtudiant(Integer userId){
        try(Session session = HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    "FROM Signal s WHERE s.etudiant.id= :userId",
                    Signal.class
            ).setParameter("userId",userId)
                    .list();
        }
    }

    //trouver tous les signalements d'un logement
    public List<Signal> findByLogement(Integer logementId){
        try(Session session = HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    "FROM Signal s WHERE s.logement.id= :logementId",
                    Signal.class
            ).setParameter("logementId",logementId)
                    .list();
        }
    }

    //verifier si un etudiant a deja signaler se logement
    public boolean alreadySignaled(Integer userId,Integer logementId){
        try(Session session = HibernateUtil.getFactory().openSession()){
            Long count = session.createQuery(
                    "SELECT COUNT(s) FROM Signal s"+
                            " WHERE s.etudiant.id= :userId"+
                            " AND s.logement.id= :logementId",
                    Long.class
            ).setParameter("userId",userId)
                    .setParameter("logementId",logementId)
                    .uniqueResult();
            return count !=null && count>0;
        }
    }

    //Compter les signalements d'un logement
    public Long countByLogement(Integer logementId){
        try(Session session = HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    "SELECT COUNT(s) FROM Signal s "+
                            " WHERE s.logement.id= :logementId",
                    Long.class
            ).setParameter("logementId",logementId)
                    .uniqueResult();
        }
    }

    // Trouver tous les signalements avec détails
    public List<Signal> findAllWithDetails(){
        try(Session session = HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    "FROM Signal s JOIN FETCH s.etudiant JOIN FETCH s.logement l LEFT JOIN FETCH l.user ORDER BY s.date DESC",
                    Signal.class
            ).list();
        }
    }
}
