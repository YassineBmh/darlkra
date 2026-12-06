<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="DarLkra - Logements & Colocations Étudiantes au Maroc" />
<%@ include file="common/header.jsp" %>

<!-- Hero Banner & Recherche -->
<section class="py-5 text-white" style="background: linear-gradient(135deg, #1e3a8a 0%, #2563eb 50%, #3b82f6 100%);">
    <div class="container py-4">
        <div class="row align-items-center g-4">
            <div class="col-lg-7">
                <span class="badge bg-white text-primary rounded-pill px-3 py-2 fw-bold mb-3 shadow-sm">
                    <i class="fa-solid fa-graduation-cap me-1"></i> Solution Logement Étudiant n°1
                </span>
                <h1 class="display-4 fw-extrabold mb-3 text-white" style="line-height: 1.15;">
                    Trouvez votre logement étudiant en toute simplicité
                </h1>
                <p class="lead text-white-50 mb-4">
                    Studios meublés, chambres privées ou appartements en colocation adaptés aux étudiants : filtrage par ville, intervalle de prix, et genre (homme, femme ou mixte).
                </p>
                <div class="d-flex flex-wrap gap-2">
                    <a href="${pageContext.request.contextPath}/logements" class="btn btn-warning text-dark fw-bold rounded-pill px-4 py-2">
                        <i class="fa-solid fa-magnifying-glass me-1"></i> Voir toutes les annonces
                    </a>
                    <a href="${pageContext.request.contextPath}/collocations" class="btn btn-outline-light rounded-pill px-4 py-2">
                        <i class="fa-solid fa-people-roof me-1"></i> Découvrir les colocations
                    </a>
                </div>
            </div>
            
            <div class="col-lg-5">
                <div class="card p-4 shadow-lg text-dark border-0 rounded-4">
                    <h5 class="fw-bold mb-3 d-flex align-items-center gap-2">
                        <i class="fa-solid fa-sliders text-primary"></i> Recherche Rapide
                    </h5>
                    <form action="${pageContext.request.contextPath}/logements" method="get">
                        <div class="mb-3">
                            <label class="form-label small fw-semibold">Ville ou Région</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0"><i class="fa-solid fa-location-dot text-muted"></i></span>
                                <input type="text" name="region" class="form-control border-start-0" placeholder="Ex: Casablanca, Rabat, Marrakech...">
                            </div>
                        </div>

                        <div class="row g-2 mb-3">
                            <div class="col-6">
                                <label class="form-label small fw-semibold">Type de logement</label>
                                <select name="typeLog" class="form-select">
                                    <option value="">Tous les types</option>
                                    <option value="CHAMBRE">Chambre</option>
                                    <option value="STUDIO">Studio</option>
                                    <option value="APPARTEMENT">Appartement</option>
                                </select>
                            </div>
                            <div class="col-6">
                                <label class="form-label small fw-semibold">Spécifié pour</label>
                                <select name="genre" class="form-select">
                                    <option value="">Tous</option>
                                    <option value="HOMME">Hommes</option>
                                    <option value="FEMME">Femmes</option>
                                    <option value="TOUS">Mixte / Les deux</option>
                                </select>
                            </div>
                        </div>

                        <div class="row g-2 mb-3">
                            <div class="col-6">
                                <label class="form-label small fw-semibold">Prix min (DH)</label>
                                <input type="number" name="prixMin" class="form-control" placeholder="Min" min="0" step="50">
                            </div>
                            <div class="col-6">
                                <label class="form-label small fw-semibold">Prix max (DH)</label>
                                <input type="number" name="prixMax" class="form-control" placeholder="Max" min="0" step="50">
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary w-100 py-2 fw-bold rounded-pill">
                            <i class="fa-solid fa-magnifying-glass me-1"></i> Rechercher
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Points forts / Règles de la plateforme -->
<section class="py-5 bg-white border-bottom">
    <div class="container">
        <div class="row g-4 text-center">
            <div class="col-md-3 col-6">
                <div class="p-3">
                    <div class="rounded-circle bg-primary-subtle text-primary d-inline-flex p-3 mb-3">
                        <i class="fa-solid fa-percent fa-2x"></i>
                    </div>
                    <h6 class="fw-bold">10% du prix par annonce</h6>
                    <p class="text-muted small mb-0">Chaque annonce coûte 10% du loyer, déduit directement du solde du bailleur.</p>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="p-3">
                    <div class="rounded-circle bg-warning-subtle text-warning d-inline-flex p-3 mb-3">
                        <i class="fa-solid fa-calendar-check fa-2x"></i>
                    </div>
                    <h6 class="fw-bold">Durée 30 jours</h6>
                    <p class="text-muted small mb-0">Chaque annonce reste active pendant 30 jours calendaires avant expiration.</p>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="p-3">
                    <div class="rounded-circle bg-success-subtle text-success d-inline-flex p-3 mb-3">
                        <i class="fa-solid fa-building-columns fa-2x"></i>
                    </div>
                    <h6 class="fw-bold">Virement vérifié</h6>
                    <p class="text-muted small mb-0">Rechargement de solde par virement bancaire avec reçu validé par l'administrateur.</p>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="p-3">
                    <div class="rounded-circle bg-info-subtle text-info d-inline-flex p-3 mb-3">
                        <i class="fa-solid fa-people-group fa-2x"></i>
                    </div>
                    <h6 class="fw-bold">Colocations Étudiantes</h6>
                    <p class="text-muted small mb-0">Créez une session de colocation pour partager un appartement entre étudiants.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Dernières Annonces -->
