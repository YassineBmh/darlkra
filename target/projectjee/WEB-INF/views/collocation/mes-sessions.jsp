<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Mes Sessions de Colocation - DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h3 class="fw-bold mb-1">Mes Sessions de Colocation</h3>
            <p class="text-muted small mb-0">Retrouvez les groupes de colocation que vous avez créés ou rejoints</p>
        </div>
        <a href="${pageContext.request.contextPath}/collocations" class="btn btn-primary rounded-pill fw-semibold">
            <i class="fa-solid fa-magnifying-glass me-1"></i> Explorer les colocations
        </a>
    </div>

    <c:choose>
        <c:when test="${not empty mesSessions}">
            <div class="row g-4">
                <c:forEach var="s" items="${mesSessions}">
                    <div class="col-lg-6">
                        <div class="card p-4 border-0 shadow-sm rounded-4 h-100">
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

                            <div class="p-3 bg-light rounded-3 my-3">
                                <div class="d-flex justify-content-between small mb-1">
                                    <span>Participants : <strong>${s.nbParticipants} / ${s.capacite}</strong></span>
                                    <span class="${s.placesRestantes > 0 ? 'text-success fw-bold' : 'text-danger fw-bold'}">
                                        ${s.placesRestantes > 0 ? s.placesRestantes.toString().concat(' place(s) disponible(s)') : 'Complet'}
                                    </span>
                                </div>
                                <div class="progress mb-3" style="height: 8px;">
                                    <div class="progress-bar bg-success" role="progressbar"
                                         style="width: ${(s.nbParticipants / s.capacite) * 100}%;">
                                    </div>
                                </div>

                                <h6 class="small fw-bold text-secondary text-uppercase mb-2">Vos colocataires :</h6>
                                <div class="list-group list-group-flush">
                                    <c:forEach var="part" items="${s.participations}">
                                        <div class="list-group-item px-0 py-1 bg-transparent d-flex justify-content-between align-items-center small">
                                            <div>
                                                <i class="fa-solid fa-user-graduate text-primary me-2"></i>
                                                <strong>${part.etudiant.nom}</strong>
                                                <c:if test="${part.etudiant.id == s.proprietaire.id}">
                                                    <span class="badge bg-primary-subtle text-primary ms-1">Initiateur</span>
                                                </c:if>
                                            </div>
                                            <div class="text-muted"><i class="fa-solid fa-phone me-1"></i>${part.etudiant.telephone}</div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </div>

                            <div class="mt-auto pt-2 border-top d-flex justify-content-between align-items-center">
                                <small class="text-muted">Loyer total de l'appartement : ${s.logement.prix} DH</small>
                                <form action="${pageContext.request.contextPath}/collocations/quitter" method="post" class="m-0" onsubmit="return confirm('Voulez-vous vraiment quitter ce groupe de colocation ?');">
                                    <input type="hidden" name="sessionId" value="${s.id}">
                                    <button type="submit" class="btn btn-sm btn-outline-danger rounded-pill px-3">
                                        <i class="fa-solid fa-right-from-bracket me-1"></i> Quitter
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="card p-5 text-center text-muted border-dashed">
                <i class="fa-solid fa-people-roof fa-3x mb-3 text-secondary"></i>
                <h5>Vous ne participez à aucune colocation actuellement</h5>
                <p class="small text-muted mb-3">Rejoignez un groupe existant ou créez-en un nouveau depuis la page d'un logement.</p>
                <div>
                    <a href="${pageContext.request.contextPath}/collocations" class="btn btn-primary rounded-pill">
                        Voir les colocations ouvertes
                    </a>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="../common/footer.jsp" %>
