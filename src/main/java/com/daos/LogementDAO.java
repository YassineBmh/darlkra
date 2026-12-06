package com.daos;

import com.configs.HibernateUtil;
import com.enums.Genre;
import com.enums.StatusLog;
import com.enums.TypeLog;
import com.models.Logement;
import org.hibernate.Session;

import java.util.List;

public class LogementDAO extends GenericDAO<Logement> {

    public LogementDAO() {
        super(Logement.class);
    }

    // Trouver un logement avec ses images et son propriétaire
    public Logement findByIdWithImages(Integer id) {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            return session.createQuery(
                    "SELECT DISTINCT l FROM Logement l LEFT JOIN FETCH l.images LEFT JOIN FETCH l.user WHERE l.id = :id",
                    Logement.class
            ).setParameter("id", id)
             .uniqueResult();
        }
    }

    // Trouver les logements d'un propriétaire
    public List<Logement> findByOwner(Integer userId) {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            return session.createQuery(
                            "SELECT DISTINCT l FROM Logement l LEFT JOIN FETCH l.images WHERE l.user.id = :userId ORDER BY l.publication DESC",
                            Logement.class
                    )
                    .setParameter("userId", userId)
                    .list();
        }
    }

    // Trouver les logements actifs non expirés
    public List<Logement> findActiveLogements() {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            return session.createQuery(
                            "SELECT DISTINCT l FROM Logement l LEFT JOIN FETCH l.images WHERE l.statusLog = :status AND (l.expiration IS NULL OR l.expiration > CURRENT_TIMESTAMP) ORDER BY l.publication DESC",
                            Logement.class
                    )
                    .setParameter("status", StatusLog.ACTIVE)
                    .list();
        }
    }

    // Rechercher des logements selon les critères
    public List<Logement> searchLogement(
            String region,
            TypeLog typeLog,
            Genre genre,
            Double prixMin,
            Double prixMax
    ) {
        try (Session session = HibernateUtil.getFactory().openSession()) {

            String hql =
                    "SELECT DISTINCT l FROM Logement l LEFT JOIN FETCH l.images WHERE " +
                            "(:region IS NULL OR :region = '' OR LOWER(l.region) LIKE LOWER(CONCAT('%', :region, '%'))) " +
                            "AND (:typeLog IS NULL OR l.typeLog = :typeLog) " +
                            "AND (:prixMin IS NULL OR l.prix >= :prixMin) " +
                            "AND (:prixMax IS NULL OR l.prix <= :prixMax) " +
                            "AND (:genre IS NULL OR l.genre = :genre OR l.genre = :tous) " +
                            "AND (l.expiration IS NULL OR l.expiration > CURRENT_TIMESTAMP) " +
                            "AND l.statusLog = :status ORDER BY l.publication DESC";

            return session.createQuery(hql, Logement.class)
                    .setParameter("region", (region != null && !region.isBlank()) ? region.trim() : null)
                    .setParameter("typeLog", typeLog)
                    .setParameter("prixMin", prixMin)
                    .setParameter("prixMax", prixMax)
                    .setParameter("genre", genre)
                    .setParameter("tous", Genre.TOUS)
                    .setParameter("status", StatusLog.ACTIVE)
                    .list();
        }
    }
}