<section class="py-5">
    <div class="container">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <span class="text-primary fw-bold text-uppercase fs-7">Disponibilités récentes</span>
                <h3 class="fw-bold mb-0">Dernières Annonces de Logements</h3>
            </div>
            <a href="${pageContext.request.contextPath}/logements" class="btn btn-outline-primary rounded-pill px-3">
                Voir tout <i class="fa-solid fa-arrow-right ms-1"></i>
            </a>
        </div>

        <c:choose>
            <c:when test="${not empty featuredLogements}">
                <div class="row g-4">
                    <c:forEach var="log" items="${featuredLogements}">
                        <div class="col-lg-4 col-md-6">
                            <div class="card h-100 card-hover overflow-hidden">
                                <div class="position-relative" style="height: 200px; background-color: #cbd5e1;">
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
                                        <span class="badge bg-dark bg-opacity-75 rounded-pill px-3 py-2 fw-bold text-white fs-7">
                                            ${log.prix} DH / mois
                                        </span>
                                    </div>
                                    <div class="position-absolute bottom-0 start-0 m-2 d-flex gap-1">
                                        <span class="badge badge-type rounded-pill">${log.typeLog}</span>
                                        <c:choose>
                                            <c:when test="${log.genre == 'HOMME'}">
                                                <span class="badge badge-genre-homme rounded-pill"><i class="fa-solid fa-mars me-1"></i>Hommes</span>
                                            </c:when>
                                            <c:when test="${log.genre == 'FEMME'}">
                                                <span class="badge badge-genre-femme rounded-pill"><i class="fa-solid fa-venus me-1"></i>Femmes</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-genre-tous rounded-pill"><i class="fa-solid fa-venus-mars me-1"></i>Mixte</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>

                                <div class="card-body d-flex flex-column">
                                    <h5 class="card-title fw-bold text-truncate mb-2">${log.titre}</h5>
                                    <p class="text-muted small mb-2"><i class="fa-solid fa-location-dot text-danger me-1"></i> ${log.region}</p>
                                    <p class="card-text text-secondary small flex-grow-1 text-truncate" style="max-height: 40px;">
                                        ${log.description}
                                    </p>

                                    <hr class="my-2">
                                    <div class="d-flex justify-content-between align-items-center mt-2">
                                        <small class="text-muted">
                                            <i class="fa-regular fa-clock me-1"></i> 
                                            Exp. <fmt:formatDate value="${log.expiration}" pattern="dd/MM/yyyy"/>
                                        </small>
                                        <a href="${pageContext.request.contextPath}/logements/detail?id=${log.id}" class="btn btn-sm btn-primary rounded-pill px-3">
                                            Consulter <i class="fa-solid fa-chevron-right ms-1"></i>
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
                    <i class="fa-solid fa-building-circle-exclamation fa-3x mb-3 text-secondary"></i>
                    <h5>Aucun logement actif pour le moment</h5>
                    <p class="small mb-3">Les propriétaires peuvent s'inscrire et déposer de nouvelles annonces après avoir rechargé leur solde.</p>
                    <c:if test="${sessionScope.currentUser.role == 'LOCATAIRE'}">
                        <div>
                            <a href="${pageContext.request.contextPath}/locataire/nouvelle-annonce" class="btn btn-primary rounded-pill">
                                Déposer la première annonce
                            </a>
                        </div>
                    </c:if>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<!-- Sessions de Colocation Ouvertes -->
