package com.daos;

import com.configs.HibernateUtil;
import com.enums.Role;
import com.models.CompteLocataire;
import com.models.Logement;
import org.hibernate.Session;

public class CompteLocataireDAO extends GenericDAO<CompteLocataire>{
    public CompteLocataireDAO(){
        super(CompteLocataire.class);
    }

    // find a locataire by his user id

    public CompteLocataire findByUserId(Integer userId){
        try(Session session = HibernateUtil.getFactory().openSession()){
            return (CompteLocataire) session.createQuery(
                    "FROM CompteLocataire c WHERE c.user.id=:userId",
                    CompteLocataire.class
            ).setParameter("userId",userId)
                    .uniqueResult();

        }
    }

}
