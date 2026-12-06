<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!-- Footer -->
<footer class="py-5 mt-auto">
    <div class="container">
        <div class="row g-4">
            <div class="col-lg-4 col-md-6">
                <h5 class="text-white fw-bold d-flex align-items-center gap-2 mb-3">
                    <i class="fa-solid fa-house-chimney text-primary"></i> DarLkra
                </h5>
                <p class="small text-secondary">
                    Plateforme JEE pour la gestion et la recherche de logements étudiants : studios, chambres et appartements en colocation au Maroc. Simple, transparente et sécurisée.
                </p>
                <div class="d-flex gap-3 text-secondary mt-3">
                    <a href="#" class="text-secondary"><i class="fa-brands fa-facebook fa-lg"></i></a>
                    <a href="#" class="text-secondary"><i class="fa-brands fa-instagram fa-lg"></i></a>
                    <a href="#" class="text-secondary"><i class="fa-brands fa-linkedin fa-lg"></i></a>
                </div>
            </div>

            <div class="col-lg-2 col-md-6">
                <h6 class="text-white fw-semibold mb-3">Navigation</h6>
                <ul class="list-unstyled small">
                    <li class="mb-2"><a href="${pageContext.request.contextPath}/home" class="text-secondary text-decoration-none">Accueil</a></li>
                    <li class="mb-2"><a href="${pageContext.request.contextPath}/logements" class="text-secondary text-decoration-none">Recherche logements</a></li>
                    <li class="mb-2"><a href="${pageContext.request.contextPath}/collocations" class="text-secondary text-decoration-none">Colocations ouvertes</a></li>
                </ul>
            </div>

            <div class="col-lg-3 col-md-6">
                <h6 class="text-white fw-semibold mb-3">Bailleurs & Locataires</h6>
                <ul class="list-unstyled small">
                    <li class="mb-2"><a href="${pageContext.request.contextPath}/locataire/nouvelle-annonce" class="text-secondary text-decoration-none">Publier une annonce (10% de frais)</a></li>
                    <li class="mb-2"><a href="${pageContext.request.contextPath}/locataire/recharge" class="text-secondary text-decoration-none">Recharger son solde par virement</a></li>
                    <li class="mb-2"><a href="${pageContext.request.contextPath}/locataire/reservations" class="text-secondary text-decoration-none">Consulter les réservations</a></li>
                </ul>
            </div>

            <div class="col-lg-3 col-md-6">
                <h6 class="text-white fw-semibold mb-3">Règles & Engagements</h6>
                <ul class="list-unstyled small text-secondary">
                    <li class="mb-2"><i class="fa-solid fa-check text-success me-2"></i> Annonce valide 30 jours</li>
                    <li class="mb-2"><i class="fa-solid fa-check text-success me-2"></i> Coût d'annonce : 10% du loyer</li>
                    <li class="mb-2"><i class="fa-solid fa-check text-success me-2"></i> Vérification des virements par l'admin</li>
                    <li class="mb-2"><i class="fa-solid fa-check text-success me-2"></i> Signalement anti-fraude</li>
                </ul>
            </div>
        </div>

        <hr class="border-secondary my-4">

        <div class="d-flex flex-column flex-sm-row justify-content-between align-items-center small text-secondary">
            <p class="mb-0">&copy; 2026 DarLkra - Tous droits réservés.</p>
            <p class="mb-0">Développé selon les bonnes pratiques JEE (MVC, DAO, Services, Hibernate 6, MySQL).</p>
        </div>
    </div>
</footer>

<!-- Bootstrap 5 Bundle with Popper -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
