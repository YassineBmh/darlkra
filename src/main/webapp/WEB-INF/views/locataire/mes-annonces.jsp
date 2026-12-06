<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Mes Annonces - DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h3 class="fw-bold mb-1">Mes Annonces Publiées</h3>
            <p class="text-muted small mb-0">Consultez et gérez l'état de vos logements</p>
        </div>
        <a href="${pageContext.request.contextPath}/locataire/nouvelle-annonce" class="btn btn-primary rounded-pill fw-semibold">
            <i class="fa-solid fa-plus me-1"></i> Nouvelle Annonce
        </a>
    </div>

    <c:choose>
        <c:when test="${not empty annonces}">
            <div class="row g-4">
                <c:forEach var="log" items="${annonces}">
                    <div class="col-lg-4 col-md-6">
                        <div class="card h-100 card-hover overflow-hidden">
                            <div class="position-relative" style="height: 180px; background-color: #cbd5e1;">
                                <c:choose>
                                    <c:when test="${not empty log.images}">
                                        <img src="${pageContext.request.contextPath}/uploads/${log.images[0].image}"
                                             class="w-100 h-100 object-fit-cover"
                                             onerror="this.src='https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=500';">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=500" class="w-100 h-100 object-fit-cover">
                                    </c:otherwise>
                                </c:choose>

                                <div class="position-absolute top-0 end-0 m-2">
                                    <c:choose>
                                        <c:when test="${log.statusLog == 'ACTIVE'}">
                                            <span class="badge bg-success rounded-pill px-3 py-2">Active</span>
                                        </c:when>
                                        <c:when test="${log.statusLog == 'LOUE'}">
                                            <span class="badge bg-secondary rounded-pill px-3 py-2">Loué</span>
                                        </c:when>
                                        <c:when test="${log.statusLog == 'SUSPENDU'}">
                                            <span class="badge bg-danger rounded-pill px-3 py-2">Suspendu</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-warning rounded-pill px-3 py-2">${log.statusLog}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>

                            <div class="card-body d-flex flex-column">
                                <h5 class="fw-bold mb-1 text-truncate">${log.titre}</h5>
                                <div class="small text-muted mb-2"><i class="fa-solid fa-location-dot me-1 text-danger"></i> ${log.region}</div>
                                
                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <span class="fs-5 fw-bold text-primary">${log.prix} DH/mois</span>
                                    <span class="badge badge-type">${log.typeLog}</span>
                                </div>

                                <div class="p-2 bg-light rounded-3 small text-muted mb-3">
                                    <div><i class="fa-regular fa-calendar me-1"></i> Publié le : <fmt:formatDate value="${log.publication}" pattern="dd/MM/yyyy"/></div>
                                    <div><i class="fa-regular fa-clock me-1"></i> Expire le : <fmt:formatDate value="${log.expiration}" pattern="dd/MM/yyyy"/></div>
                                </div>

                                <div class="mt-auto d-flex justify-content-between align-items-center pt-2 border-top">
                                    <a href="${pageContext.request.contextPath}/logements/detail?id=${log.id}" class="btn btn-sm btn-outline-primary rounded-pill">
                                        Voir
                                    </a>

                                    <div class="d-flex gap-1">
                                        <c:if test="${log.statusLog == 'ACTIVE'}">
                                            <form action="${pageContext.request.contextPath}/locataire/annonces/action" method="post" class="m-0">
                                                <input type="hidden" name="logementId" value="${log.id}">
                                                <input type="hidden" name="action" value="louer">
                                                <button type="submit" class="btn btn-sm btn-outline-secondary rounded-pill" title="Marquer comme loué">
                                                    Loué
                                                </button>
                                            </form>
                                        </c:if>
                                        <c:if test="${log.statusLog == 'LOUE'}">
                                            <form action="${pageContext.request.contextPath}/locataire/annonces/action" method="post" class="m-0">
                                                <input type="hidden" name="logementId" value="${log.id}">
                                                <input type="hidden" name="action" value="activer">
                                                <button type="submit" class="btn btn-sm btn-outline-success rounded-pill" title="Réactiver">
                                                    Réactiver
                                                </button>
                                            </form>
                                        </c:if>

                                        <form action="${pageContext.request.contextPath}/locataire/annonces/action" method="post" class="m-0" onsubmit="return confirm('Êtes-vous sûr de vouloir supprimer cette annonce ?');">
                                            <input type="hidden" name="logementId" value="${log.id}">
                                            <input type="hidden" name="action" value="supprimer">
                                            <button type="submit" class="btn btn-sm btn-outline-danger rounded-pill" title="Supprimer">
                                                <i class="fa-solid fa-trash"></i>
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="card p-5 text-center text-muted border-dashed">
                <i class="fa-solid fa-house-chimney-medical fa-3x mb-3 text-secondary"></i>
                <h5>Vous n'avez pas encore publié d'annonces</h5>
                <p class="small text-muted mb-3">Rechargez votre solde et publiez votre premier logement pour étudiants.</p>
                <div>
                    <a href="${pageContext.request.contextPath}/locataire/nouvelle-annonce" class="btn btn-primary rounded-pill">
                        Publier une annonce
                    </a>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="../common/footer.jsp" %>
