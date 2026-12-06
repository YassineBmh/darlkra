<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="${logement.titre} - DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-4">
    <!-- Breadcrumb -->
    <nav aria-label="breadcrumb" class="mb-3">
        <ol class="breadcrumb small">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home" class="text-decoration-none">Accueil</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/logements" class="text-decoration-none">Logements</a></li>
            <li class="breadcrumb-item active" aria-current="page">${logement.titre}</li>
        </ol>
    </nav>

    <div class="row g-4">
        <!-- Colonne Gauche : Photos & Description -->
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm rounded-4 overflow-hidden mb-4">
                <!-- Galerie Photos -->
                <c:choose>
                    <c:when test="${not empty logement.images}">
                        <div id="carouselLogement" class="carousel slide" data-bs-ride="carousel">
                            <div class="carousel-inner" style="max-height: 440px; background: #000;">
                                <c:forEach var="img" items="${logement.images}" varStatus="loop">
                                    <div class="carousel-item ${loop.first ? 'active' : ''}">
                                        <img src="${pageContext.request.contextPath}/uploads/${img.image}"
                                             class="d-block w-100 object-fit-cover" style="height: 440px;"
                                             onerror="this.src='https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=1000&auto=format&fit=crop&q=80';">
                                    </div>
                                </c:forEach>
                            </div>
                            <c:if test="${logement.images.size() > 1}">
                                <button class="carousel-control-prev" type="button" data-bs-target="#carouselLogement" data-bs-slide="prev">
                                    <span class="carousel-control-prev-icon" aria-label="Précédent"></span>
                                </button>
                                <button class="carousel-control-next" type="button" data-bs-target="#carouselLogement" data-bs-slide="next">
                                    <span class="carousel-control-next-icon" aria-label="Suivant"></span>
                                </button>
                            </c:if>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div style="height: 380px; background: #cbd5e1;">
                            <img src="https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=1000&auto=format&fit=crop&q=80"
                                 class="w-100 h-100 object-fit-cover" alt="Logement">
                        </div>
                    </c:otherwise>
                </c:choose>

                <div class="card-body p-4">
                    <div class="d-flex flex-wrap justify-content-between align-items-start gap-2 mb-3">
                        <div>
                            <h2 class="fw-bold mb-1">${logement.titre}</h2>
                            <p class="text-muted"><i class="fa-solid fa-location-dot text-danger me-1"></i> ${logement.region}</p>
                        </div>
                        <div class="text-end">
                            <span class="fs-3 fw-extrabold text-primary">${logement.prix} DH</span>
                            <span class="text-muted small">/ mois</span>
                        </div>
                    </div>

                    <!-- Badges d'informations -->
                    <div class="d-flex flex-wrap gap-2 mb-4">
                        <span class="badge badge-type py-2 px-3 rounded-pill fs-7"><i class="fa-solid fa-building me-1"></i> ${logement.typeLog}</span>
                        <c:choose>
                            <c:when test="${logement.genre == 'HOMME'}">
                                <span class="badge badge-genre-homme py-2 px-3 rounded-pill fs-7"><i class="fa-solid fa-mars me-1"></i> Logement réservé aux Hommes</span>
                            </c:when>
                            <c:when test="${logement.genre == 'FEMME'}">
                                <span class="badge badge-genre-femme py-2 px-3 rounded-pill fs-7"><i class="fa-solid fa-venus me-1"></i> Logement réservé aux Femmes</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge badge-genre-tous py-2 px-3 rounded-pill fs-7"><i class="fa-solid fa-venus-mars me-1"></i> Mixte (Homme ou Femme)</span>
                            </c:otherwise>
                        </c:choose>
                        <span class="badge bg-light text-secondary border py-2 px-3 rounded-pill fs-7">
                            <i class="fa-regular fa-clock me-1"></i> Valide jusqu'au : <fmt:formatDate value="${logement.expiration}" pattern="dd/MM/yyyy"/>
                        </span>
                    </div>

                    <h5 class="fw-bold mb-2">Description du logement</h5>
                    <p class="text-secondary" style="white-space: pre-line; line-height: 1.7;">
                        ${logement.description}
                    </p>
                </div>
            </div>

            <!-- Colocations ouvertes pour ce logement -->
            <div class="card border-0 shadow-sm rounded-4 p-4 mb-4">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h5 class="fw-bold mb-0 d-flex align-items-center gap-2">
                        <i class="fa-solid fa-people-roof text-success"></i> Sessions de colocation pour ce logement
                    </h5>
                    <a href="${pageContext.request.contextPath}/collocations/creer?logementId=${logement.id}" class="btn btn-outline-success btn-sm rounded-pill px-3">
                        <i class="fa-solid fa-plus me-1"></i> Lancer une colocation
                    </a>
                </div>

                <c:choose>
                    <c:when test="${not empty collocations}">
                        <div class="list-group list-group-flush">
                            <c:forEach var="coloc" items="${collocations}">
                                <div class="list-group-item px-0 py-3 d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-3">
                                    <div>
                                        <div class="fw-bold mb-1">Session initiée par ${coloc.proprietaire.nom}</div>
                                        <div class="small text-muted mb-1">
                                            Capacité : <strong>${coloc.nbParticipants} / ${coloc.capacite} étudiants</strong> |
                                            Part : <span class="text-success fw-bold">${coloc.prixParEtudiant} DH / mois</span>
                                        </div>
                                        <c:if test="${not empty coloc.description}">
                                            <p class="small text-secondary mb-0">"${coloc.description}"</p>
                                        </c:if>
                                    </div>
                                    <div>
                                        <form action="${pageContext.request.contextPath}/collocations/rejoindre" method="post" class="m-0">
                                            <input type="hidden" name="sessionId" value="${coloc.id}">
                                            <button type="submit" class="btn btn-success btn-sm rounded-pill px-3"
                                                    ${coloc.placesRestantes <= 0 ? 'disabled' : ''}>
                                                <i class="fa-solid fa-user-plus me-1"></i> Rejoindre la session
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <p class="text-muted small mb-0">Aucune colocation n'a été créée pour ce logement pour le moment. Vous pouvez lancer une colocation et inviter d'autres étudiants à s'inscrire !</p>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- Colonne Droite : Contact Bailleur & Actions -->
        <div class="col-lg-4">
            <div class="card border-0 shadow-sm rounded-4 p-4 mb-4 sticky-top" style="top: 80px;">
                <h5 class="fw-bold mb-3">Informations du Bailleur</h5>

                <div class="d-flex align-items-center gap-3 mb-3 p-3 bg-light rounded-3">
                    <div class="rounded-circle bg-primary text-white d-flex align-items-center justify-content-center fw-bold" style="width: 48px; height: 48px; font-size: 1.2rem;">
                        ${logement.user.nom.substring(0,1).toUpperCase()}
                    </div>
                    <div>
                        <div class="fw-bold">${logement.user.nom}</div>
                        <div class="small text-muted"><i class="fa-solid fa-user-tag me-1"></i> Propriétaire / Bailleur</div>
                    </div>
                </div>

                <ul class="list-unstyled small mb-4">
                    <li class="mb-2"><i class="fa-solid fa-phone text-primary me-2"></i> ${logement.user.telephone}</li>
                    <li class="mb-2"><i class="fa-solid fa-envelope text-primary me-2"></i> ${logement.user.email}</li>
                </ul>

                <!-- Boutons d'actions -->
                <div class="d-grid gap-2">
                    <!-- Bouton Réserver -->
                    <button type="button" class="btn btn-primary py-2 fw-bold rounded-pill" data-bs-toggle="modal" data-bs-target="#reservationModal">
                        <i class="fa-solid fa-calendar-check me-1"></i> Réserver ce logement
                    </button>

                    <!-- Bouton Créer Colocation -->
                    <a href="${pageContext.request.contextPath}/collocations/creer?logementId=${logement.id}" class="btn btn-outline-success py-2 fw-bold rounded-pill">
                        <i class="fa-solid fa-people-roof me-1"></i> Créer une session colocation
                    </a>

                    <!-- Bouton Signaler -->
                    <button type="button" class="btn btn-link text-danger text-decoration-none small mt-2" data-bs-toggle="modal" data-bs-target="#signalModal">
                        <i class="fa-solid fa-flag me-1"></i> Signaler cette annonce
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Modal Réservation -->
<div class="modal fade" id="reservationModal" tabindex="-1" aria-labelledby="reservationModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content rounded-4 border-0">
            <div class="modal-header border-0 pb-0">
                <h5 class="modal-title fw-bold" id="reservationModalLabel">Réserver ce Logement</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <form action="${pageContext.request.contextPath}/reservations/creer" method="post">
                <div class="modal-body">
                    <input type="hidden" name="logementId" value="${logement.id}">
                    <p class="text-muted small">Votre demande de réservation sera transmise au bailleur qui pourra l'examiner et l'accepter.</p>

                    <div class="mb-3">
                        <label class="form-label small fw-semibold">Date d'emménagement souhaitée</label>
                        <input type="date" name="dateDebut" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label small fw-semibold">Message au propriétaire (Optionnel)</label>
                        <textarea name="message" class="form-control" rows="3" placeholder="Présentez-vous brièvement (école, filière, durée prévue du séjour)..."></textarea>
                    </div>
                </div>
                <div class="modal-footer border-0 pt-0">
                    <button type="button" class="btn btn-light rounded-pill" data-bs-dismiss="modal">Annuler</button>
                    <button type="submit" class="btn btn-primary rounded-pill px-4 fw-bold">Confirmer la réservation</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Modal Signalement -->
