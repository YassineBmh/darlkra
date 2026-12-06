package com.configs;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

/**
 * Utilitaire Hibernate pour gérer la SessionFactory de l'application.
 * Utilise une initialisation thread-safe avec gestion claire des erreurs.
 */
public class HibernateUtil {

    private static volatile SessionFactory sessionFactory;

    public static SessionFactory getSessionFactory() {
        if (sessionFactory == null || sessionFactory.isClosed()) {
            synchronized (HibernateUtil.class) {
                if (sessionFactory == null || sessionFactory.isClosed()) {
                    try {
                        sessionFactory = new Configuration().configure().buildSessionFactory();
                    } catch (Throwable ex) {
                        System.err.println("Échec de connexion Hibernate / Base de données : " + ex.getMessage());
                        throw new RuntimeException("Erreur d'initialisation Hibernate SessionFactory : " + ex.getMessage(), ex);
                    }
                }
            }
        }
        return sessionFactory;
    }

    // Alias pour compatibilité
    public static SessionFactory getFactory() {
        return getSessionFactory();
    }

    public static synchronized void shutdown() {
        if (sessionFactory != null && !sessionFactory.isClosed()) {
            sessionFactory.close();
            sessionFactory = null;
        }
    }

    public static synchronized void Shutdown() {
        shutdown();
    }
}
