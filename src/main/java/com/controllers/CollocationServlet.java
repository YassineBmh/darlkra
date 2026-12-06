package com.controllers;

import com.enums.Genre;
import com.models.Logement;
import com.models.SessionCollocation;
import com.models.User;
import com.services.LogementService;
import com.services.SessionCollocationService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "CollocationServlet", urlPatterns = {
        "/collocations",
        "/collocations/creer",
        "/collocations/rejoindre",
        "/collocations/quitter",
        "/etudiant/mes-sessions"
})
public class CollocationServlet extends HttpServlet {

    private final SessionCollocationService sessionService = new SessionCollocationService();
    private final LogementService logementService = new LogementService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        if ("/collocations/creer".equals(path)) {
            afficherFormulaireCreation(request, response);
        } else if ("/etudiant/mes-sessions".equals(path)) {
            afficherMesSessions(request, response);
        } else {
            afficherToutesLesSessions(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User currentUser = (User) request.getSession().getAttribute("currentUser");
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/auth?action=login");
            return;
        }

        String path = request.getServletPath();

        if ("/collocations/creer".equals(path)) {
            traiterCreationSession(request, response, currentUser);
        } else if ("/collocations/rejoindre".equals(path)) {
            traiterRejoindreSession(request, response, currentUser);
        } else if ("/collocations/quitter".equals(path)) {
            traiterQuitterSession(request, response, currentUser);
        }
    }

    private void afficherToutesLesSessions(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<SessionCollocation> sessions = sessionService.getAllSessions();
        request.setAttribute("sessions", sessions);

        request.getRequestDispatcher("/WEB-INF/views/collocation/sessions.jsp").forward(request, response);
    }

    private void afficherFormulaireCreation(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String logementIdStr = request.getParameter("logementId");
        if (logementIdStr != null && !logementIdStr.isBlank()) {
            try {
                int logementId = Integer.parseInt(logementIdStr);
                Logement logement = logementService.getLogementById(logementId);
                request.setAttribute("logement", logement);
            } catch (Exception ignored) {}
        }

        request.getRequestDispatcher("/WEB-INF/views/collocation/creer-session.jsp").forward(request, response);
    }

    private void afficherMesSessions(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User currentUser = (User) request.getSession().getAttribute("currentUser");
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/auth?action=login");
            return;
        }

        List<SessionCollocation> toutes = sessionService.getAllSessions();
        List<SessionCollocation> mesSessions = new ArrayList<>();

        if (toutes != null) {
            for (SessionCollocation s : toutes) {
                if (s.isParticipant(currentUser.getId()) || (s.getProprietaire() != null && s.getProprietaire().getId() == currentUser.getId())) {
                    mesSessions.add(s);
                }
            }
        }

        request.setAttribute("mesSessions", mesSessions);
        request.getRequestDispatcher("/WEB-INF/views/collocation/mes-sessions.jsp").forward(request, response);
    }

    private void traiterCreationSession(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {

        String logementIdStr = request.getParameter("logementId");
        String capaciteStr = request.getParameter("capacite");
        String genreStr = request.getParameter("genre");
        String prixParEtudiantStr = request.getParameter("prixParEtudiant");
        String description = request.getParameter("description");

        try {
            int logementId = Integer.parseInt(logementIdStr);
            int capacite = Integer.parseInt(capaciteStr);
            Genre genre = Genre.fromString(genreStr);

            BigDecimal prixParEtudiant = null;
            if (prixParEtudiantStr != null && !prixParEtudiantStr.isBlank()) {
                prixParEtudiant = new BigDecimal(prixParEtudiantStr);
            }

            sessionService.creerSession(user.getId(), logementId, capacite, genre, prixParEtudiant, description);

            response.sendRedirect(request.getContextPath() + "/collocations?success=Session+de+colocation+creee+avec+succes.+Vous+etes+inscrit+comme+premier+participant.");

        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
            afficherFormulaireCreation(request, response);
        }
    }

    private void traiterRejoindreSession(HttpServletRequest request, HttpServletResponse response, User user)
            throws IOException {

        String sessionIdStr = request.getParameter("sessionId");
        try {
            int sessionId = Integer.parseInt(sessionIdStr);
            sessionService.rejoindreSession(user.getId(), sessionId);
            response.sendRedirect(request.getContextPath() + "/collocations?success=Felicitations !+Vous+avez+rejoint+cette+colocation.");
        } catch (Exception e) {
            String msg = e.getMessage() != null ? e.getMessage() : "Erreur";
            response.sendRedirect(request.getContextPath() + "/collocations?error=" + java.net.URLEncoder.encode(msg, java.nio.charset.StandardCharsets.UTF_8));
        }
    }

    private void traiterQuitterSession(HttpServletRequest request, HttpServletResponse response, User user)
            throws IOException {

        String sessionIdStr = request.getParameter("sessionId");
        try {
            int sessionId = Integer.parseInt(sessionIdStr);
            sessionService.quitterSession(user.getId(), sessionId);
            response.sendRedirect(request.getContextPath() + "/collocations?success=Vous+avez+quitte+la+session+de+colocation.");
        } catch (Exception e) {
            String msg = e.getMessage() != null ? e.getMessage() : "Erreur";
            response.sendRedirect(request.getContextPath() + "/collocations?error=" + java.net.URLEncoder.encode(msg, java.nio.charset.StandardCharsets.UTF_8));
        }
    }
}
