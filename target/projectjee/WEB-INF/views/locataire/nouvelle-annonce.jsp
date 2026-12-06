<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Publier une Annonce - DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-4">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm rounded-4 p-4 p-md-5">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div>
                        <h3 class="fw-bold mb-1">Publier une Nouvelle Annonce</h3>
                        <p class="text-muted small mb-0">Remplissez les informations de votre logement pour étudiants</p>
                    </div>
                    <div class="text-end">
                        <span class="badge bg-success-subtle text-success p-2 px-3 rounded-pill fw-bold fs-7">
                            <i class="fa-solid fa-wallet me-1"></i> Solde : <fmt:formatNumber value="${compte.solde}" type="number" minFractionDigits="2" maxFractionDigits="2"/> DH
                        </span>
                    </div>
                </div>

                <!-- Alerte règle de tarification 10% et 30 jours -->
                <div class="alert alert-info border-0 shadow-sm d-flex align-items-start gap-3 rounded-3 mb-4">
                    <i class="fa-solid fa-circle-info fa-lg mt-1 text-primary"></i>
                    <div class="small">
                        <strong>Règle de publication :</strong>
                        Chaque annonce coûte <strong>10% du prix du loyer</strong> mensuel. Ce montant est déduit immédiatement de votre solde lors de la publication.
                        L'annonce bénéficie d'une <strong>durée de visibilité garantie de 30 jours</strong>.
                    </div>
                </div>

                <form action="${pageContext.request.contextPath}/locataire/nouvelle-annonce" method="post" enctype="multipart/form-data">
                    <div class="row g-3">
                        <div class="col-12">
                            <label class="form-label small fw-semibold">Titre de l'annonce</label>
                            <input type="text" name="titre" class="form-control" value="${titre}" placeholder="Ex: Grand Studio Meublé proche Faculté de Médecine" required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Type de logement</label>
                            <select name="typeLog" class="form-select" required>
                                <option value="STUDIO" ${typeLog == 'STUDIO' ? 'selected' : ''}>Studio</option>
                                <option value="CHAMBRE" ${typeLog == 'CHAMBRE' ? 'selected' : ''}>Chambre</option>
                                <option value="APPARTEMENT" ${typeLog == 'APPARTEMENT' ? 'selected' : ''}>Appartement</option>
                            </select>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Ville / Région</label>
                            <input type="text" name="region" class="form-control" value="${region}" placeholder="Ex: Casablanca, Rabat, Agadir..." required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Loyer mensuel (DH)</label>
                            <div class="input-group">
                                <input type="number" id="prixLogement" name="prix" class="form-control" value="${prix}" placeholder="Ex: 2000" min="50" step="any" required>
                                <span class="input-group-text">DH</span>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label small fw-semibold">Logement réservé à</label>
                            <select name="genre" class="form-select" required>
                                <option value="HOMME" ${genre == 'HOMME' ? 'selected' : ''}>Hommes uniquement</option>
                                <option value="FEMME" ${genre == 'FEMME' ? 'selected' : ''}>Femmes uniquement</option>
                                <option value="TOUS" ${genre == 'TOUS' ? 'selected' : ''}>Mixte (Hommes ou Femmes)</option>
                            </select>
                        </div>

                        <!-- Calculateur en direct des 10% -->
                        <div class="col-12">
                            <div class="p-3 bg-light rounded-3 border d-flex justify-content-between align-items-center">
                                <div>
                                    <span class="small text-muted d-block">Frais de publication (10%) :</span>
                                    <span class="fw-bold text-danger fs-5" id="fraisAffichage">0.00 DH</span>
                                </div>
                                <div class="text-end">
                                    <span class="small text-muted d-block">Solde après publication :</span>
                                    <span class="fw-bold fs-5" id="soldeRestantAffichage"><fmt:formatNumber value="${compte.solde}" type="number" minFractionDigits="2" maxFractionDigits="2"/> DH</span>
                                </div>
                            </div>
                        </div>

                        <div class="col-12">
                            <label class="form-label small fw-semibold">Description détaillée</label>
                            <textarea name="description" class="form-control" rows="4" placeholder="Équipements inclus (Wi-Fi, cuisine équipée, ascenseur), proximité des transports et des universités..." required>${description}</textarea>
                        </div>

                        <div class="col-12">
                            <label class="form-label small fw-semibold">Photos du logement</label>
                            <input type="file" name="images" class="form-control" accept="image/*" multiple required>
                            <div class="form-text small">Vous pouvez sélectionner plusieurs photos claires de la chambre, cuisine, salle de bain.</div>
                        </div>
                    </div>

                    <div class="d-flex justify-content-between align-items-center mt-4 pt-3 border-top">
                        <a href="${pageContext.request.contextPath}/locataire/dashboard" class="btn btn-light rounded-pill px-4">
                            Annuler
                        </a>
                        <button type="submit" class="btn btn-primary rounded-pill px-4 fw-bold">
                            <i class="fa-solid fa-check me-1"></i> Confirmer et publier (-10%)
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
    const soldeActuel = ${compte.solde != null ? compte.solde : 0};
    const inputPrix = document.getElementById('prixLogement');
    const affichageFrais = document.getElementById('fraisAffichage');
    const affichageSoldeRestant = document.getElementById('soldeRestantAffichage');

    function calculerFrais() {
        const prix = parseFloat(inputPrix.value) || 0;
        const frais = prix * 0.10;
        const soldeRestant = soldeActuel - frais;

        affichageFrais.textContent = frais.toFixed(2) + " DH";
        affichageSoldeRestant.textContent = soldeRestant.toFixed(2) + " DH";

        if (soldeRestant < 0) {
            affichageSoldeRestant.className = "fw-bold text-danger fs-5";
        } else {
            affichageSoldeRestant.className = "fw-bold text-success fs-5";
        }
    }

    inputPrix.addEventListener('input', calculerFrais);
    calculerFrais();
</script>

<%@ include file="../common/footer.jsp" %>
