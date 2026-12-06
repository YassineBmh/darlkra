
package com.tests;

import com.config.Hibernate;
import com.daos.LogementDAO;
import com.enums.Genre;
import com.enums.StatusLog;
import com.enums.TypeLog;
import com.models.Logement;
import com.models.User;
import com.service.LogementService;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.junit.After;
import org.junit.Before;
import org.junit.Test;

import java.util.List;

import static org.junit.Assert.*;

public class LogementServiceTest {

    private LogementService logementService;
    private LogementDAO logementDAO;

    private User user;
    private Integer userId;
    private Integer logementId;

    @Before
    public void setUp() {
        logementDAO = new LogementDAO();
        logementService = new LogementService(logementDAO);

        // Créer un utilisateur de test
        user = new User(
                "Test User",
                22,
                "test.logement@example.com",
                "0600000000",
                "password123",
                com.enums.Role.ETUDIANT,
                com.enums.StatusUser.ACTIVE,
                Genre.HOMME
        );

        Transaction transaction = null;

        try (Session session = Hibernate.getFactory().openSession()) {
            transaction = session.beginTransaction();

            session.persist(user);

            transaction.commit();

            userId = user.getId();

        } catch (Exception e) {
            if (transaction != null && transaction.isActive()) {
                transaction.rollback();
            }
            throw e;
        }
    }

    // Créer un logement pour les tests
    private Logement creerLogement() {
        Logement logement = new Logement();

        logement.setUser(user);
        logement.setPrix(1500.0);
        logement.setRegion("Agadir");
        logement.setTypeLog(TypeLog.STUDIO);
        logement.setGenre(Genre.HOMME);
        logement.setDescription("Studio pour étudiant");

        return logement;
    }

    @After
    public void tearDown() {
        Transaction transaction = null;

        try (Session session = Hibernate.getFactory().openSession()) {
            transaction = session.beginTransaction();

            // Supprimer le logement créé
            if (logementId != null) {
                Logement logement = session.find(Logement.class, logementId);
                if (logement != null) {
                    session.remove(logement);
                }
            }

            // Supprimer l'utilisateur créé
            if (userId != null) {
                User utilisateur = session.find(User.class, userId);
                if (utilisateur != null) {
                    session.remove(utilisateur);
                }
            }

            transaction.commit();

        } catch (Exception e) {
            if (transaction != null && transaction.isActive()) {
                transaction.rollback();
            }
            throw e;
        }
    }

    @Test
    public void testPublierLogement() {
        Logement logement = creerLogement();

        logementService.publierLogement(logement);

        assertNotNull(logement.getId());
        assertEquals(StatusLog.ACTIVE, logement.getStatusLog());
        assertNotNull(logement.getPublication());

        logementId = logement.getId();
    }

    @Test(expected = IllegalArgumentException.class)
    public void testPublierLogementNull() {
        logementService.publierLogement(null);
    }

    @Test(expected = IllegalArgumentException.class)
    public void testPublierLogementSansProprietaire() {
        Logement logement = creerLogement();
        logement.setUser(null);

        logementService.publierLogement(logement);
    }

    @Test(expected = IllegalArgumentException.class)
    public void testPublierLogementPrixNull() {
        Logement logement = creerLogement();
        logement.setPrix(null);

        logementService.publierLogement(logement);
    }

    @Test(expected = IllegalArgumentException.class)
    public void testPublierLogementPrixNegatif() {
        Logement logement = creerLogement();
        logement.setPrix(-100.0);

        logementService.publierLogement(logement);
    }

    @Test(expected = IllegalArgumentException.class)
    public void testPublierLogementSansRegion() {
        Logement logement = creerLogement();
        logement.setRegion(" ");

        logementService.publierLogement(logement);
    }

    @Test(expected = IllegalArgumentException.class)
    public void testPublierLogementSansType() {
        Logement logement = creerLogement();
        logement.setTypeLog(null);

        logementService.publierLogement(logement);
    }

    @Test
    public void testGetLogementsActive() {
        Logement logement = creerLogement();

        logementService.publierLogement(logement);
        logementId = logement.getId();

        List<Logement> logements = logementService.getLogementsActive();

        assertNotNull(logements);
        assertTrue(logements.stream().anyMatch(
                l -> l.getId() == logementId
        ));
    }

    @Test
    public void testGetLogementsByOwner() {
        Logement logement = creerLogement();

        logementService.publierLogement(logement);
        logementId = logement.getId();

        List<Logement> logements =
                logementService.getLogementsByOwner(userId);

        assertNotNull(logements);
        assertTrue(logements.stream().anyMatch(
                l -> l.getId() == logementId
        ));
    }

    @Test(expected = IllegalArgumentException.class)
    public void testGetLogementsByOwnerIdNull() {
        logementService.getLogementsByOwner(null);
    }

    @Test(expected = IllegalArgumentException.class)
    public void testGetLogementsByOwnerIdNegatif() {
        logementService.getLogementsByOwner(-1);
    }

    @Test
    public void testRechercherLogement() {
        Logement logement = creerLogement();

        logementService.publierLogement(logement);
        logementId = logement.getId();

        List<Logement> logements =
                logementService.rechercherLogement(
                        "Agadir",
                        TypeLog.STUDIO,
                        Genre.HOMME,
                        1000.0,
                        2000.0
                );

        assertNotNull(logements);
        assertTrue(logements.stream().anyMatch(
                l -> l.getId() == logementId
        ));
    }

    @Test(expected = IllegalArgumentException.class)
    public void testRechercherLogementPrixMinNegatif() {
        logementService.rechercherLogement(
                null, null, null, -1.0, null
        );
    }

    @Test(expected = IllegalArgumentException.class)
    public void testRechercherLogementPrixMaxNegatif() {
        logementService.rechercherLogement(
                null, null, null, null, -1.0
        );
    }

    @Test(expected = IllegalArgumentException.class)
    public void testRechercherLogementPrixMinSuperieurPrixMax() {
        logementService.rechercherLogement(
                null, null, null, 2000.0, 1000.0
        );
    }
}
