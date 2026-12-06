<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Tableau de Bord Admin - DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h3 class="fw-bold mb-1"><i class="fa-solid fa-shield-halved text-danger me-2"></i> Panneau d'Administration</h3>
            <p class="text-muted small mb-0">Supervision globale de la plateforme, validation des recharges et modération</p>
        </div>
        <div class="d-flex gap-2">
            <a href="${pageContext.request.contextPath}/admin/recharges" class="btn btn-success rounded-pill fw-semibold">
                <i class="fa-solid fa-file-invoice-dollar me-1"></i> Recharges en attente (${nbRechargesAttente})
            </a>
            <a href="${pageContext.request.contextPath}/admin/signals" class="btn btn-warning rounded-pill fw-semibold text-dark">
                <i class="fa-solid fa-triangle-exclamation me-1"></i> Signalements (${nbSignals})
            </a>
        </div>
    </div>

    <!-- Cartes KPI -->
    <div class="row g-4 mb-4">
        <div class="col-lg-3 col-md-6">
            <div class="card p-4 border-0 shadow-sm rounded-4 h-100">
                <div class="d-flex justify-content-between align-items-center mb-2">
                    <span class="text-muted small fw-bold text-uppercase">Virements en attente</span>
                    <div class="rounded-circle bg-warning-subtle text-warning p-2">
                        <i class="fa-solid fa-clock-rotate-left fa-lg"></i>
                    </div>
                </div>
                <h3 class="fw-bold mb-1 text-warning">${nbRechargesAttente}</h3>
                <a href="${pageContext.request.contextPath}/admin/recharges" class="small text-muted text-decoration-none">Vérifier et approuver &rarr;</a>
            </div>
        </div>

        <div class="col-lg-3 col-md-6">
            <div class="card p-4 border-0 shadow-sm rounded-4 h-100">
                <div class="d-flex justify-content-between align-items-center mb-2">
                    <span class="text-muted small fw-bold text-uppercase">Logements Actifs</span>
                    <div class="rounded-circle bg-primary-subtle text-primary p-2">
                        <i class="fa-solid fa-hotel fa-lg"></i>
                    </div>
                </div>
                <h3 class="fw-bold mb-1 text-primary">${nbLogementsActifs}</h3>
                <a href="${pageContext.request.contextPath}/admin/logements" class="small text-muted text-decoration-none">Gérer les annonces &rarr;</a>
            </div>
        </div>

        <div class="col-lg-3 col-md-6">
            <div class="card p-4 border-0 shadow-sm rounded-4 h-100">
                <div class="d-flex justify-content-between align-items-center mb-2">
                    <span class="text-muted small fw-bold text-uppercase">Signalements</span>
                    <div class="rounded-circle bg-danger-subtle text-danger p-2">
                        <i class="fa-solid fa-triangle-exclamation fa-lg"></i>
                    </div>
                </div>
                <h3 class="fw-bold mb-1 text-danger">${nbSignals}</h3>
                <a href="${pageContext.request.contextPath}/admin/signals" class="small text-muted text-decoration-none">Examiner les alertes &rarr;</a>
            </div>
        </div>

        <div class="col-lg-3 col-md-6">
            <div class="card p-4 border-0 shadow-sm rounded-4 h-100">
                <div class="d-flex justify-content-between align-items-center mb-2">
                    <span class="text-muted small fw-bold text-uppercase">Utilisateurs</span>
                    <div class="rounded-circle bg-info-subtle text-info p-2">
                        <i class="fa-solid fa-users-gear fa-lg"></i>
                    </div>
                </div>
                <h3 class="fw-bold mb-1 text-info">${nbUsers}</h3>
                <a href="${pageContext.request.contextPath}/admin/users" class="small text-muted text-decoration-none">Gérer les comptes &rarr;</a>
            </div>
        </div>
    </div>

    <!-- Recharges prioritaires en attente -->
    <div class="card border-0 shadow-sm rounded-4 p-4 mb-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h5 class="fw-bold mb-0 text-success d-flex align-items-center gap-2">
                <i class="fa-solid fa-file-invoice-dollar"></i> Demandes de Recharge à Valider
            </h5>
            <a href="${pageContext.request.contextPath}/admin/recharges" class="btn btn-sm btn-outline-success rounded-pill">Tout voir</a>
        </div>

        <c:choose>
            <c:when test="${not empty recentRecharges}">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light small">
                            <tr>
                                <th>Date</th>
                                <th>Locataire (Bailleur)</th>
                                <th>Nom Porteur de Compte</th>
                                <th>Montant</th>
                                <th>Reçu de Virement</th>
                                <th class="text-end">Action Immédiate</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="r" items="${recentRecharges}">
                                <tr>
                                    <td class="small">
                                        ${r.formattedCreatedAt}
                                    </td>
                                    <td>
                                        <strong>${r.compteLocataire.user.nom}</strong>
                                        <div class="small text-muted">${r.compteLocataire.user.email}</div>
                                    </td>
                                    <td>${r.nomPorteur}</td>
                                    <td class="fw-bold text-success fs-6">+${r.montant} DH</td>
                                    <td>
                                        <c:if test="${not empty r.imageTransaction}">
                                            <a href="${pageContext.request.contextPath}/uploads/${r.imageTransaction}" target="_blank" class="btn btn-sm btn-outline-secondary rounded-pill">
                                                <i class="fa-solid fa-eye me-1"></i> Voir Reçu
                                            </a>
                                        </c:if>
                                    </td>
                                    <td class="text-end">
                                        <div class="d-inline-flex gap-1">
                                            <form action="${pageContext.request.contextPath}/admin/recharges/action" method="post" class="m-0">
                                                <input type="hidden" name="rechargeId" value="${r.id}">
                                                <input type="hidden" name="action" value="approuver">
                                                <button type="submit" class="btn btn-sm btn-success rounded-pill px-3 fw-semibold">
                                                    <i class="fa-solid fa-check me-1"></i> Approuver
                                                </button>
                                            </form>
                                            <form action="${pageContext.request.contextPath}/admin/recharges/action" method="post" class="m-0">
                                                <input type="hidden" name="rechargeId" value="${r.id}">
                                                <input type="hidden" name="action" value="rejeter">
                                                <button type="submit" class="btn btn-sm btn-outline-danger rounded-pill px-3">
                                                    <i class="fa-solid fa-xmark me-1"></i> Rejeter
                                                </button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:when>
            <c:otherwise>
                <p class="text-muted small mb-0">Aucune demande de recharge en attente pour le moment.</p>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>
