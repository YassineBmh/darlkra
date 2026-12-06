package com.daos;

import com.configs.HibernateUtil;
import com.models.Image;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.List;

public class ImageDAO extends GenericDAO<Image> {
    public ImageDAO(){
        super(Image.class);
    }

    // trouver tous les images d'un logement
    public List<Image> findByLogement(Integer logementId){
        try(Session session = HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    "FROM Image i WHERE i.logement.id= :logementId",
                    Image.class
            ).setParameter("logementId",logementId)
                    .list();
        }
    }

    //counter les images d'un logement
    public Long CountByLogement(Integer logementId){
        try(Session session = HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    " SELECT COUNT(i) FROM Image i"+
                            " WHERE i.logement.id= :logementId",
                    Long.class
            ).setParameter("logementId",logementId)
                    .uniqueResult();
        }
    }

    //Supprimer tous les images d'un logement
    public int deleteByLogement(Integer logementId){
        try(Session session = HibernateUtil.getFactory().openSession()){

            Transaction transaction = session.beginTransaction();
            try {
                int deleted = session.createMutationQuery(
                    " DELETE FROM Image  i WHERE i.logement.id= :logementId"
                ).setParameter("logementId",logementId)
                    .executeUpdate();
                transaction.commit();
                return deleted;

            } catch (Exception e) {
                transaction.rollback();
                throw e;
            }


        }
    }

    //Supprimer un image d'un logement
    public boolean deleteImageById(Integer imageId, Integer logementId){
        try(Session session = HibernateUtil.getFactory().openSession()){
            Transaction transaction = session.beginTransaction();
            try {
                int deleted = session.createMutationQuery(
                                "DELETE FROM Image i " +
                                        "WHERE i.id = :imageId " +
                                        "AND i.logement.id = :logementId"
                        ).setParameter("imageId", imageId)
                        .setParameter("logementId", logementId)
                        .executeUpdate();
                transaction.commit();
                return deleted>0;
            } catch (Exception e) {
                transaction.rollback();
                throw e;
            }
        }
    }
}
