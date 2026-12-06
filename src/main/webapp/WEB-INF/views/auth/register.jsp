<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Inscription - DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-5 my-auto">
    <div class="row justify-content-center">
        <div class="col-lg-7 col-md-9">
            <div class="card p-4 p-md-5 shadow-sm border-0 rounded-4">
                <div class="text-center mb-4">
                    <div class="rounded-circle bg-primary-subtle text-primary d-inline-flex p-3 mb-2">
                        <i class="fa-solid fa-user-plus fa-2x"></i>
                    </div>
                    <h3 class="fw-bold">Créer un Compte</h3>
                    <p class="text-muted small">Rejoignez la communauté DarLkra</p>
                </div>

                <form action="${pageContext.request.contextPath}/auth" method="post">
                    <input type="hidden" name="action" value="register">

                    <!-- Choix du rôle -->
                    <div class="mb-4">
                        <label class="form-label fw-bold small text-uppercase text-secondary">Je souhaite créer un compte en tant que :</label>
                        <div class="row g-2">
                            <div class="col-6">
                                <input type="radio" class="btn-check" name="role" id="roleEtudiant" value="ETUDIANT" ${selectedRole != 'LOCATAIRE' ? 'checked' : ''}>
                                <label class="btn btn-outline-primary w-100 py-3 text-start rounded-3" for="roleEtudiant">
                                    <div class="fw-bold"><i class="fa-solid fa-graduation-cap me-1"></i> Étudiant</div>
                                    <div class="small text-muted" style="font-size: 0.8rem;">Chercher, réserver et créer des colocations</div>
                                </label>
                            </div>
                            <div class="col-6">
                                <input type="radio" class="btn-check" name="role" id="roleLocataire" value="LOCATAIRE" ${selectedRole == 'LOCATAIRE' ? 'checked' : ''}>
                                <label class="btn btn-outline-primary w-100 py-3 text-start rounded-3" for="roleLocataire">
                                    <div class="fw-bold"><i class="fa-solid fa-key me-1"></i> Bailleur / Locataire</div>
                                    <div class="small text-muted" style="font-size: 0.8rem;">Publier des annonces et gérer les réservations</div>
                                </label>
                            </div>
                        </div>
                    </div>

                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label fw-semibold small">Nom complet</label>
                            <input type="text" name="nom" class="form-control" value="${nom}" placeholder="Ex: Karim Alami" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold small">Email</label>
                            <input type="email" name="email" class="form-control" value="${email}" placeholder="karim@exemple.com" required>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-semibold small">Téléphone</label>
                            <input type="text" name="telephone" class="form-control" value="${telephone}" placeholder="0600000000" required>
                        </div>

                        <div class="col-md-3 col-6">
                            <label class="form-label fw-semibold small">Âge</label>
                            <input type="number" name="age" class="form-control" value="${age != null ? age : '20'}" min="17" max="99" required>
                        </div>

                        <div class="col-md-3 col-6">
                            <label class="form-label fw-semibold small">Genre</label>
                            <select name="genre" class="form-select" required>
                                <option value="HOMME" ${selectedGenre == 'HOMME' ? 'selected' : ''}>Homme</option>
                                <option value="FEMME" ${selectedGenre == 'FEMME' ? 'selected' : ''}>Femme</option>
                                <option value="TOUS" ${selectedGenre == 'TOUS' ? 'selected' : ''}>Autre / Tous</option>
                            </select>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-semibold small">Mot de passe</label>
                            <input type="password" name="motDePasse" class="form-control" placeholder="6 caractères min." required minlength="6">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-semibold small">Confirmer le mot de passe</label>
                            <input type="password" name="confirmationMotDePasse" class="form-control" placeholder="Répéter le mot de passe" required minlength="6">
                        </div>
                    </div>

                    <div class="mt-4">
                        <button type="submit" class="btn btn-primary w-100 py-2 fw-bold rounded-pill">
                            <i class="fa-solid fa-user-check me-1"></i> S'inscrire
                        </button>
                    </div>
                </form>

                <hr class="my-4">

                <div class="text-center small">
                    <p class="text-muted mb-0">Vous possédez déjà un compte ?
                        <a href="${pageContext.request.contextPath}/auth?action=login" class="fw-bold text-primary text-decoration-none">
                            Se connecter
                        </a>
                    </p>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>
