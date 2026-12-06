package com.controllers;

import com.models.Reservation;
import com.models.User;
import com.services.ReservationService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@WebServlet(name = "ReservationServlet", urlPatterns = {
        "/reservations/creer",
        "/reservations/annuler",
        "/etudiant/mes-reservations"
})
public class ReservationServlet extends HttpServlet {

    private final ReservationService reservationService = new ReservationService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User currentUser = (User) request.getSession().getAttribute("currentUser");
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/auth?action=login");
            return;
        }

        List<Reservation> reservations = reservationService.getReservationsByEtudiant(currentUser.getId());
        request.setAttribute("reservations", reservations);

        request.getRequestDispatcher("/WEB-INF/views/etudiant/mes-reservations.jsp").forward(request, response);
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

        if ("/reservations/creer".equals(path)) {
            traiterCreationReservation(request, response, currentUser);
        } else if ("/reservations/annuler".equals(path)) {
            traiterAnnulationReservation(request, response, currentUser);
        }
    }

    private void traiterCreationReservation(HttpServletRequest request, HttpServletResponse response, User user)
            throws IOException {

        String logementIdStr = request.getParameter("logementId");
        String message = request.getParameter("message");
        String dateDebutStr = request.getParameter("dateDebut");

        try {
            int logementId = Integer.parseInt(logementIdStr);
            Date dateDebut = null;
            if (dateDebutStr != null && !dateDebutStr.isBlank()) {
                dateDebut = new SimpleDateFormat("yyyy-MM-dd").parse(dateDebutStr);
            }

            reservationService.reserverLogement(user.getId(), logementId, message, dateDebut);

            response.sendRedirect(request.getContextPath() + "/etudiant/mes-reservations?success=Votre+demande+de+reservation+a+ete+transmise+au+bailleur.");

        } catch (Exception e) {
            String msg = e.getMessage() != null ? e.getMessage() : "Erreur";
            response.sendRedirect(request.getContextPath() + "/logements/detail?id=" + logementIdStr + "&error=" + java.net.URLEncoder.encode(msg, java.nio.charset.StandardCharsets.UTF_8));
        }
    }

    private void traiterAnnulationReservation(HttpServletRequest request, HttpServletResponse response, User user)
            throws IOException {

        String reservationIdStr = request.getParameter("reservationId");
        try {
            int reservationId = Integer.parseInt(reservationIdStr);
            reservationService.annulerReservation(reservationId, user.getId());
            response.sendRedirect(request.getContextPath() + "/etudiant/mes-reservations?success=Reservation+annulee.");
        } catch (Exception e) {
            String msg = e.getMessage() != null ? e.getMessage() : "Erreur";
            response.sendRedirect(request.getContextPath() + "/etudiant/mes-reservations?error=" + java.net.URLEncoder.encode(msg, java.nio.charset.StandardCharsets.UTF_8));
        }
    }
}
