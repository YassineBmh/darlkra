<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Tableau de Bord Bailleur - DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-4">
    <!-- En-tête de bienvenue -->
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
        <div>
            <h2 class="fw-bold mb-1">Espace Bailleur / Locataire</h2>
            <p class="text-muted mb-0">Bienvenue, <strong>${sessionScope.currentUser.nom}</strong> ! Gérez vos annonces, votre solde et vos réservations.</p>
        </div>
        <div class="d-flex gap-2">
            <a href="${pageContext.request.contextPath}/locataire/recharge" class="btn btn-outline-success rounded-pill fw-semibold">
                <i class="fa-solid fa-wallet me-1"></i> Recharger mon solde
            </a>
            <a href="${pageContext.request.contextPath}/locataire/nouvelle-annonce" class="btn btn-primary rounded-pill fw-semibold">
                <i class="fa-solid fa-plus me-1"></i> Déposer une annonce
            </a>
        </div>
    </div>

    <!-- Cartes statistiques & Solde -->
    <div class="row g-4 mb-4">
        <!-- Solde actuel -->
        <div class="col-lg-4 col-md-6">
            <div class="card p-4 border-0 shadow-sm rounded-4 h-100 text-white" style="background: linear-gradient(135deg, #059669 0%, #10b981 100%);">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <span class="text-white-50 fw-semibold text-uppercase fs-7">Solde Disponible</span>
                    <div class="rounded-circle bg-white bg-opacity-25 p-2 text-white">
                        <i class="fa-solid fa-coins fa-lg"></i>
                    </div>
                </div>
                <h2 class="display-6 fw-bold mb-2">
                    <fmt:formatNumber value="${compte.solde}" type="number" minFractionDigits="2" maxFractionDigits="2"/> DH
                </h2>
                <div class="small text-white-50 mt-auto">
                    <i class="fa-solid fa-circle-info me-1"></i> Chaque annonce coûte 10% de son prix de loyer.
                </div>
            </div>
        </div>

        <!-- Total Annonces -->
        <div class="col-lg-4 col-md-6">
            <div class="card p-4 border-0 shadow-sm rounded-4 h-100">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <span class="text-muted fw-semibold text-uppercase fs-7">Mes Annonces</span>
                    <div class="rounded-circle bg-primary-subtle text-primary p-2">
                        <i class="fa-solid fa-building fa-lg"></i>
                    </div>
                </div>
                <h2 class="display-6 fw-bold mb-2">${not empty annonces ? annonces.size() : 0}</h2>
                <div class="small text-muted mt-auto">
                    <a href="${pageContext.request.contextPath}/locataire/annonces" class="text-primary text-decoration-none fw-semibold">
                        Voir mes annonces <i class="fa-solid fa-arrow-right ms-1"></i>
                    </a>
                </div>
            </div>
        </div>

        <!-- Réservations reçues -->
        <div class="col-lg-4 col-md-6">
            <div class="card p-4 border-0 shadow-sm rounded-4 h-100">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <span class="text-muted fw-semibold text-uppercase fs-7">Réservations Étudiants</span>
                    <div class="rounded-circle bg-warning-subtle text-warning p-2">
                        <i class="fa-solid fa-calendar-check fa-lg"></i>
                    </div>
                </div>
                <h2 class="display-6 fw-bold mb-2">${not empty reservations ? reservations.size() : 0}</h2>
                <div class="small text-muted mt-auto">
                    <a href="${pageContext.request.contextPath}/locataire/reservations" class="text-warning text-decoration-none fw-semibold">
                        Gérer les réservations <i class="fa-solid fa-arrow-right ms-1"></i>
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Annonces récentes & Réservations récentes -->
    <div class="row g-4">
        <!-- Liste de mes annonces -->
        <div class="col-lg-7">
            <div class="card border-0 shadow-sm rounded-4 p-4">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h5 class="fw-bold mb-0">Mes Dernières Annonces</h5>
                    <a href="${pageContext.request.contextPath}/locataire/annonces" class="btn btn-sm btn-outline-primary rounded-pill">Tout voir</a>
                </div>

                <c:choose>
                    <c:when test="${not empty annonces}">
                        <div class="list-group list-group-flush">
                            <c:forEach var="ann" items="${annonces}" end="4">
                                <div class="list-group-item px-0 py-3 d-flex justify-content-between align-items-center">
                                    <div class="d-flex align-items-center gap-3">
                                        <div class="rounded-3 overflow-hidden bg-light" style="width: 60px; height: 60px;">
                                            <c:choose>
                                                <c:when test="${not empty ann.images}">
                                                    <img src="${pageContext.request.contextPath}/uploads/${ann.images[0].image}"
                                                         class="w-100 h-100 object-fit-cover"
                                                         onerror="this.src='https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=100';">
                                                </c:when>
                                                <c:otherwise>
                                                    <img src="https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=100" class="w-100 h-100 object-fit-cover">
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div>
                                            <h6 class="fw-bold mb-1">${ann.titre}</h6>
                                            <span class="badge badge-type">${ann.typeLog}</span>
                                            <span class="small text-muted ms-2">${ann.prix} DH/mois</span>
                                        </div>
                                    </div>
                                    <div class="text-end">
                                        <span class="badge bg-success-subtle text-success rounded-pill mb-1">${ann.statusLog}</span>
                                        <div class="small text-muted">Exp: <fmt:formatDate value="${ann.expiration}" pattern="dd/MM/yyyy"/></div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <p class="text-muted small mb-0">Vous n'avez publié aucune annonce pour le moment.</p>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- Dernières Réservations -->
        <div class="col-lg-5">
            <div class="card border-0 shadow-sm rounded-4 p-4">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h5 class="fw-bold mb-0">Réservations Reçues</h5>
                    <a href="${pageContext.request.contextPath}/locataire/reservations" class="btn btn-sm btn-outline-warning rounded-pill">Tout voir</a>
                </div>

                <c:choose>
                    <c:when test="${not empty reservations}">
                        <div class="list-group list-group-flush">
                            <c:forEach var="res" items="${reservations}" end="4">
                                <div class="list-group-item px-0 py-3">
                                    <div class="d-flex justify-content-between align-items-start mb-1">
                                        <strong class="text-primary">${res.etudiant.nom}</strong>
                                        <c:choose>
                                            <c:when test="${res.statut == 'EN_ATTENTE'}">
                                                <span class="badge bg-warning-subtle text-warning">En attente</span>
                                            </c:when>
                                            <c:when test="${res.statut == 'ACCEPTEE'}">
                                                <span class="badge bg-success-subtle text-success">Acceptée</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-danger-subtle text-danger">${res.statut}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    <div class="small text-secondary mb-1">Logement : ${res.logement.titre}</div>
                                    <div class="small text-muted"><i class="fa-solid fa-phone me-1"></i> ${res.etudiant.telephone}</div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <p class="text-muted small mb-0">Aucune demande de réservation pour l'instant.</p>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>
