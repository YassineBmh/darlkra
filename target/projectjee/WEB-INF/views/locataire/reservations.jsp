<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Réservations des Étudiants - DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h3 class="fw-bold mb-1">Réservations Reçues des Étudiants</h3>
            <p class="text-muted small mb-0">Consultez les demandes de réservation et contactez les étudiants</p>
        </div>
    </div>

    <c:choose>
        <c:when test="${not empty reservations}">
            <div class="card border-0 shadow-sm rounded-4 overflow-hidden">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th class="py-3 px-4">Étudiant</th>
                                <th class="py-3">Logement</th>
                                <th class="py-3">Date d'emménagement</th>
                                <th class="py-3">Message</th>
                                <th class="py-3">Statut</th>
                                <th class="py-3 text-end px-4">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="res" items="${reservations}">
                                <tr>
                                    <td class="px-4">
                                        <div class="fw-bold">${res.etudiant.nom}</div>
                                        <div class="small text-muted"><i class="fa-solid fa-phone me-1"></i> ${res.etudiant.telephone}</div>
                                        <div class="small text-muted"><i class="fa-solid fa-envelope me-1"></i> ${res.etudiant.email}</div>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/logements/detail?id=${res.logement.id}" class="text-decoration-none fw-semibold">
                                            ${res.logement.titre}
                                        </a>
                                        <div class="small text-muted">${res.logement.prix} DH / mois</div>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty res.dateDebut}">
                                                <fmt:formatDate value="${res.dateDebut}" pattern="dd/MM/yyyy"/>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">Dès que possible</span>
                                            </c:otherwise>
                                        </c:choose>
                                        <div class="small text-muted">
                                            Demandé le <fmt:formatDate value="${res.dateReservation}" pattern="dd/MM/yyyy"/>
                                        </div>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty res.message}">
                                                <span class="small text-secondary fst-italic">"${res.message}"</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="small text-muted">Aucun message</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${res.statut == 'EN_ATTENTE'}">
                                                <span class="badge bg-warning-subtle text-warning border border-warning-subtle rounded-pill px-3 py-2">
                                                    En attente
                                                </span>
                                            </c:when>
                                            <c:when test="${res.statut == 'ACCEPTEE'}">
                                                <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-3 py-2">
                                                    Acceptée
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-danger-subtle text-danger border border-danger-subtle rounded-pill px-3 py-2">
                                                    ${res.statut}
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-end px-4">
                                        <c:if test="${res.statut == 'EN_ATTENTE'}">
                                            <div class="d-inline-flex gap-1">
                                                <form action="${pageContext.request.contextPath}/locataire/reservations" method="post" class="m-0">
                                                    <input type="hidden" name="reservationId" value="${res.id}">
                                                    <input type="hidden" name="action" value="accepter">
                                                    <button type="submit" class="btn btn-sm btn-success rounded-pill px-3 fw-semibold">
                                                        <i class="fa-solid fa-check me-1"></i> Accepter
                                                    </button>
                                                </form>

                                                <form action="${pageContext.request.contextPath}/locataire/reservations" method="post" class="m-0">
                                                    <input type="hidden" name="reservationId" value="${res.id}">
                                                    <input type="hidden" name="action" value="refuser">
                                                    <button type="submit" class="btn btn-sm btn-outline-danger rounded-pill px-3">
                                                        <i class="fa-solid fa-xmark me-1"></i> Refuser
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
                <i class="fa-solid fa-calendar-xmark fa-3x mb-3 text-secondary"></i>
                <h5>Aucune demande de réservation reçue</h5>
                <p class="small text-muted mb-0">Les réservations envoyées par les étudiants pour vos logements apparaîtront ici.</p>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="../common/footer.jsp" %>
