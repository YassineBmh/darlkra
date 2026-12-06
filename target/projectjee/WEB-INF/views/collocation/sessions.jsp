<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Colocations Étudiantes - DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h3 class="fw-bold mb-1">Sessions de Colocation Entre Étudiants</h3>
            <p class="text-muted small mb-0">Partagez un appartement ou une maison entre plusieurs étudiants pour réduire vos coûts</p>
        </div>
        <div class="d-flex gap-2">
            <c:if test="${sessionScope.currentUser.role == 'ETUDIANT'}">
                <a href="${pageContext.request.contextPath}/etudiant/mes-sessions" class="btn btn-outline-success rounded-pill fw-semibold">
                    <i class="fa-solid fa-users me-1"></i> Mes Colocations
                </a>
            </c:if>
            <a href="${pageContext.request.contextPath}/logements" class="btn btn-primary rounded-pill fw-semibold">
                <i class="fa-solid fa-plus me-1"></i> Créer une session depuis un logement
            </a>
        </div>
    </div>

    <c:choose>
        <c:when test="${not empty sessions}">
            <div class="row g-4">
                <c:forEach var="s" items="${sessions}">
                    <div class="col-lg-6">
                        <div class="card p-4 card-hover h-100 border-0 shadow-sm rounded-4">
                            <div class="d-flex justify-content-between align-items-start mb-2">
                                <div>
                                    <h5 class="fw-bold mb-1">
                                        <a href="${pageContext.request.contextPath}/logements/detail?id=${s.logement.id}" class="text-decoration-none text-dark">
                                            ${s.logement.titre}
                                        </a>
                                    </h5>
                                    <div class="small text-muted"><i class="fa-solid fa-location-dot text-danger me-1"></i> ${s.logement.region}</div>
                                </div>
                                <span class="badge bg-success-subtle text-success fs-6 fw-bold px-3 py-2 rounded-pill">
                                    ${s.prixParEtudiant} DH / mois
                                </span>
                            </div>

                            <!-- Image & Détails -->
                            <div class="row g-3 align-items-center my-2">
                                <div class="col-sm-4">
                                    <div class="rounded-3 overflow-hidden bg-light" style="height: 110px;">
                                        <c:choose>
                                            <c:when test="${not empty s.logement.images}">
                                                <img src="${pageContext.request.contextPath}/uploads/${s.logement.images[0].image}"
                                                     class="w-100 h-100 object-fit-cover"
                                                     onerror="this.src='https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=300';">
                                            </c:when>
                                            <c:otherwise>
                                                <img src="https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=300" class="w-100 h-100 object-fit-cover">
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                                <div class="col-sm-8">
                                    <div class="d-flex gap-2 mb-2">
                                        <span class="badge badge-type">${s.logement.typeLog}</span>
                                        <c:choose>
                                            <c:when test="${s.genre == 'HOMME'}">
                                                <span class="badge badge-genre-homme"><i class="fa-solid fa-mars me-1"></i>Réservé Hommes</span>
                                            </c:when>
                                            <c:when test="${s.genre == 'FEMME'}">
                                                <span class="badge badge-genre-femme"><i class="fa-solid fa-venus me-1"></i>Réservé Femmes</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-genre-tous"><i class="fa-solid fa-venus-mars me-1"></i>Mixte</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    <p class="small text-secondary mb-0 text-truncate" style="max-height: 40px;">
                                        ${not empty s.description ? s.description : s.logement.description}
                                    </p>
                                </div>
                            </div>

                            <!-- Barre de places -->
                            <div class="my-3 p-3 bg-light rounded-3">
                                <div class="d-flex justify-content-between small mb-1">
                                    <span>Étudiants inscrits : <strong>${s.nbParticipants} / ${s.capacite}</strong></span>
                                    <span class="${s.placesRestantes > 0 ? 'text-success fw-bold' : 'text-danger fw-bold'}">
                                        ${s.placesRestantes > 0 ? s.placesRestantes.toString().concat(' place(s) disponible(s)') : 'Complet'}
                                    </span>
                                </div>
                                <div class="progress" style="height: 8px;">
                                    <div class="progress-bar bg-success" role="progressbar"
                                         style="width: ${(s.nbParticipants / s.capacite) * 100}%;">
                                    </div>
                                </div>

                                <!-- Liste des participants -->
                                <div class="mt-2 pt-2 border-top d-flex flex-wrap gap-2 align-items-center">
                                    <span class="small text-muted">Membres :</span>
                                    <c:forEach var="part" items="${s.participations}">
                                        <span class="badge bg-white text-dark border small fw-normal">
                                            <i class="fa-solid fa-user-graduate me-1 text-primary"></i> ${part.etudiant.nom}
                                        </span>
                                    </c:forEach>
                                </div>
                            </div>

                            <!-- Bouton Rejoindre -->
                            <div class="mt-auto d-flex justify-content-between align-items-center pt-2">
                                <small class="text-muted">Initiée par <strong>${s.proprietaire.nom}</strong></small>

                                <c:choose>
                                    <c:when test="${not empty sessionScope.currentUser and sessionScope.currentUser.role == 'ETUDIANT'}">
                                        <c:choose>
                                            <c:when test="${s.isParticipant(sessionScope.currentUser.id)}">
                                                <span class="badge bg-primary-subtle text-primary px-3 py-2 rounded-pill">
                                                    <i class="fa-solid fa-check me-1"></i> Déjà inscrit
                                                </span>
                                            </c:when>
                                            <c:when test="${s.placesRestantes <= 0}">
                                                <span class="badge bg-secondary-subtle text-secondary px-3 py-2 rounded-pill">Complet</span>
                                            </c:when>
                                            <c:otherwise>
                                                <form action="${pageContext.request.contextPath}/collocations/rejoindre" method="post" class="m-0">
                                                    <input type="hidden" name="sessionId" value="${s.id}">
                                                    <button type="submit" class="btn btn-success rounded-pill px-4 fw-bold">
                                                        <i class="fa-solid fa-user-plus me-1"></i> S'inscrire à cette session
                                                    </button>
                                                </form>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="${pageContext.request.contextPath}/auth?action=login" class="btn btn-outline-success rounded-pill px-3">
                                            Connectez-vous pour rejoindre
                                        </a>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="card p-5 text-center text-muted border-dashed">
                <i class="fa-solid fa-people-roof fa-3x mb-3 text-secondary"></i>
                <h5>Aucune session de colocation disponible pour l'instant</h5>
                <p class="small text-muted mb-3">Sélectionnez un appartement ou un grand logement et lancez vous-même une colocation !</p>
                <div>
                    <a href="${pageContext.request.contextPath}/logements" class="btn btn-primary rounded-pill">
                        Parcourir les logements
                    </a>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="../common/footer.jsp" %>
