package com.configs;

import com.enums.Role;
import com.models.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Filtre d'autorisation et d'authentification JEE.
 * Protège les espaces /locataire/*, /admin/* et /etudiant/*.
 */
@WebFilter(filterName = "AuthFilter", urlPatterns = {"/locataire/*", "/admin/*", "/etudiant/*", "/reservations/creer", "/collocations/creer", "/collocations/rejoindre", "/signals/creer"})
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;
        HttpSession session = request.getSession(false);

        User currentUser = (session != null) ? (User) session.getAttribute("currentUser") : null;
        String requestURI = request.getRequestURI();
        String contextPath = request.getContextPath();
        String path = requestURI.substring(contextPath.length());

        // Si l'utilisateur n'est pas connecté
        if (currentUser == null) {
            response.sendRedirect(contextPath + "/auth?action=login&error=Veuillez+vous+connecter+pour+acceder+a+cette+page.");
            return;
        }

        // Vérification des rôles
        if (path.startsWith("/admin") && currentUser.getRole() != Role.ADMIN) {
            response.sendRedirect(contextPath + "/home?error=Acces+refuse.+Espace+reserve+a+l+administrateur.");
            return;
        }

        if (path.startsWith("/locataire") && currentUser.getRole() != Role.LOCATAIRE) {
            response.sendRedirect(contextPath + "/home?error=Acces+refuse.+Espace+reserve+aux+bailleurs/locataires.");
            return;
        }

        if (path.startsWith("/etudiant") && currentUser.getRole() != Role.ETUDIANT) {
            response.sendRedirect(contextPath + "/home?error=Acces+refuse.+Espace+reserve+aux+etudiants.");
            return;
        }

        chain.doFilter(req, res);
    }

    @Override
    public void destroy() {}
}
