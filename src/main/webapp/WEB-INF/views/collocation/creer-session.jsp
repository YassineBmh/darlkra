<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Créer une Session de Colocation - DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-4">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm rounded-4 p-4 p-md-5">
                <div class="mb-4">
                    <span class="badge bg-success-subtle text-success rounded-pill px-3 py-2 fw-bold mb-2">
                        <i class="fa-solid fa-people-roof me-1"></i> Entraide Étudiante
                    </span>
                    <h3 class="fw-bold mb-1">Créer une Session de Colocation</h3>
                    <p class="text-muted small mb-0">Partagez ce logement avec d'autres étudiants pour diviser le loyer</p>
                </div>

                <!-- Logement sélectionné -->
                <c:if test="${not empty logement}">
                    <div class="p-3 bg-light rounded-3 border mb-4 d-flex align-items-center gap-3">
                        <div class="rounded-3 overflow-hidden bg-white" style="width: 70px; height: 70px;">
                            <c:choose>
                                <c:when test="${not empty logement.images}">
                                    <img src="${pageContext.request.contextPath}/uploads/${logement.images[0].image}"
                                         class="w-100 h-100 object-fit-cover"
                                         onerror="this.src='https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=100';">
                                </c:when>
                                <c:otherwise>
                                    <img src="https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=100" class="w-100 h-100 object-fit-cover">
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div>
                            <h6 class="fw-bold mb-1">${logement.titre}</h6>
                            <div class="small text-muted mb-1"><i class="fa-solid fa-location-dot text-danger me-1"></i> ${logement.region} - Loyer total : <strong>${logement.prix} DH / mois</strong></div>
                            <span class="badge badge-type">${logement.typeLog}</span>
                        </div>
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/collocations/creer" method="post">
                    <input type="hidden" name="logementId" value="${logement.id}">

                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Nombre d'étudiants (Capacité totale)</label>
                            <input type="number" id="capaciteInput" name="capacite" class="form-control" value="3" min="2" max="10" required>
                            <div class="form-text small">Exemple: 3 ou 4 étudiants pour louer un appartement.</div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Genre de la colocation</label>
                            <select name="genre" class="form-select" required>
                                <option value="TOUS" ${logement.genre == 'TOUS' ? 'selected' : ''}>Mixte (Hommes et Femmes)</option>
                                <option value="FEMME" ${logement.genre == 'FEMME' ? 'selected' : ''}>Femmes uniquement</option>
                                <option value="HOMME" ${logement.genre == 'HOMME' ? 'selected' : ''}>Hommes uniquement</option>
                            </select>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Prix estimé par étudiant (DH/mois)</label>
                            <div class="input-group">
                                <input type="number" id="prixParEtudiantInput" name="prixParEtudiant" class="form-control" step="0.01" min="0" required>
                                <span class="input-group-text">DH</span>
                            </div>
                            <div class="form-text small">Calculé automatiquement selon le loyer total et la capacité.</div>
                        </div>

                        <div class="col-12">
                            <label class="form-label small fw-semibold">Description / Remarques pour les futurs colocataires</label>
                            <textarea name="description" class="form-control" rows="4" placeholder="Ex: Nous cherchons des étudiants sérieux, calmes, idéalement en faculté de sciences ou école d'ingénieurs. Non fumeurs de préférence..."></textarea>
                        </div>
                    </div>

                    <div class="p-3 bg-success-subtle text-success rounded-3 small mt-4 mb-4 d-flex align-items-center gap-2">
                        <i class="fa-solid fa-circle-check fa-lg"></i>
                        <div>En créant cette session, <strong>vous serez automatiquement inscrit comme le 1er participant</strong> de la colocation.</div>
                    </div>

                    <div class="d-flex justify-content-between align-items-center pt-3 border-top">
                        <a href="${pageContext.request.contextPath}/logements/detail?id=${logement.id}" class="btn btn-light rounded-pill px-4">
                            Retour
                        </a>
                        <button type="submit" class="btn btn-success rounded-pill px-4 fw-bold">
                            <i class="fa-solid fa-check me-1"></i> Publier la session de colocation
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
    const prixTotal = ${logement.prix != null ? logement.prix : 0};
    const inputCapacite = document.getElementById('capaciteInput');
    const inputPrixParEtudiant = document.getElementById('prixParEtudiantInput');

    function recalculerPrix() {
        const capacite = parseInt(inputCapacite.value) || 1;
        if (capacite > 0 && prixTotal > 0) {
            const parPersonne = (prixTotal / capacite).toFixed(2);
            inputPrixParEtudiant.value = parPersonne;
        }
    }

    inputCapacite.addEventListener('input', recalculerPrix);
    recalculerPrix();
</script>

<%@ include file="../common/footer.jsp" %>
