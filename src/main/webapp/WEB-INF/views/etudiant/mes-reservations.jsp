<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Mes Réservations - DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h3 class="fw-bold mb-1">Mes Demandes de Réservation</h3>
            <p class="text-muted small mb-0">Suivez l'état de vos réservations de logements étudiants</p>
        </div>
        <a href="${pageContext.request.contextPath}/logements" class="btn btn-primary rounded-pill fw-semibold">
            <i class="fa-solid fa-magnifying-glass me-1"></i> Chercher d'autres logements
        </a>
    </div>

    <c:choose>
        <c:when test="${not empty reservations}">
            <div class="row g-4">
                <c:forEach var="res" items="${reservations}">
                    <div class="col-lg-6">
                        <div class="card border-0 shadow-sm rounded-4 p-4 card-hover h-100">
                            <div class="d-flex justify-content-between align-items-start mb-3">
                                <div>
                                    <h5 class="fw-bold mb-1">
                                        <a href="${pageContext.request.contextPath}/logements/detail?id=${res.logement.id}" class="text-decoration-none text-dark">
                                            ${res.logement.titre}
                                        </a>
                                    </h5>
                                    <div class="small text-muted"><i class="fa-solid fa-location-dot text-danger me-1"></i> ${res.logement.region}</div>
                                </div>
                                <div>
                                    <c:choose>
                                        <c:when test="${res.statut == 'EN_ATTENTE'}">
                                            <span class="badge bg-warning-subtle text-warning border border-warning-subtle rounded-pill px-3 py-2">
                                                <i class="fa-regular fa-clock me-1"></i> En attente de réponse
                                            </span>
                                        </c:when>
                                        <c:when test="${res.statut == 'ACCEPTEE'}">
                                            <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill px-3 py-2">
                                                <i class="fa-solid fa-check me-1"></i> Réservation Acceptée !
                                            </span>
                                        </c:when>
                                        <c:when test="${res.statut == 'ANNULEE'}">
                                            <span class="badge bg-secondary-subtle text-secondary border rounded-pill px-3 py-2">
                                                Annulée
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-danger-subtle text-danger border border-danger-subtle rounded-pill px-3 py-2">
                                                <i class="fa-solid fa-xmark me-1"></i> Refusée
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>

                            <div class="p-3 bg-light rounded-3 mb-3 small">
                                <div class="row g-2">
                                    <div class="col-6">
                                        <span class="text-muted d-block">Loyer :</span>
                                        <strong>${res.logement.prix} DH / mois</strong>
                                    </div>
                                    <div class="col-6">
                                        <span class="text-muted d-block">Emménagement prévu :</span>
                                        <strong>
                                            <c:choose>
                                                <c:when test="${not empty res.dateDebut}">
                                                    <fmt:formatDate value="${res.dateDebut}" pattern="dd/MM/yyyy"/>
                                                </c:when>
                                                <c:otherwise>Dès que possible</c:otherwise>
                                            </c:choose>
                                        </strong>
                                    </div>
                                </div>
                                <c:if test="${not empty res.message}">
                                    <div class="mt-2 pt-2 border-top">
                                        <span class="text-muted">Votre message :</span>
                                        <span class="fst-italic text-secondary">"${res.message}"</span>
                                    </div>
                                </c:if>
                            </div>

                            <!-- Coordonnées du Bailleur -->
                            <div class="mt-auto pt-2 border-top d-flex justify-content-between align-items-center">
                                <div class="small">
                                    <span class="text-muted">Bailleur :</span> <strong>${res.logement.user.nom}</strong>
                                    <span class="ms-2 text-primary"><i class="fa-solid fa-phone me-1"></i>${res.logement.user.telephone}</span>
                                </div>

                                <c:if test="${res.statut == 'EN_ATTENTE'}">
                                    <form action="${pageContext.request.contextPath}/reservations/annuler" method="post" class="m-0" onsubmit="return confirm('Voulez-vous vraiment annuler cette réservation ?');">
                                        <input type="hidden" name="reservationId" value="${res.id}">
                                        <button type="submit" class="btn btn-sm btn-outline-danger rounded-pill">
                                            Annuler
                                        </button>
                                    </form>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="card p-5 text-center text-muted border-dashed">
                <i class="fa-solid fa-calendar-check fa-3x mb-3 text-secondary"></i>
                <h5>Vous n'avez pas encore de réservations</h5>
                <p class="small text-muted mb-3">Parcourez les offres de logements et envoyez votre première demande de réservation.</p>
                <div>
                    <a href="${pageContext.request.contextPath}/logements" class="btn btn-primary rounded-pill">
                        Découvrir les logements
                    </a>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="../common/footer.jsp" %>
