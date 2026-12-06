
package com.daos;

import com.configs.HibernateUtil;
import org.hibernate.Transaction;
import org.hibernate.Session;

import java.util.List;

public class GenericDAO<T> {

    private final Class<T> entityClass;

    public GenericDAO(Class<T> entityClass) {
        this.entityClass = entityClass;
    }

    // CREATE
    public void save(T entity) {

        Session session = HibernateUtil.getFactory().openSession();
        Transaction transaction = null;

        try {
            transaction = session.beginTransaction();

            session.persist(entity);

            transaction.commit();

            System.out.println("Enregistrement réussi !");

        } catch (Exception e) {

            if (transaction != null && transaction.isActive()) {
                try {
                    transaction.rollback();
                } catch (Exception rollbackError) {
                    rollbackError.printStackTrace();
                }
            }

            e.printStackTrace();

        } finally {
            session.close();
        }
    }
    // CREATE dans une transaction gérée par le Service
    public void save(Session session, T entity) {
        session.persist(entity);
    }

    // READ BY ID
    public T findById(Integer id) {

        try (Session session = HibernateUtil.getFactory().openSession()) {
            return session.get(entityClass, id);
        }
    }

    // READ ALL
    public List<T> findAll() {

        try (Session session = HibernateUtil.getFactory().openSession()) {
            return session.createQuery(
                    "FROM " + entityClass.getSimpleName(),
                    entityClass
            ).list();
        }
    }

    // UPDATE
    public void update(T entity) {

        Session session = HibernateUtil.getFactory().openSession();
        Transaction transaction = null;

        try {
            transaction = session.beginTransaction();

            session.merge(entity);

            transaction.commit();

            System.out.println("Modification réussie !");

        } catch (Exception e) {

            if (transaction != null && transaction.isActive()) {
                try {
                    transaction.rollback();
                } catch (Exception rollbackError) {
                    rollbackError.printStackTrace();
                }
            }

            e.printStackTrace();

        } finally {
            session.close();
        }
    }

    // DELETE
    public void delete(T entity) {

        Session session = HibernateUtil.getFactory().openSession();
        Transaction transaction = null;

        try {
            transaction = session.beginTransaction();
            if(entity != null) {
                session.remove(session.merge(entity));
            }
            transaction.commit();

        } catch (Exception e) {

            if (transaction != null && transaction.isActive()) {
                try {
                    transaction.rollback();
                } catch (Exception rollbackError) {
                    rollbackError.printStackTrace();
                }
            }
            e.printStackTrace();

        } finally {
            session.close();
        }
    }

    public void deleteById(Integer id) {
        T entity = findById(id);
        if (entity != null) {
            delete(entity);
        }
    }
}
