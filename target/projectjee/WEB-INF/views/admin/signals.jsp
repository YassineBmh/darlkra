<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Signalements des Logements - Admin DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h3 class="fw-bold mb-1"><i class="fa-solid fa-triangle-exclamation text-danger me-2"></i> Signalements Reçus</h3>
            <p class="text-muted small mb-0">Alertes envoyées par les étudiants concernant des logements suspects ou non conformes</p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-outline-secondary rounded-pill">
            <i class="fa-solid fa-arrow-left me-1"></i> Retour Dashboard
        </a>
    </div>

    <c:choose>
        <c:when test="${not empty signals}">
            <div class="card border-0 shadow-sm rounded-4 overflow-hidden">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th class="py-3 px-4">Date Signalement</th>
                                <th class="py-3">Étudiant Signalant</th>
                                <th class="py-3">Logement Concerné</th>
                                <th class="py-3">Motif & Description</th>
                                <th class="py-3">Bailleur du Logement</th>
                                <th class="py-3 text-end px-4">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="sig" items="${signals}">
                                <tr>
                                    <td class="px-4 small">
                                        ${sig.formattedDate}
                                    </td>
                                    <td>
                                        <div class="fw-bold text-primary">${sig.etudiant.nom}</div>
                                        <div class="small text-muted"><i class="fa-solid fa-envelope me-1"></i>${sig.etudiant.email}</div>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/logements/detail?id=${sig.logement.id}" target="_blank" class="fw-bold text-decoration-none">
                                            ${sig.logement.titre}
                                        </a>
                                        <div class="small text-muted">${sig.logement.region} - ${sig.logement.prix} DH</div>
                                    </td>
                                    <td>
                                        <div class="p-2 bg-light rounded text-danger small fst-italic">
                                            "${sig.description}"
                                        </div>
                                    </td>
                                    <td>
                                        <div class="fw-semibold">${sig.logement.user.nom}</div>
                                        <div class="small text-muted">${sig.logement.user.telephone}</div>
                                    </td>
                                    <td class="text-end px-4">
                                        <div class="d-inline-flex gap-1">
                                            <!-- Suspendre le logement -->
                                            <form action="${pageContext.request.contextPath}/admin/logements/action" method="post" class="m-0" onsubmit="return confirm('Suspendre ce logement signalé ?');">
                                                <input type="hidden" name="logementId" value="${sig.logement.id}">
                                                <input type="hidden" name="action" value="suspendre">
                                                <button type="submit" class="btn btn-sm btn-outline-danger rounded-pill" title="Suspendre le logement">
                                                    <i class="fa-solid fa-ban me-1"></i> Suspendre
                                                </button>
                                            </form>

                                            <!-- Clôturer le signalement -->
                                            <form action="${pageContext.request.contextPath}/admin/signals/supprimer" method="post" class="m-0" onsubmit="return confirm('Marquer ce signalement comme traité ?');">
                                                <input type="hidden" name="userId" value="${sig.etudiant.id}">
                                                <input type="hidden" name="logementId" value="${sig.logement.id}">
                                                <button type="submit" class="btn btn-sm btn-outline-secondary rounded-pill" title="Marquer comme traité">
                                                    <i class="fa-solid fa-check"></i>
                                                </button>
                                            </form>
                                        </div>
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
                <i class="fa-solid fa-circle-check fa-3x mb-3 text-success"></i>
                <h5>Aucun signalement en attente</h5>
                <p class="small text-muted mb-0">Tous les logements sont en règle et aucun étudiant n'a signalé d'irrégularité.</p>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="../common/footer.jsp" %>
