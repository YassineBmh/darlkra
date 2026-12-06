package com.controllers;

import com.models.Logement;
import com.models.SessionCollocation;
import com.services.LogementService;
import com.services.SessionCollocationService;
import com.services.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "HomeServlet", urlPatterns = {"", "/home"})
public class HomeServlet extends HttpServlet {

    private final LogementService logementService = new LogementService();
    private final SessionCollocationService sessionService = new SessionCollocationService();
    private final UserService userService = new UserService();

    @Override
    public void init() throws ServletException {
        super.init();
        try {
            // Créer le compte admin par défaut si la base de données est initialisée
            userService.initDefaultAdmin();
        } catch (Exception ignored) {}
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            List<Logement> logementsActifs = logementService.getLogementsActive();
            List<SessionCollocation> collocations = sessionService.getAllSessions();

            // Limiter à 6 annonces récentes pour la page d'accueil
            if (logementsActifs != null && logementsActifs.size() > 6) {
                logementsActifs = logementsActifs.subList(0, 6);
            }
            if (collocations != null && collocations.size() > 4) {
                collocations = collocations.subList(0, 4);
            }

            request.setAttribute("featuredLogements", logementsActifs);
            request.setAttribute("featuredCollocations", collocations);
        } catch (Exception e) {
            request.setAttribute("dbWarning", "Connexion à la base de données en cours d'initialisation: " + e.getMessage());
        }

        request.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(request, response);
    }
}