<section class="py-5 bg-white border-top">
    <div class="container">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <span class="text-success fw-bold text-uppercase fs-7">Entraide & Économies</span>
                <h3 class="fw-bold mb-0">Sessions de Colocation Entre Étudiants</h3>
            </div>
            <a href="${pageContext.request.contextPath}/collocations" class="btn btn-outline-success rounded-pill px-3">
                Toutes les colocations <i class="fa-solid fa-arrow-right ms-1"></i>
            </a>
        </div>

        <c:choose>
            <c:when test="${not empty featuredCollocations}">
                <div class="row g-4">
                    <c:forEach var="sessionColoc" items="${featuredCollocations}">
                        <div class="col-lg-6">
                            <div class="card p-3 card-hover h-100">
                                <div class="row g-3 align-items-center">
                                    <div class="col-sm-4">
                                        <div class="rounded-3 overflow-hidden" style="height: 120px; background: #e2e8f0;">
                                            <c:choose>
                                                <c:when test="${not empty sessionColoc.logement.images}">
                                                    <img src="${pageContext.request.contextPath}/uploads/${sessionColoc.logement.images[0].image}"
                                                         class="w-100 h-100 object-fit-cover"
                                                         onerror="this.src='https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=500&auto=format&fit=crop&q=80';">
                                                </c:when>
                                                <c:otherwise>
                                                    <img src="https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=500&auto=format&fit=crop&q=80"
                                                         class="w-100 h-100 object-fit-cover">
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                    <div class="col-sm-8">
                                        <div class="d-flex justify-content-between align-items-start">
                                            <h6 class="fw-bold mb-1 text-truncate">${sessionColoc.logement.titre}</h6>
                                            <span class="badge bg-success-subtle text-success fw-bold">${sessionColoc.prixParEtudiant} DH/pers</span>
                                        </div>
                                        <p class="small text-muted mb-2"><i class="fa-solid fa-location-dot text-danger me-1"></i> ${sessionColoc.logement.region}</p>
                                        
                                        <!-- Barre de places -->
                                        <div class="mb-2">
                                            <div class="d-flex justify-content-between small text-secondary mb-1">
                                                <span>Inscrits : <strong>${sessionColoc.nbParticipants}/${sessionColoc.capacite}</strong></span>
                                                <span class="${sessionColoc.placesRestantes > 0 ? 'text-success' : 'text-danger'} fw-semibold">
                                                    ${sessionColoc.placesRestantes > 0 ? sessionColoc.placesRestantes.toString().concat(' place(s) restante(s)') : 'Complet'}
                                                </span>
                                            </div>
                                            <div class="progress" style="height: 6px;">
                                                <div class="progress-bar bg-success" role="progressbar"
                                                     style="width: ${(sessionColoc.nbParticipants / sessionColoc.capacite) * 100}%;">
                                                </div>
                                            </div>
                                        </div>

                                        <div class="d-flex justify-content-between align-items-center mt-3">
                                            <small class="text-muted">Par ${sessionColoc.proprietaire.nom}</small>
                                            <form action="${pageContext.request.contextPath}/collocations/rejoindre" method="post" class="m-0">
                                                <input type="hidden" name="sessionId" value="${sessionColoc.id}">
                                                <button type="submit" class="btn btn-sm btn-outline-success rounded-pill px-3"
                                                        ${sessionColoc.placesRestantes <= 0 ? 'disabled' : ''}>
                                                    <i class="fa-solid fa-user-plus me-1"></i> Rejoindre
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
                <div class="card p-4 text-center text-muted border-dashed">
                    <p class="mb-0">Aucune colocation ouverte actuellement. Les étudiants peuvent lancer une colocation directement depuis la page d'un logement.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<%@ include file="common/footer.jsp" %>
