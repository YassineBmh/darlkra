
package com.daos;

import com.models.User;
import com.configs.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.List;

public class Userdao extends GenericDAO<User>{

    public Userdao(){
        super(User.class);
    }

    //find a user by his email
    public User findbyEmail(String email){
        try(Session session = HibernateUtil.getFactory().openSession()){
            return session.createQuery(
                    "FROM User u WHERE u.email = :email",
                    User.class
            ).setParameter("email",email)
                    .uniqueResult();
        }
    }
    //using an existing Hibernate session
    public User findbyEmail(Session session, String email){
        return session.createQuery(
                        "FROM User u WHERE u.email = :email",
                        User.class
                )
                .setParameter("email", email)
                .uniqueResult();
    }

    // Alias avec casse standard
    public User findByEmail(String email) {
        return findbyEmail(email);
    }

    public User findByEmail(Session session, String email) {
        return findbyEmail(session, email);
    }

    //verify the email if exists
    public boolean emailExists(String email){
        try(Session session = HibernateUtil.getFactory().openSession()){
            Long count = session.createQuery(
                    "SELECT COUNT(u) FROM User u WHERE u.email = :email",
                    Long.class
            ).setParameter("email",email)
                    .uniqueResult();
            return count !=null && count>0;
        }
    }

}
