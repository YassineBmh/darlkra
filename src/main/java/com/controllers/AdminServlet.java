package com.controllers;

import com.enums.StatusLog;
import com.enums.StatusRecharge;
import com.models.ChargerSolde;
import com.models.Logement;
import com.models.Signal;
import com.models.User;
import com.services.LogementService;
import com.services.RechargeService;
import com.services.SignalService;
import com.services.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "AdminServlet", urlPatterns = {
        "/admin/dashboard",
        "/admin/recharges",
        "/admin/recharges/action",
        "/admin/logements",
        "/admin/logements/action",
        "/admin/signals",
        "/admin/signals/supprimer",
        "/admin/users",
        "/admin/users/toggle"
})
public class AdminServlet extends HttpServlet {

    private final RechargeService rechargeService = new RechargeService();
    private final LogementService logementService = new LogementService();
    private final SignalService signalService = new SignalService();
    private final UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/admin/dashboard":
                afficherDashboard(request, response);
                break;
            case "/admin/recharges":
                afficherRecharges(request, response);
                break;
            case "/admin/logements":
                afficherLogements(request, response);
                break;
            case "/admin/signals":
                afficherSignals(request, response);
                break;
            case "/admin/users":
                afficherUsers(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/admin/dashboard");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        switch (path) {
            case "/admin/recharges/action":
                traiterActionRecharge(request, response);
                break;
            case "/admin/logements/action":
                traiterActionLogement(request, response);
                break;
            case "/admin/signals/supprimer":
                traiterSuppressionSignal(request, response);
                break;
            case "/admin/users/toggle":
                traiterToggleUser(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/admin/dashboard");
                break;
        }
    }

    private void afficherDashboard(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<ChargerSolde> rechargesEnAttente = rechargeService.getRechargesEnAttente();
        List<Logement> logements = logementService.getLogementsActive();
        List<Signal> signals = signalService.getAllSignals();
        List<User> users = userService.getAllUsers();

        request.setAttribute("nbRechargesAttente", rechargesEnAttente != null ? rechargesEnAttente.size() : 0);
        request.setAttribute("nbLogementsActifs", logements != null ? logements.size() : 0);
        request.setAttribute("nbSignals", signals != null ? signals.size() : 0);
        request.setAttribute("nbUsers", users != null ? users.size() : 0);

        request.setAttribute("recentRecharges", rechargesEnAttente);
        request.setAttribute("recentSignals", signals);

        request.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(request, response);
    }

    private void afficherRecharges(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<ChargerSolde> recharges = rechargeService.getAllRecharges();
        request.setAttribute("recharges", recharges);

        request.getRequestDispatcher("/WEB-INF/views/admin/recharges.jsp").forward(request, response);
    }

    private void afficherLogements(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Logement> logements = logementService.getLogementsActive();
        request.setAttribute("logements", logements);

        request.getRequestDispatcher("/WEB-INF/views/admin/logements.jsp").forward(request, response);
    }

    private void afficherSignals(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Signal> signals = signalService.getAllSignals();
        request.setAttribute("signals", signals);

        request.getRequestDispatcher("/WEB-INF/views/admin/signals.jsp").forward(request, response);
    }

    private void afficherUsers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<User> users = userService.getAllUsers();
        request.setAttribute("users", users);

        request.getRequestDispatcher("/WEB-INF/views/admin/users.jsp").forward(request, response);
    }

    private void traiterActionRecharge(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String rechargeIdStr = request.getParameter("rechargeId");
        String action = request.getParameter("action");

        try {
            int rechargeId = Integer.parseInt(rechargeIdStr);
            if ("approuver".equalsIgnoreCase(action)) {
                rechargeService.approuverRecharge(rechargeId);
                response.sendRedirect(request.getContextPath() + "/admin/recharges?success=Demande+approuvee.+Le+compte+du+locataire+a+ete+credite.");
            } else if ("rejeter".equalsIgnoreCase(action)) {
                rechargeService.rejeterRecharge(rechargeId);
                response.sendRedirect(request.getContextPath() + "/admin/recharges?success=Demande+de+recharge+rejetee.");
            }
        } catch (Exception e) {
            String msg = e.getMessage() != null ? e.getMessage() : "Erreur";
            response.sendRedirect(request.getContextPath() + "/admin/recharges?error=" + java.net.URLEncoder.encode(msg, java.nio.charset.StandardCharsets.UTF_8));
        }
    }

    private void traiterActionLogement(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String logementIdStr = request.getParameter("logementId");
        String action = request.getParameter("action");

        try {
            int logementId = Integer.parseInt(logementIdStr);
            if ("suspendre".equalsIgnoreCase(action)) {
                logementService.changerStatut(logementId, StatusLog.SUSPENDU);
                response.sendRedirect(request.getContextPath() + "/admin/logements?success=Annonce+suspendue.");
            } else if ("activer".equalsIgnoreCase(action)) {
                logementService.changerStatut(logementId, StatusLog.ACTIVE);
                response.sendRedirect(request.getContextPath() + "/admin/logements?success=Annonce+activee.");
            }
        } catch (Exception e) {
            String msg = e.getMessage() != null ? e.getMessage() : "Erreur";
            response.sendRedirect(request.getContextPath() + "/admin/logements?error=" + java.net.URLEncoder.encode(msg, java.nio.charset.StandardCharsets.UTF_8));
        }
    }

    private void traiterSuppressionSignal(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String userIdStr = request.getParameter("userId");
        String logementIdStr = request.getParameter("logementId");

        try {
            int userId = Integer.parseInt(userIdStr);
            int logementId = Integer.parseInt(logementIdStr);
            signalService.supprimerSignal(userId, logementId);
            response.sendRedirect(request.getContextPath() + "/admin/signals?success=Signalement+traite+et+supprime.");
        } catch (Exception e) {
            String msg = e.getMessage() != null ? e.getMessage() : "Erreur";
            response.sendRedirect(request.getContextPath() + "/admin/signals?error=" + java.net.URLEncoder.encode(msg, java.nio.charset.StandardCharsets.UTF_8));
        }
    }

    private void traiterToggleUser(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String userIdStr = request.getParameter("userId");
        try {
            int userId = Integer.parseInt(userIdStr);
            userService.toggleUserStatus(userId);
            response.sendRedirect(request.getContextPath() + "/admin/users?success=Statut+de+l'utilisateur+modifie.");
        } catch (Exception e) {
            String msg = e.getMessage() != null ? e.getMessage() : "Erreur";
            response.sendRedirect(request.getContextPath() + "/admin/users?error=" + java.net.URLEncoder.encode(msg, java.nio.charset.StandardCharsets.UTF_8));
        }
    }
}
