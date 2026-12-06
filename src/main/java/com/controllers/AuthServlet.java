package com.controllers;

import com.enums.Genre;
import com.enums.Role;
import com.models.User;
import com.services.AuthService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(name = "AuthServlet", urlPatterns = {"/auth", "/login", "/register", "/logout"})
public class AuthServlet extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();
        String action = request.getParameter("action");

        if ("/logout".equals(path) || "logout".equalsIgnoreCase(action)) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            response.sendRedirect(request.getContextPath() + "/auth?action=login&success=Vous+avez+ete+deconnecte+avec+succes.");
            return;
        }

        if ("/register".equals(path) || "register".equalsIgnoreCase(action)) {
            request.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(request, response);
            return;
        }

        // Par défaut: page de connexion
        request.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if (action == null) {
            action = request.getServletPath().replace("/", "");
        }

        if ("register".equalsIgnoreCase(action)) {
            handleRegister(request, response);
        } else {
            handleLogin(request, response);
        }
    }

    private void handleLogin(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("motDePasse");

        try {
            User user = authService.login(email, password);

            HttpSession session = request.getSession(true);
            session.setAttribute("currentUser", user);

            // Redirection selon le rôle
            if (user.getRole() == Role.ADMIN) {
                response.sendRedirect(request.getContextPath() + "/admin/dashboard");
            } else if (user.getRole() == Role.LOCATAIRE) {
                response.sendRedirect(request.getContextPath() + "/locataire/dashboard");
            } else {
                response.sendRedirect(request.getContextPath() + "/logements");
            }

        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
            request.setAttribute("email", email);
            request.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(request, response);
        }
    }

    private void handleRegister(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String nom = request.getParameter("nom");
        String email = request.getParameter("email");
        String telephone = request.getParameter("telephone");
        String motDePasse = request.getParameter("motDePasse");
        String confirmation = request.getParameter("confirmationMotDePasse");
        String ageStr = request.getParameter("age");
        String roleStr = request.getParameter("role");
        String genreStr = request.getParameter("genre");

        try {
            if (motDePasse == null || !motDePasse.equals(confirmation)) {
                throw new IllegalArgumentException("Les mots de passe ne correspondent pas.");
            }

            int age = 20;
            if (ageStr != null && !ageStr.isBlank()) {
                age = Integer.parseInt(ageStr);
            }

            Role role = Role.fromString(roleStr);
            // Sécurité : interdire l'inscription directe comme ADMIN depuis le formulaire public
            if (role == Role.ADMIN) {
                role = Role.ETUDIANT;
            }

            Genre genre = Genre.fromString(genreStr);

            User user = new User();
            user.setNom(nom);
            user.setEmail(email);
            user.setTelephone(telephone);
            user.setMotDePasse(motDePasse);
            user.setAge(age);
            user.setRole(role);
            user.setGenre(genre);

            authService.register(user);

            response.sendRedirect(request.getContextPath() + "/auth?action=login&success=Compte+cree+avec+succes.+Vous+pouvez+maintenant+vous+connecter.");

        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
            request.setAttribute("nom", nom);
            request.setAttribute("email", email);
            request.setAttribute("telephone", telephone);
            request.setAttribute("age", ageStr);
            request.setAttribute("selectedRole", roleStr);
            request.setAttribute("selectedGenre", genreStr);
            request.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(request, response);
        }
    }
}