<div class="modal fade" id="signalModal" tabindex="-1" aria-labelledby="signalModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content rounded-4 border-0">
            <div class="modal-header border-0 pb-0">
                <h5 class="modal-title fw-bold text-danger" id="signalModalLabel">
                    <i class="fa-solid fa-triangle-exclamation me-1"></i> Signaler cette Annonce
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <form action="${pageContext.request.contextPath}/signals/creer" method="post">
                <div class="modal-body">
                    <input type="hidden" name="logementId" value="${logement.id}">
                    <p class="text-muted small">Aidez-nous à garder DarLkra fiable. Décrivez le problème constaté avec cette annonce (fausses photos, arnaque, logement déjà loué, prix non conforme...).</p>

                    <div class="mb-3">
                        <label class="form-label small fw-semibold">Motif du signalement</label>
                        <textarea name="description" class="form-control" rows="4" placeholder="Expliquez en détail le problème..." required></textarea>
                    </div>
                </div>
                <div class="modal-footer border-0 pt-0">
                    <button type="button" class="btn btn-light rounded-pill" data-bs-dismiss="modal">Annuler</button>
                    <button type="submit" class="btn btn-danger rounded-pill px-4 fw-bold">Envoyer le signalement</button>
                </div>
            </form>
        </div>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>
