package com.daos;

import com.configs.HibernateUtil;
import com.enums.StatusRecharge;
import com.models.ChargerSolde;
import org.hibernate.Session;

import java.util.List;

public class ChargerSoldeDAO extends GenericDAO<ChargerSolde>{
    public ChargerSoldeDAO(){
        super(ChargerSolde.class);
    }

    //find chargersolde by locataire id
    public List<ChargerSolde> findByLocataire(Integer userId){
        try(Session session = HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    "FROM ChargerSolde c WHERE c.compteLocataire.user.id = :userId",
                    ChargerSolde.class
            ).setParameter("userId",userId)
                    .list();
        }
    }

    //find all chargersolde en attente
    public List<ChargerSolde> findPending(){
        try(Session session = HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    "FROM ChargerSolde c WHERE c.statusRecharge = :statusrecharge",
                    ChargerSolde.class
            ).setParameter("statusrecharge", StatusRecharge.ENCOURS)
                    .list();
        }
    }

    // find demandes de recharge by status
    public List<ChargerSolde> findByStatus(StatusRecharge status){
        try(Session session = HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    "FROM ChargerSolde c JOIN FETCH c.compteLocataire cl JOIN FETCH cl.user WHERE c.statusRecharge = :status ORDER BY c.createdAt DESC",
                    ChargerSolde.class
            ).setParameter("status",status)
                    .list();
        }
    }

    // find all with locataire details
    public List<ChargerSolde> findAllWithLocataire(){
        try(Session session = HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    "FROM ChargerSolde c JOIN FETCH c.compteLocataire cl JOIN FETCH cl.user ORDER BY c.createdAt DESC",
                    ChargerSolde.class
            ).list();
        }
    }

    // find by id with locataire details
    public ChargerSolde findByIdWithLocataire(Integer id){
        try(Session session = HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    "FROM ChargerSolde c JOIN FETCH c.compteLocataire cl JOIN FETCH cl.user WHERE c.id = :id",
                    ChargerSolde.class
            ).setParameter("id", id)
             .uniqueResult();
        }
    }
}
