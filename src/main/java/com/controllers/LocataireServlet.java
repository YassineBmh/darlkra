package com.controllers;

import com.configs.UploadUtil;
import com.enums.Genre;
import com.enums.StatusLog;
import com.enums.TypeLog;
import com.models.CompteLocataire;
import com.models.Logement;
import com.models.Reservation;
import com.models.User;
import com.services.LogementService;
import com.services.RechargeService;
import com.services.ReservationService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;

@WebServlet(name = "LocataireServlet", urlPatterns = {
        "/locataire/dashboard",
        "/locataire/annonces",
        "/locataire/nouvelle-annonce",
        "/locataire/reservations",
        "/locataire/annonces/action"
})
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,      // 1 MB
        maxFileSize = 10 * 1024 * 1024,       // 10 MB
        maxRequestSize = 25 * 1024 * 1024     // 25 MB
)
public class LocataireServlet extends HttpServlet {

    private final LogementService logementService = new LogementService();
    private final RechargeService rechargeService = new RechargeService();
    private final ReservationService reservationService = new ReservationService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User currentUser = (User) request.getSession().getAttribute("currentUser");
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/auth?action=login");
            return;
        }

        String path = request.getServletPath();

        switch (path) {
            case "/locataire/dashboard":
                afficherDashboard(request, response, currentUser);
                break;
            case "/locataire/annonces":
                afficherMesAnnonces(request, response, currentUser);
                break;
            case "/locataire/nouvelle-annonce":
                afficherFormulaireAnnonce(request, response, currentUser);
                break;
            case "/locataire/reservations":
                afficherReservations(request, response, currentUser);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/locataire/dashboard");
                break;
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

        switch (path) {
            case "/locataire/nouvelle-annonce":
                traiterNouvelleAnnonce(request, response, currentUser);
                break;
            case "/locataire/reservations":
                traiterActionReservation(request, response, currentUser);
                break;
            case "/locataire/annonces/action":
                traiterActionAnnonce(request, response, currentUser);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/locataire/dashboard");
                break;
        }
    }

    private void afficherDashboard(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {

        CompteLocataire compte = rechargeService.getCompteByUserId(user.getId());
        List<Logement> annonces = logementService.getLogementsByOwner(user.getId());
        List<Reservation> reservations = reservationService.getReservationsByProprietaire(user.getId());

        request.setAttribute("compte", compte);
        request.setAttribute("annonces", annonces);
        request.setAttribute("reservations", reservations);

        request.getRequestDispatcher("/WEB-INF/views/locataire/dashboard.jsp").forward(request, response);
    }

    private void afficherMesAnnonces(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {

        List<Logement> annonces = logementService.getLogementsByOwner(user.getId());
        CompteLocataire compte = rechargeService.getCompteByUserId(user.getId());

        request.setAttribute("annonces", annonces);
        request.setAttribute("compte", compte);

        request.getRequestDispatcher("/WEB-INF/views/locataire/mes-annonces.jsp").forward(request, response);
    }

    private void afficherFormulaireAnnonce(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {

        CompteLocataire compte = rechargeService.getCompteByUserId(user.getId());
        request.setAttribute("compte", compte);

        request.getRequestDispatcher("/WEB-INF/views/locataire/nouvelle-annonce.jsp").forward(request, response);
    }

    private void afficherReservations(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {

        List<Reservation> reservations = reservationService.getReservationsByProprietaire(user.getId());
        request.setAttribute("reservations", reservations);

        request.getRequestDispatcher("/WEB-INF/views/locataire/reservations.jsp").forward(request, response);
    }

    private void traiterNouvelleAnnonce(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {

        String titre = request.getParameter("titre");
        String typeLogStr = request.getParameter("typeLog");
        String region = request.getParameter("region");
        String prixStr = request.getParameter("prix");
        String genreStr = request.getParameter("genre");
        String description = request.getParameter("description");

        try {
            TypeLog typeLog = TypeLog.fromString(typeLogStr);
            Genre genre = Genre.fromString(genreStr);
            Double prix = Double.parseDouble(prixStr);

            Logement logement = new Logement();
            logement.setTitre(titre);
            logement.setTypeLog(typeLog);
            logement.setRegion(region);
            logement.setPrix(prix);
            logement.setGenre(genre);
            logement.setDescription(description);

            // Traitement des images uploadées
            List<String> imageFileNames = new ArrayList<>();
            String webappUploadPath = getServletContext().getRealPath("/uploads");

            Collection<Part> parts = request.getParts();
            for (Part part : parts) {
                if ("images".equals(part.getName()) && part.getSize() > 0) {
                    String savedFile = UploadUtil.saveUploadedFile(part, webappUploadPath);
                    if (savedFile != null) {
                        imageFileNames.add(savedFile);
                    }
                }
            }

            // Publier le logement (Vérifie solde suffisant pour 10%, déduit 10%, expire dans 30j)
            logementService.publierLogement(logement, user.getId(), imageFileNames);

            response.sendRedirect(request.getContextPath() + "/locataire/annonces?success=Annonce+publiee+avec+succes.+10%+du+loyer+deduits+de+votre+solde.+Expiration+dans+30+jours.");

        } catch (Exception e) {
            CompteLocataire compte = rechargeService.getCompteByUserId(user.getId());
            request.setAttribute("compte", compte);
            request.setAttribute("error", e.getMessage());
            request.setAttribute("titre", titre);
            request.setAttribute("typeLog", typeLogStr);
            request.setAttribute("region", region);
            request.setAttribute("prix", prixStr);
            request.setAttribute("genre", genreStr);
            request.setAttribute("description", description);
            request.getRequestDispatcher("/WEB-INF/views/locataire/nouvelle-annonce.jsp").forward(request, response);
        }
    }

    private void traiterActionReservation(HttpServletRequest request, HttpServletResponse response, User user)
            throws IOException {

        String action = request.getParameter("action");
        String reservationIdStr = request.getParameter("reservationId");

        try {
            int reservationId = Integer.parseInt(reservationIdStr);
            if ("accepter".equalsIgnoreCase(action)) {
                reservationService.accepterReservation(reservationId, user.getId());
            } else if ("refuser".equalsIgnoreCase(action)) {
                reservationService.refuserReservation(reservationId, user.getId());
            }
            response.sendRedirect(request.getContextPath() + "/locataire/reservations?success=Statut+de+la+reservation+mis+a+jour.");
        } catch (Exception e) {
            String msg = e.getMessage() != null ? e.getMessage() : "Erreur";
            response.sendRedirect(request.getContextPath() + "/locataire/reservations?error=" + java.net.URLEncoder.encode(msg, java.nio.charset.StandardCharsets.UTF_8));
        }
    }

    private void traiterActionAnnonce(HttpServletRequest request, HttpServletResponse response, User user)
            throws IOException {

        String action = request.getParameter("action");
        String logementIdStr = request.getParameter("logementId");

        try {
            int logementId = Integer.parseInt(logementIdStr);
            if ("supprimer".equalsIgnoreCase(action)) {
                logementService.supprimerLogement(logementId, user.getId());
                response.sendRedirect(request.getContextPath() + "/locataire/annonces?success=Annonce+supprimee.");
            } else if ("louer".equalsIgnoreCase(action)) {
                logementService.changerStatut(logementId, StatusLog.LOUE);
                response.sendRedirect(request.getContextPath() + "/locataire/annonces?success=Annonce+marquee+comme+louee.");
            } else if ("activer".equalsIgnoreCase(action)) {
                logementService.changerStatut(logementId, StatusLog.ACTIVE);
                response.sendRedirect(request.getContextPath() + "/locataire/annonces?success=Annonce+reactivee.");
            }
        } catch (Exception e) {
            String msg = e.getMessage() != null ? e.getMessage() : "Erreur";
            response.sendRedirect(request.getContextPath() + "/locataire/annonces?error=" + java.net.URLEncoder.encode(msg, java.nio.charset.StandardCharsets.UTF_8));
        }
    }
}
