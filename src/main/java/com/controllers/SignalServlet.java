package com.controllers;

import com.models.User;
import com.services.SignalService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "SignalServlet", urlPatterns = {"/signals/creer"})
public class SignalServlet extends HttpServlet {

    private final SignalService signalService = new SignalService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User currentUser = (User) request.getSession().getAttribute("currentUser");
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/auth?action=login");
            return;
        }

        String logementIdStr = request.getParameter("logementId");
        String description = request.getParameter("description");

        try {
            int logementId = Integer.parseInt(logementIdStr);
            signalService.signalerLogement(currentUser.getId(), logementId, description);

            response.sendRedirect(request.getContextPath() + "/logements/detail?id=" + logementIdStr + "&success=Votre+signalement+a+ete+enregistre.+L'administrateur+examinera+cette+annonce.");

        } catch (Exception e) {
            String msg = e.getMessage() != null ? e.getMessage() : "Erreur";
            response.sendRedirect(request.getContextPath() + "/logements/detail?id=" + logementIdStr + "&error=" + java.net.URLEncoder.encode(msg, java.nio.charset.StandardCharsets.UTF_8));
        }
    }
}
