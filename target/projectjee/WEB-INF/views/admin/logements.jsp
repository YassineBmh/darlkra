<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Gestion des Logements - Admin DarLkra" />
<%@ include file="../common/header.jsp" %>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h3 class="fw-bold mb-1">Modération & Gestion des Logements</h3>
            <p class="text-muted small mb-0">Contrôlez les annonces publiées sur la plateforme</p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-outline-secondary rounded-pill">
            <i class="fa-solid fa-arrow-left me-1"></i> Retour Dashboard
        </a>
    </div>

    <c:choose>
        <c:when test="${not empty logements}">
            <div class="card border-0 shadow-sm rounded-4 overflow-hidden">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th class="py-3 px-4">Logement</th>
                                <th class="py-3">Type / Ville</th>
                                <th class="py-3">Bailleur</th>
                                <th class="py-3">Loyer</th>
                                <th class="py-3">Expiration (30j)</th>
                                <th class="py-3">Statut</th>
                                <th class="py-3 text-end px-4">Actions Modération</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="log" items="${logements}">
                                <tr>
                                    <td class="px-4">
                                        <div class="d-flex align-items-center gap-3">
                                            <div class="rounded-3 overflow-hidden bg-light" style="width: 50px; height: 50px;">
                                                <c:choose>
                                                    <c:when test="${not empty log.images}">
                                                        <img src="${pageContext.request.contextPath}/uploads/${log.images[0].image}"
                                                             class="w-100 h-100 object-fit-cover"
                                                             onerror="this.src='https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=100';">
                                                    </c:when>
                                                    <c:otherwise>
                                                        <img src="https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=100" class="w-100 h-100 object-fit-cover">
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                            <div>
                                                <a href="${pageContext.request.contextPath}/logements/detail?id=${log.id}" target="_blank" class="fw-bold text-dark text-decoration-none">
                                                    ${log.titre}
                                                </a>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <span class="badge badge-type">${log.typeLog}</span>
                                        <div class="small text-muted">${log.region}</div>
                                    </td>
                                    <td>
                                        <div class="fw-semibold">${log.user.nom}</div>
                                        <div class="small text-muted">${log.user.telephone}</div>
                                    </td>
                                    <td>
                                        <span class="fw-bold text-primary">${log.prix} DH</span>
                                    </td>
                                    <td class="small">
                                        <fmt:formatDate value="${log.expiration}" pattern="dd/MM/yyyy"/>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${log.statusLog == 'ACTIVE'}">
                                                <span class="badge bg-success-subtle text-success rounded-pill px-3 py-2">Active</span>
                                            </c:when>
                                            <c:when test="${log.statusLog == 'SUSPENDU'}">
                                                <span class="badge bg-danger-subtle text-danger rounded-pill px-3 py-2">Suspendue</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-secondary-subtle text-secondary rounded-pill px-3 py-2">${log.statusLog}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-end px-4">
                                        <div class="d-inline-flex gap-1">
                                            <c:choose>
                                                <c:when test="${log.statusLog == 'ACTIVE'}">
                                                    <form action="${pageContext.request.contextPath}/admin/logements/action" method="post" class="m-0" onsubmit="return confirm('Confirmez-vous la suspension de cette annonce ?');">
                                                        <input type="hidden" name="logementId" value="${log.id}">
                                                        <input type="hidden" name="action" value="suspendre">
                                                        <button type="submit" class="btn btn-sm btn-outline-danger rounded-pill px-3">
                                                            <i class="fa-solid fa-ban me-1"></i> Suspendre
                                                        </button>
                                                    </form>
                                                </c:when>
                                                <c:otherwise>
                                                    <form action="${pageContext.request.contextPath}/admin/logements/action" method="post" class="m-0">
                                                        <input type="hidden" name="logementId" value="${log.id}">
                                                        <input type="hidden" name="action" value="activer">
                                                        <button type="submit" class="btn btn-sm btn-outline-success rounded-pill px-3">
                                                            <i class="fa-solid fa-check me-1"></i> Réactiver
                                                        </button>
                                                    </form>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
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
                <i class="fa-solid fa-hotel fa-3x mb-3 text-secondary"></i>
                <h5>Aucun logement enregistré</h5>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="../common/footer.jsp" %>
