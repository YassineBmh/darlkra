package com.controllers;

import com.configs.UploadUtil;
import com.models.ChargerSolde;
import com.models.CompteLocataire;
import com.models.User;
import com.services.RechargeService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

@WebServlet(name = "RechargeServlet", urlPatterns = {"/locataire/recharge"})
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 10 * 1024 * 1024,
        maxRequestSize = 25 * 1024 * 1024
)
public class RechargeServlet extends HttpServlet {

    private final RechargeService rechargeService = new RechargeService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User currentUser = (User) request.getSession().getAttribute("currentUser");
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/auth?action=login");
            return;
        }

        CompteLocataire compte = rechargeService.getCompteByUserId(currentUser.getId());
        List<ChargerSolde> recharges = rechargeService.getRechargesByLocataire(currentUser.getId());

        request.setAttribute("compte", compte);
        request.setAttribute("recharges", recharges);

        request.getRequestDispatcher("/WEB-INF/views/locataire/recharge.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User currentUser = (User) request.getSession().getAttribute("currentUser");
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/auth?action=login");
            return;
        }

        String nomPorteur = request.getParameter("nomPorteur");
        String montantStr = request.getParameter("montant");
        String dateVirementStr = request.getParameter("dateVirement");
        Part recuPart = request.getPart("recu");

        try {
            BigDecimal montant = new BigDecimal(montantStr);
            LocalDate dateVirement = (dateVirementStr != null && !dateVirementStr.isBlank())
                    ? LocalDate.parse(dateVirementStr)
                    : LocalDate.now();

            String webappUploadPath = getServletContext().getRealPath("/uploads");
            String imageRecu = UploadUtil.saveUploadedFile(recuPart, webappUploadPath);

            if (imageRecu == null) {
                throw new IllegalArgumentException("Veuillez joindre la photo ou le scan du reçu de virement bancaire.");
            }

            rechargeService.demanderRecharge(
                    currentUser.getId(),
                    nomPorteur,
                    montant,
                    dateVirement,
                    imageRecu
            );

            response.sendRedirect(request.getContextPath() + "/locataire/recharge?success=Demande+de+recharge+soumise+avec+succes.+L'administrateur+va+verifier+le+virement+et+approuver+votre+solde.");

        } catch (Exception e) {
            CompteLocataire compte = rechargeService.getCompteByUserId(currentUser.getId());
            List<ChargerSolde> recharges = rechargeService.getRechargesByLocataire(currentUser.getId());

            request.setAttribute("compte", compte);
            request.setAttribute("recharges", recharges);
            request.setAttribute("error", e.getMessage());
            request.setAttribute("nomPorteur", nomPorteur);
            request.setAttribute("montant", montantStr);
            request.setAttribute("dateVirement", dateVirementStr);

            request.getRequestDispatcher("/WEB-INF/views/locataire/recharge.jsp").forward(request, response);
        }
    }
}
