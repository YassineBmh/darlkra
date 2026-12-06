<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Validation des Recharges - Admin DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h3 class="fw-bold mb-1">Vérification & Validation des Recharges de Solde</h3>
            <p class="text-muted small mb-0">
                L'administrateur vérifie le virement bancaire et approuve le solde pour permettre au locataire/bailleur de publier ses annonces.
            </p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-outline-secondary rounded-pill">
            <i class="fa-solid fa-arrow-left me-1"></i> Retour Dashboard
        </a>
    </div>

    <c:choose>
        <c:when test="${not empty recharges}">
            <div class="card border-0 shadow-sm rounded-4 overflow-hidden">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th class="py-3 px-4">Date Demande</th>
                                <th class="py-3">Locataire / Bailleur</th>
                                <th class="py-3">Nom Porteur Virement</th>
                                <th class="py-3">Date Virement</th>
                                <th class="py-3">Montant Demandé</th>
                                <th class="py-3">Reçu de Virement</th>
                                <th class="py-3">Statut Actuel</th>
                                <th class="py-3 text-end px-4">Actions Admin</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="r" items="${recharges}">
                                <tr>
                                    <td class="px-4 small">
                                        ${r.formattedCreatedAt}
                                    </td>
                                    <td>
                                        <div class="fw-bold">${r.compteLocataire.user.nom}</div>
                                        <div class="small text-muted">${r.compteLocataire.user.email}</div>
                                        <div class="small text-muted">Solde actuel : <fmt:formatNumber value="${r.compteLocataire.solde}" type="number" minFractionDigits="2"/> DH</div>
                                    </td>
                                    <td>
                                        <span class="badge bg-light text-dark border">${r.nomPorteur}</span>
                                    </td>
                                    <td class="small">
                                        ${r.dateVirement}
                                    </td>
                                    <td>
                                        <span class="fw-bold fs-6 text-success">+${r.montant} DH</span>
                                    </td>
                                    <td>
                                        <c:if test="${not empty r.imageTransaction}">
                                            <a href="${pageContext.request.contextPath}/uploads/${r.imageTransaction}" target="_blank" class="btn btn-sm btn-outline-primary rounded-pill px-3">
                                                <i class="fa-solid fa-image me-1"></i> Voir Reçu
                                            </a>
                                        </c:if>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${r.statusRecharge == 'ENCOURS'}">
                                                <span class="badge bg-warning-subtle text-warning border border-warning-subtle rounded-pill px-3 py-2">
                                                    En attente de validation
                                                </span>
                                            </c:when>
                                            <c:when test="${r.statusRecharge == 'VALIDE'}">
                                                <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-3 py-2">
                                                    Approuvé (Crédité)
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-danger-subtle text-danger border border-danger-subtle rounded-pill px-3 py-2">
                                                    Rejeté
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-end px-4">
                                        <c:if test="${r.statusRecharge == 'ENCOURS'}">
                                            <div class="d-inline-flex gap-1">
                                                <form action="${pageContext.request.contextPath}/admin/recharges/action" method="post" class="m-0" onsubmit="return confirm('Confirmez-vous l\\'approbation de ce virement bancaire ? Le compte sera crédité immédiatement.');">
                                                    <input type="hidden" name="rechargeId" value="${r.id}">
                                                    <input type="hidden" name="action" value="approuver">
                                                    <button type="submit" class="btn btn-sm btn-success rounded-pill px-3 fw-bold">
                                                        <i class="fa-solid fa-check me-1"></i> Approuver
                                                    </button>
                                                </form>

                                                <form action="${pageContext.request.contextPath}/admin/recharges/action" method="post" class="m-0" onsubmit="return confirm('Voulez-vous rejeter cette demande de virement ?');">
                                                    <input type="hidden" name="rechargeId" value="${r.id}">
                                                    <input type="hidden" name="action" value="rejeter">
                                                    <button type="submit" class="btn btn-sm btn-outline-danger rounded-pill px-3">
                                                        <i class="fa-solid fa-xmark me-1"></i> Rejeter
                                                    </button>
                                                </form>
                                            </div>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </c:when>
        <c:otherwise>
            <div class="card p-5 text-center text-muted border-dashed">
                <i class="fa-solid fa-file-invoice-dollar fa-3x mb-3 text-secondary"></i>
                <h5>Aucune demande de recharge enregistrée</h5>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="../common/footer.jsp" %>
