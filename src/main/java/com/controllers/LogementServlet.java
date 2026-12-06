package com.controllers;

import com.enums.Genre;
import com.enums.TypeLog;
import com.models.Logement;
import com.models.SessionCollocation;
import com.services.LogementService;
import com.services.SessionCollocationService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "LogementServlet", urlPatterns = {"/logements", "/logements/detail"})
public class LogementServlet extends HttpServlet {

    private final LogementService logementService = new LogementService();
    private final SessionCollocationService sessionService = new SessionCollocationService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        if ("/logements/detail".equals(path)) {
            afficherDetail(request, response);
        } else {
            rechercherLogements(request, response);
        }
    }

    private void rechercherLogements(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String region = request.getParameter("region");
        String typeLogStr = request.getParameter("typeLog");
        String genreStr = request.getParameter("genre");
        String prixMinStr = request.getParameter("prixMin");
        String prixMaxStr = request.getParameter("prixMax");

        TypeLog typeLog = null;
        if (typeLogStr != null && !typeLogStr.isBlank()) {
            typeLog = TypeLog.fromString(typeLogStr);
        }

        Genre genre = null;
        if (genreStr != null && !genreStr.isBlank()) {
            genre = Genre.fromString(genreStr);
        }

        Double prixMin = null;
        if (prixMinStr != null && !prixMinStr.isBlank()) {
            try {
                prixMin = Double.parseDouble(prixMinStr);
            } catch (Exception ignored) {}
        }

        Double prixMax = null;
        if (prixMaxStr != null && !prixMaxStr.isBlank()) {
            try {
                prixMax = Double.parseDouble(prixMaxStr);
            } catch (Exception ignored) {}
        }

        try {
            List<Logement> logements = logementService.rechercherLogement(region, typeLog, genre, prixMin, prixMax);
            request.setAttribute("logements", logements);
        } catch (Exception e) {
            request.setAttribute("error", "Erreur lors de la recherche: " + e.getMessage());
        }

        request.setAttribute("searchRegion", region);
        request.setAttribute("searchTypeLog", typeLogStr);
        request.setAttribute("searchGenre", genreStr);
        request.setAttribute("searchPrixMin", prixMinStr);
        request.setAttribute("searchPrixMax", prixMaxStr);

        request.getRequestDispatcher("/WEB-INF/views/logements/catalogue.jsp").forward(request, response);
    }

    private void afficherDetail(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isBlank()) {
            response.sendRedirect(request.getContextPath() + "/logements");
            return;
        }

        try {
            int id = Integer.parseInt(idStr);
            Logement logement = logementService.getLogementById(id);

            if (logement == null) {
                response.sendRedirect(request.getContextPath() + "/logements?error=Logement+introuvable.");
                return;
            }

            List<SessionCollocation> collocations = sessionService.getSessionsByLogement(id);

            request.setAttribute("logement", logement);
            request.setAttribute("collocations", collocations);

            request.getRequestDispatcher("/WEB-INF/views/logements/detail.jsp").forward(request, response);

        } catch (Exception e) {
            String msg = e.getMessage() != null ? e.getMessage() : "Une erreur est survenue";
            response.sendRedirect(request.getContextPath() + "/logements?error=" + java.net.URLEncoder.encode(msg, java.nio.charset.StandardCharsets.UTF_8));
        }
    }
}
