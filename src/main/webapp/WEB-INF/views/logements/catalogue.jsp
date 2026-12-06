<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Catalogue des Logements - DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-4">
    <!-- Barre de titre & filtres -->
    <div class="card p-4 shadow-sm border-0 rounded-4 mb-4">
        <h4 class="fw-bold mb-3 d-flex align-items-center gap-2">
            <i class="fa-solid fa-filter text-primary"></i> Filtrer les logements étudiants
        </h4>
        <form action="${pageContext.request.contextPath}/logements" method="get">
            <div class="row g-3 align-items-end">
                <div class="col-lg-3 col-md-6">
                    <label class="form-label small fw-semibold">Ville / Région</label>
                    <div class="input-group">
                        <span class="input-group-text bg-light"><i class="fa-solid fa-location-dot text-muted"></i></span>
                        <input type="text" name="region" class="form-control" value="${searchRegion}" placeholder="Toutes les villes">
                    </div>
                </div>

                <div class="col-lg-2 col-md-6">
                    <label class="form-label small fw-semibold">Type de logement</label>
                    <select name="typeLog" class="form-select">
                        <option value="">Tous les types</option>
                        <option value="CHAMBRE" ${searchTypeLog == 'CHAMBRE' ? 'selected' : ''}>Chambre</option>
                        <option value="STUDIO" ${searchTypeLog == 'STUDIO' ? 'selected' : ''}>Studio</option>
                        <option value="APPARTEMENT" ${searchTypeLog == 'APPARTEMENT' ? 'selected' : ''}>Appartement</option>
                    </select>
                </div>

                <div class="col-lg-2 col-md-6">
                    <label class="form-label small fw-semibold">Genre cible</label>
                    <select name="genre" class="form-select">
                        <option value="">Tous</option>
                        <option value="HOMME" ${searchGenre == 'HOMME' ? 'selected' : ''}>Hommes</option>
                        <option value="FEMME" ${searchGenre == 'FEMME' ? 'selected' : ''}>Femmes</option>
                        <option value="TOUS" ${searchGenre == 'TOUS' ? 'selected' : ''}>Mixte</option>
                    </select>
                </div>

                <div class="col-lg-3 col-md-6">
                    <label class="form-label small fw-semibold">Intervalle Prix (DH)</label>
                    <div class="input-group">
                        <input type="number" name="prixMin" class="form-control" placeholder="Min" value="${searchPrixMin}" min="0">
                        <span class="input-group-text">-</span>
                        <input type="number" name="prixMax" class="form-control" placeholder="Max" value="${searchPrixMax}" min="0">
                    </div>
                </div>

                <div class="col-lg-2 col-md-12">
                    <div class="d-flex gap-2">
                        <button type="submit" class="btn btn-primary w-100 rounded-pill fw-bold">
                            <i class="fa-solid fa-magnifying-glass me-1"></i> Filtrer
                        </button>
                        <a href="${pageContext.request.contextPath}/logements" class="btn btn-light rounded-pill border" title="Réinitialiser">
                            <i class="fa-solid fa-rotate-left"></i>
                        </a>
                    </div>
                </div>
            </div>
        </form>
    </div>

    <!-- Résultats de la recherche -->
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h5 class="fw-bold mb-0">
            Logements Disponibles
            <span class="badge bg-secondary-subtle text-secondary rounded-pill ms-2 fs-7">
                ${not empty logements ? logements.size() : 0} résultat(s)
            </span>
        </h5>
    </div>

    <c:choose>
        <c:when test="${not empty logements}">
            <div class="row g-4">
                <c:forEach var="log" items="${logements}">
                    <div class="col-lg-4 col-md-6">
                        <div class="card h-100 card-hover overflow-hidden">
                            <div class="position-relative" style="height: 220px; background-color: #cbd5e1;">
                                <c:choose>
                                    <c:when test="${not empty log.images}">
                                        <img src="${pageContext.request.contextPath}/uploads/${log.images[0].image}"
                                             alt="${log.titre}" class="w-100 h-100 object-fit-cover"
                                             onerror="this.src='https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=600&auto=format&fit=crop&q=80';">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=600&auto=format&fit=crop&q=80"
                                             alt="Logement" class="w-100 h-100 object-fit-cover">
                                    </c:otherwise>
                                </c:choose>

                                <div class="position-absolute top-0 end-0 m-2">
                                    <span class="badge bg-dark bg-opacity-75 rounded-pill px-3 py-2 fw-bold text-white fs-7 shadow-sm">
                                        ${log.prix} DH / mois
                                    </span>
                                </div>

                                <div class="position-absolute bottom-0 start-0 m-2 d-flex gap-1">
                                    <span class="badge badge-type rounded-pill shadow-sm">${log.typeLog}</span>
                                    <c:choose>
                                        <c:when test="${log.genre == 'HOMME'}">
                                            <span class="badge badge-genre-homme rounded-pill shadow-sm"><i class="fa-solid fa-mars me-1"></i>Hommes</span>
                                        </c:when>
                                        <c:when test="${log.genre == 'FEMME'}">
                                            <span class="badge badge-genre-femme rounded-pill shadow-sm"><i class="fa-solid fa-venus me-1"></i>Femmes</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-genre-tous rounded-pill shadow-sm"><i class="fa-solid fa-venus-mars me-1"></i>Mixte</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>

                            <div class="card-body d-flex flex-column">
                                <h5 class="card-title fw-bold text-truncate mb-1">${log.titre}</h5>
                                <p class="text-muted small mb-2"><i class="fa-solid fa-location-dot text-danger me-1"></i> ${log.region}</p>
                                <p class="card-text text-secondary small flex-grow-1 text-truncate" style="max-height: 40px;">
                                    ${log.description}
                                </p>

                                <hr class="my-2">
                                <div class="d-flex justify-content-between align-items-center mt-2">
                                    <small class="text-muted">
                                        <i class="fa-regular fa-clock me-1"></i> Exp. <fmt:formatDate value="${log.expiration}" pattern="dd/MM/yyyy"/>
                                    </small>
                                    <a href="${pageContext.request.contextPath}/logements/detail?id=${log.id}" class="btn btn-sm btn-primary rounded-pill px-3">
                                        Voir l'annonce <i class="fa-solid fa-arrow-right ms-1"></i>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="card p-5 text-center text-muted border-dashed">
                <i class="fa-solid fa-building-circle-xmark fa-3x mb-3 text-secondary"></i>
                <h5>Aucun logement ne correspond à vos critères de recherche</h5>
                <p class="small text-muted mb-3">Essayez d'élargir vos filtres (choisir toutes les villes ou augmenter le prix max).</p>
                <div>
                    <a href="${pageContext.request.contextPath}/logements" class="btn btn-outline-primary rounded-pill">
                        Réinitialiser tous les filtres
                    </a>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="../common/footer.jsp" %>
