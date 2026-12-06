<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Gestion des Utilisateurs - Admin DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h3 class="fw-bold mb-1">Gestion des Comptes Utilisateurs</h3>
            <p class="text-muted small mb-0">Gérez les étudiants, bailleurs/locataires et administrateurs</p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-outline-secondary rounded-pill">
            <i class="fa-solid fa-arrow-left me-1"></i> Retour Dashboard
        </a>
    </div>

    <c:choose>
        <c:when test="${not empty users}">
            <div class="card border-0 shadow-sm rounded-4 overflow-hidden">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th class="py-3 px-4">Utilisateur</th>
                                <th class="py-3">Email</th>
                                <th class="py-3">Téléphone</th>
                                <th class="py-3">Genre / Âge</th>
                                <th class="py-3">Rôle</th>
                                <th class="py-3">Statut</th>
                                <th class="py-3 text-end px-4">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="u" items="${users}">
                                <tr>
                                    <td class="px-4">
                                        <div class="d-flex align-items-center gap-2">
                                            <div class="rounded-circle bg-primary-subtle text-primary d-flex align-items-center justify-content-center fw-bold" style="width: 38px; height: 38px;">
                                                ${u.nom.substring(0,1).toUpperCase()}
                                            </div>
                                            <strong>${u.nom}</strong>
                                        </div>
                                    </td>
                                    <td>${u.email}</td>
                                    <td>${u.telephone}</td>
                                    <td>
                                        <span class="badge bg-light text-dark border">${u.genre}</span>
                                        <span class="small text-muted ms-1">${u.age} ans</span>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${u.role == 'ADMIN'}">
                                                <span class="badge bg-danger rounded-pill px-3 py-1">Admin</span>
                                            </c:when>
                                            <c:when test="${u.role == 'LOCATAIRE'}">
                                                <span class="badge bg-primary rounded-pill px-3 py-1">Bailleur / Locataire</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-success rounded-pill px-3 py-1">Étudiant</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${u.statusUser == 'ACTIVE'}">
                                                <span class="badge bg-success-subtle text-success border border-success-subtle rounded-pill">Actif</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-danger-subtle text-danger border border-danger-subtle rounded-pill">Désactivé</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-end px-4">
                                        <c:if test="${u.role != 'ADMIN'}">
                                            <form action="${pageContext.request.contextPath}/admin/users/toggle" method="post" class="m-0">
                                                <input type="hidden" name="userId" value="${u.id}">
                                                <button type="submit" class="btn btn-sm ${u.statusUser == 'ACTIVE' ? 'btn-outline-danger' : 'btn-outline-success'} rounded-pill px-3">
                                                    ${u.statusUser == 'ACTIVE' ? 'Désactiver' : 'Activer'}
                                                </button>
                                            </form>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </c:when>
        <c:otherwise>
            <div class="card p-5 text-center text-muted border-dashed">
                <h5>Aucun utilisateur enregistré</h5>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="../common/footer.jsp" %>
