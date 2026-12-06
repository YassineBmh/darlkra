<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Recharger mon Solde - DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-4">
    <div class="row g-4">
        <!-- Colonne Gauche : Formulaire de Virement -->
        <div class="col-lg-6">
            <div class="card border-0 shadow-sm rounded-4 p-4 p-md-5 h-100">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div>
                        <h4 class="fw-bold mb-1">Recharger mon Solde</h4>
                        <p class="text-muted small mb-0">Effectuez un virement bancaire et transmettez le reçu</p>
                    </div>
                    <div class="text-end">
                        <span class="badge bg-success-subtle text-success p-2 px-3 rounded-pill fw-bold fs-7">
                            <i class="fa-solid fa-wallet me-1"></i> Solde actuel : <fmt:formatNumber value="${compte.solde}" type="number" minFractionDigits="2" maxFractionDigits="2"/> DH
                        </span>
                    </div>
                </div>

                <!-- Coordonnées bancaires pour le virement -->
                <div class="p-3 bg-light rounded-3 border mb-4">
                    <h6 class="fw-bold mb-2 text-primary d-flex align-items-center gap-2">
                        <i class="fa-solid fa-building-columns"></i> Coordonnées bancaires DarLkra
                    </h6>
                    <div class="small text-secondary">
                        <div><strong>Banque :</strong> Attijariwafa Bank / CIH Bank</div>
                        <div><strong>Titulaire du compte :</strong> Dar Lkra SARL</div>
                        <div><strong>RIB :</strong> <code>007 780 0001234567890123 45</code></div>
                        <div><strong>Motif :</strong> Virement Solde - ${sessionScope.currentUser.nom}</div>
                    </div>
                </div>

                <form action="${pageContext.request.contextPath}/locataire/recharge" method="post" enctype="multipart/form-data">
                    <div class="mb-3">
                        <label class="form-label small fw-semibold">Nom du porteur du compte bancaire (émetteur)</label>
                        <div class="input-group">
                            <span class="input-group-text bg-light"><i class="fa-solid fa-user text-muted"></i></span>
                            <input type="text" name="nomPorteur" class="form-control" value="${nomPorteur != null ? nomPorteur : sessionScope.currentUser.nom}" placeholder="Nom et prénom sur le compte bancaire" required>
                        </div>
                    </div>

                    <div class="row g-3 mb-3">
                        <div class="col-6">
                            <label class="form-label small fw-semibold">Montant du virement (DH)</label>
                            <div class="input-group">
                                <input type="number" name="montant" class="form-control" value="${montant}" placeholder="Ex: 500" min="50" step="10" required>
                                <span class="input-group-text">DH</span>
                            </div>
                        </div>

                        <div class="col-6">
                            <label class="form-label small fw-semibold">Date du virement</label>
                            <input type="date" name="dateVirement" class="form-control" value="${dateVirement}" required>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label small fw-semibold">Image ou reçu du virement bancaire</label>
                        <input type="file" name="recu" class="form-control" accept="image/*,.pdf" required>
                        <div class="form-text small">Capture d'écran de l'application bancaire ou photo du reçu de guichet.</div>
                    </div>

                    <button type="submit" class="btn btn-success w-100 py-2 fw-bold rounded-pill">
                        <i class="fa-solid fa-paper-plane me-1"></i> Soumettre la preuve de virement
                    </button>
                </form>
            </div>
        </div>

        <!-- Colonne Droite : Historique des recharges -->
        <div class="col-lg-6">
            <div class="card border-0 shadow-sm rounded-4 p-4 p-md-5 h-100">
                <h4 class="fw-bold mb-1">Historique des Recharges</h4>
                <p class="text-muted small mb-4">Suivi de vos demandes de virement et validation admin</p>

                <c:choose>
                    <c:when test="${not empty recharges}">
                        <div class="table-responsive">
                            <table class="table table-hover align-middle small">
                                <thead class="table-light">
                                    <tr>
                                        <th>Date</th>
                                        <th>Porteur</th>
                                        <th>Montant</th>
                                        <th>Reçu</th>
                                        <th>Statut</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="r" items="${recharges}">
                                        <tr>
                                            <td>
                                                ${r.formattedCreatedAt}
                                            </td>
                                            <td class="fw-semibold">${r.nomPorteur}</td>
                                            <td class="fw-bold text-success">+${r.montant} DH</td>
                                            <td>
                                                <c:if test="${not empty r.imageTransaction}">
                                                    <a href="${pageContext.request.contextPath}/uploads/${r.imageTransaction}" target="_blank" class="btn btn-sm btn-outline-secondary rounded-pill py-0 px-2" title="Voir le reçu">
                                                        <i class="fa-solid fa-receipt"></i>
                                                    </a>
                                                </c:if>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${r.statusRecharge == 'ENCOURS'}">
                                                        <span class="badge bg-warning-subtle text-warning border border-warning-subtle rounded-pill">
                                                            <i class="fa-regular fa-clock me-1"></i> En attente admin
                                                        </span>
                                                    </c:when>
                                                    <c:when test="${r.statusRecharge == 'VALIDE'}">
                                                        <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill">
                                                            <i class="fa-solid fa-check me-1"></i> Approuvé
                                                        </span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-danger-subtle text-danger border border-danger-subtle rounded-pill">
                                                            <i class="fa-solid fa-xmark me-1"></i> Rejeté
                                                        </span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="text-center py-5 text-muted">
                            <i class="fa-solid fa-receipt fa-3x mb-3 text-secondary"></i>
                            <p class="small mb-0">Aucune demande de recharge effectuée pour le moment.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>
