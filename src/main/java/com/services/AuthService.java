package com.services;

import com.configs.HibernateUtil;
import com.configs.PasswordUtil;
import com.daos.CompteLocataireDAO;
import com.daos.Userdao;
import com.enums.Role;
import com.enums.StatusUser;
import com.models.CompteLocataire;
import com.models.User;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.math.BigDecimal;
import java.util.regex.Pattern;

public class AuthService {

    private final Userdao userdao;
    private final CompteLocataireDAO compteLocataireDAO;

    public AuthService() {
        this.userdao = new Userdao();
        this.compteLocataireDAO = new CompteLocataireDAO();
    }

    public AuthService(Userdao userdao, CompteLocataireDAO compteLocataireDAO) {
        this.userdao = userdao;
        this.compteLocataireDAO = compteLocataireDAO;
    }

    // Inscription d'un utilisateur (Étudiant ou Locataire/Bailleur)
    public void register(User user) {
        validateUser(user);
        user.setEmail(user.getEmail().trim().toLowerCase());

        try (Session session = HibernateUtil.getFactory().openSession()) {
            Transaction transaction = session.beginTransaction();
            try {
                User userExists = userdao.findbyEmail(session, user.getEmail());
                if (userExists != null) {
                    throw new IllegalArgumentException("Cette adresse email est déjà utilisée.");
                }

                String hashedPass = PasswordUtil.hashPassword(user.getMotDePasse());
                user.setMotDePasse(hashedPass);
                user.setStatusUser(StatusUser.ACTIVE);

                userdao.save(session, user);

                // Si le compte est un locataire/bailleur, initialiser son compte bancaire/solde à 0.00
                if (user.getRole() == Role.LOCATAIRE) {
                    CompteLocataire compte = new CompteLocataire(user, BigDecimal.ZERO);
                    compteLocataireDAO.save(session, compte);
                }

                transaction.commit();
            } catch (RuntimeException e) {
                if (transaction.isActive()) {
                    transaction.rollback();
                }
                throw e;
            }
        }
    }

    // Connexion
    public User login(String email, String password) {
        if (email == null || email.isBlank() || password == null || password.isBlank()) {
            throw new IllegalArgumentException("L'adresse email et le mot de passe sont obligatoires.");
        }

        email = email.trim().toLowerCase();

        try (Session session = HibernateUtil.getFactory().openSession()) {
            User user = userdao.findbyEmail(session, email);

            if (user == null || !PasswordUtil.verifyPassword(password, user.getMotDePasse())) {
                throw new IllegalArgumentException("Email ou mot de passe incorrect.");
            }

            if (user.getStatusUser() != StatusUser.ACTIVE) {
                throw new IllegalArgumentException("Ce compte est désactivé. Veuillez contacter l'administrateur.");
            }

            return user;
        }
    }

    private void validateUser(User user) {
        if (user == null) {
            throw new IllegalArgumentException("Les informations de l'utilisateur sont requises.");
        }
        if (user.getNom() == null || user.getNom().isBlank()) {
            throw new IllegalArgumentException("Le nom complet est obligatoire.");
        }
        if (user.getAge() <= 18) {
            throw new IllegalArgumentException("L'âge doit être supérieur à 18 ans.");
        }
        if (user.getEmail() == null || !Pattern.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$", user.getEmail().trim())) {
            throw new IllegalArgumentException("Format d'adresse email invalide.");
        }
        if (user.getMotDePasse() == null || user.getMotDePasse().length() < 6) {
            throw new IllegalArgumentException("Le mot de passe doit contenir au moins 6 caractères.");
        }
        if (user.getTelephone() == null || user.getTelephone().isBlank()) {
            throw new IllegalArgumentException("Le numéro de téléphone est obligatoire.");
        }
        if (user.getRole() == null) {
            throw new IllegalArgumentException("Le rôle est obligatoire.");
        }
        if (user.getGenre() == null) {
            throw new IllegalArgumentException("Le genre est obligatoire.");
        }
    }
}
