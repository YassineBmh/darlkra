package com.services;

import com.configs.HibernateUtil;
import com.configs.PasswordUtil;
import com.daos.Userdao;
import com.enums.Genre;
import com.enums.Role;
import com.enums.StatusUser;
import com.models.User;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.List;
import java.util.regex.Pattern;

public class UserService {

    private final Userdao userdao;

    public UserService() {
        this.userdao = new Userdao();
    }

    public UserService(Userdao userdao) {
        this.userdao = userdao;
    }

    public User getUserById(int id) {
        if (id <= 0) {
            throw new IllegalArgumentException("Identifiant invalide.");
        }
        try (Session session = HibernateUtil.getFactory().openSession()) {
            User user = session.find(User.class, id);
            if (user == null) {
                throw new IllegalArgumentException("Utilisateur introuvable.");
            }
            return user;
        }
    }

    public List<User> getAllUsers() {
        return userdao.findAll();
    }

    public void updateProfile(int id, User newData) {
        if (id <= 0) {
            throw new IllegalArgumentException("Identifiant invalide.");
        }
        if (newData == null) {
            throw new IllegalArgumentException("Données invalides.");
        }

        try (Session session = HibernateUtil.getFactory().openSession()) {
            Transaction transaction = session.beginTransaction();
            try {
                User user = session.find(User.class, id);
                if (user == null) {
                    throw new IllegalArgumentException("Utilisateur introuvable.");
                }

                validateData(newData);

                String email = newData.getEmail().trim().toLowerCase();
                User userExists = userdao.findbyEmail(session, email);
                if (userExists != null && userExists.getId() != id) {
                    throw new IllegalArgumentException("Cette adresse email est déjà prise.");
                }

                user.setEmail(email);
                user.setNom(newData.getNom().trim());
                user.setAge(newData.getAge());
                user.setTelephone(newData.getTelephone());
                user.setGenre(newData.getGenre());

                transaction.commit();
            } catch (RuntimeException e) {
                if (transaction.isActive()) {
                    transaction.rollback();
                }
                throw e;
            }
        }
    }

    public void toggleUserStatus(int userId) {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            try {
                User user = session.find(User.class, userId);
                if (user != null) {
                    user.setStatusUser(user.getStatusUser() == StatusUser.ACTIVE ? StatusUser.INACTIVE : StatusUser.ACTIVE);
                    session.merge(user);
                }
                tx.commit();
            } catch (Exception e) {
                if (tx.isActive()) tx.rollback();
                throw e;
            }
        }
    }

    /**
     * Initialise un compte administrateur par défaut s'il n'existe pas encore.
     */
    public void initDefaultAdmin() {
        try (Session session = HibernateUtil.getFactory().openSession()) {
            User admin = userdao.findbyEmail(session, "admin@darlekra.ma");
            if (admin == null) {
                Transaction tx = session.beginTransaction();
                User newAdmin = new User();
                newAdmin.setNom("Administrateur DarLkra");
                newAdmin.setEmail("admin@darlekra.ma");
                newAdmin.setMotDePasse(PasswordUtil.hashPassword("admin123"));
                newAdmin.setRole(Role.ADMIN);
                newAdmin.setStatusUser(StatusUser.ACTIVE);
                newAdmin.setGenre(Genre.TOUS);
                newAdmin.setTelephone("0600000000");
                newAdmin.setAge(30);

                session.persist(newAdmin);
                tx.commit();
                System.out.println("Compte Administrateur créé avec succès: admin@darlekra.ma / admin123");
            }
        } catch (Exception e) {
            System.err.println("Note: Impossible d'initialiser l'admin pour le moment (BD non démarrée ou déjà existant): " + e.getMessage());
        }
    }

    private void validateData(User user) {
        if (user.getNom() == null || user.getNom().isBlank()) {
            throw new IllegalArgumentException("Le nom est obligatoire.");
        }
        if (user.getAge() <= 18) {
            throw new IllegalArgumentException("L'age doit etre superieur a 18 ans.");
        }
        if (user.getEmail() == null || !Pattern.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$", user.getEmail().trim())) {
            throw new IllegalArgumentException("Adresse email invalide.");
        }
        if (user.getTelephone() == null || user.getTelephone().isBlank()) {
            throw new IllegalArgumentException("Le téléphone est obligatoire.");
        }
        if (user.getGenre() == null) {
            throw new IllegalArgumentException("Le genre est obligatoire.");
        }
    }
}
