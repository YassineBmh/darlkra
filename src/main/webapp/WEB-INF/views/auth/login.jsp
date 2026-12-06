<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Connexion - DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-5 my-auto">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card p-4 p-md-5 shadow-sm border-0 rounded-4">
                <div class="text-center mb-4">
                    <div class="rounded-circle bg-primary-subtle text-primary d-inline-flex p-3 mb-2">
                        <i class="fa-solid fa-arrow-right-to-bracket fa-2x"></i>
                    </div>
                    <h3 class="fw-bold">Connexion</h3>
                    <p class="text-muted small">Accédez à votre espace étudiant ou bailleur</p>
                </div>

                <form action="${pageContext.request.contextPath}/auth" method="post">
                    <input type="hidden" name="action" value="login">

                    <div class="mb-3">
                        <label class="form-label fw-semibold small">Adresse Email</label>
                        <div class="input-group">
                            <span class="input-group-text bg-light"><i class="fa-solid fa-envelope text-muted"></i></span>
                            <input type="email" name="email" class="form-control" value="${email}" placeholder="nom@exemple.com" required>
                        </div>
                    </div>

                    <div class="mb-4">
                        <div class="d-flex justify-content-between align-items-center">
                            <label class="form-label fw-semibold small mb-0">Mot de passe</label>
                        </div>
                        <div class="input-group mt-1">
                            <span class="input-group-text bg-light"><i class="fa-solid fa-lock text-muted"></i></span>
                            <input type="password" name="motDePasse" class="form-control" placeholder="••••••••" required>
                        </div>
                    </div>

                    <button type="submit" class="btn btn-primary w-100 py-2 fw-bold rounded-pill">
                        <i class="fa-solid fa-right-to-bracket me-1"></i> Se connecter
                    </button>
                </form>

                <hr class="my-4">

                <div class="text-center small">
                    <p class="text-muted mb-2">Vous n'avez pas encore de compte ?</p>
                    <a href="${pageContext.request.contextPath}/auth?action=register" class="fw-bold text-primary text-decoration-none">
                        Créer un compte Étudiant ou Bailleur
                    </a>
                </div>

            </div>
        </div>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>
