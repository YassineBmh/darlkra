<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle != null ? pageTitle : 'Dar Lkra - Logements Étudiants'}</title>
    
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/images/logo.png">
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome 6 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary-color: #2563eb;
            --primary-hover: #1d4ed8;
            --secondary-color: #0f172a;
            --accent-color: #f59e0b;
            --bg-light: #f8fafc;
            --card-border: #e2e8f0;
        }
        body {
            font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, sans-serif;
            background-color: var(--bg-light);
            color: #1e293b;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .navbar-brand {
            font-weight: 800;
            font-size: 1.45rem;
            color: var(--primary-color) !important;
            letter-spacing: -0.5px;
        }
        .navbar-brand span {
            color: var(--secondary-color);
        }
        .nav-link {
            font-weight: 500;
            color: #475569;
            padding: 0.5rem 0.85rem !important;
            transition: all 0.2s ease;
        }
        .nav-link:hover, .nav-link.active {
            color: var(--primary-color);
        }
        .btn-primary {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
            font-weight: 600;
            border-radius: 8px;
            padding: 0.55rem 1.25rem;
        }
        .btn-primary:hover {
            background-color: var(--primary-hover);
            border-color: var(--primary-hover);
        }
        .card {
            border-radius: 12px;
            border: 1px solid var(--card-border);
            box-shadow: 0 1px 3px 0 rgba(0, 0, 0, 0.05);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        .card-hover:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.1);
        }
        .badge-genre-homme { background-color: #e0f2fe; color: #0369a1; }
        .badge-genre-femme { background-color: #fce7f3; color: #be185d; }
        .badge-genre-tous { background-color: #f3e8ff; color: #7e22ce; }
        .badge-type { background-color: #e2e8f0; color: #334155; }
        .balance-badge {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
            font-weight: 700;
            padding: 0.4rem 0.85rem;
            border-radius: 20px;
        }
        footer {
            margin-top: auto;
            background-color: var(--secondary-color);
            color: #94a3b8;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom sticky-top shadow-sm py-2">
    <div class="container">
        <a class="navbar-brand py-0 d-flex align-items-center" href="${pageContext.request.contextPath}/home">
            <img src="${pageContext.request.contextPath}/images/logo.png" alt="DarLekra" style="height: 48px; width: auto; object-fit: contain;">
        </a>

        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarContent">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0 ms-lg-3">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/home"><i class="fa-solid fa-house me-1"></i> Accueil</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/logements"><i class="fa-solid fa-magnifying-glass me-1"></i> Logements</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/collocations"><i class="fa-solid fa-people-roof me-1"></i> Colocations</a>
                </li>
            </ul>

            <ul class="navbar-nav ms-auto align-items-center gap-2">
                <c:choose>
                    <c:when test="${not empty sessionScope.currentUser}">
                        <!-- Menu selon le rôle -->
                        <c:if test="${sessionScope.currentUser.role == 'LOCATAIRE'}">
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/locataire/recharge">
                                    <span class="balance-badge"><i class="fa-solid fa-wallet me-1"></i> Solde</span>
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="btn btn-outline-primary btn-sm rounded-pill px-3" href="${pageContext.request.contextPath}/locataire/nouvelle-annonce">
                                    <i class="fa-solid fa-plus me-1"></i> Déposer une annonce
                                </a>
                            </li>
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle d-flex align-items-center gap-2" href="#" id="locataireDropdown" role="button" data-bs-toggle="dropdown">
                                    <div class="rounded-circle bg-primary text-white d-flex align-items-center justify-content-center" style="width: 34px; height: 34px; font-weight: 700;">
                                        ${sessionScope.currentUser.nom.substring(0,1).toUpperCase()}
                                    </div>
                                    <span>${sessionScope.currentUser.nom}</span>
                                </a>
                                <ul class="dropdown-menu dropdown-menu-end shadow border-0 mt-2">
                                    <li><h6 class="dropdown-header text-uppercase fs-7 fw-bold">Espace Bailleur</h6></li>
                                    <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/locataire/dashboard"><i class="fa-solid fa-chart-pie me-2 text-primary"></i> Tableau de bord</a></li>
                                    <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/locataire/annonces"><i class="fa-solid fa-building me-2 text-primary"></i> Mes Annonces</a></li>
                                    <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/locataire/reservations"><i class="fa-solid fa-calendar-check me-2 text-primary"></i> Réservations reçues</a></li>
                                    <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/locataire/recharge"><i class="fa-solid fa-money-bill-transfer me-2 text-success"></i> Recharger mon solde</a></li>
                                    <li><hr class="dropdown-divider"></li>
                                    <li><a class="dropdown-item py-2 text-danger" href="${pageContext.request.contextPath}/auth?action=logout"><i class="fa-solid fa-right-from-bracket me-2"></i> Déconnexion</a></li>
                                </ul>
                            </li>
                        </c:if>

                        <c:if test="${sessionScope.currentUser.role == 'ETUDIANT'}">
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/etudiant/mes-reservations">
                                    <i class="fa-solid fa-calendar-days me-1"></i> Mes Réservations
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link" href="${pageContext.request.contextPath}/etudiant/mes-sessions">
                                    <i class="fa-solid fa-users me-1"></i> Mes Colocations
                                </a>
                            </li>
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle d-flex align-items-center gap-2" href="#" id="etudiantDropdown" role="button" data-bs-toggle="dropdown">
                                    <div class="rounded-circle bg-success text-white d-flex align-items-center justify-content-center" style="width: 34px; height: 34px; font-weight: 700;">
                                        ${sessionScope.currentUser.nom.substring(0,1).toUpperCase()}
                                    </div>
                                    <span>${sessionScope.currentUser.nom}</span>
                                </a>
                                <ul class="dropdown-menu dropdown-menu-end shadow border-0 mt-2">
                                    <li><h6 class="dropdown-header text-uppercase fs-7 fw-bold">Espace Étudiant</h6></li>
                                    <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/etudiant/mes-reservations"><i class="fa-solid fa-calendar-days me-2 text-success"></i> Mes Réservations</a></li>
                                    <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/etudiant/mes-sessions"><i class="fa-solid fa-people-roof me-2 text-success"></i> Mes Colocations</a></li>
                                    <li><hr class="dropdown-divider"></li>
                                    <li><a class="dropdown-item py-2 text-danger" href="${pageContext.request.contextPath}/auth?action=logout"><i class="fa-solid fa-right-from-bracket me-2"></i> Déconnexion</a></li>
                                </ul>
                            </li>
                        </c:if>

                        <c:if test="${sessionScope.currentUser.role == 'ADMIN'}">
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle d-flex align-items-center gap-2 text-danger fw-bold" href="#" id="adminDropdown" role="button" data-bs-toggle="dropdown">
                                    <i class="fa-solid fa-shield-halved"></i> Espace Admin
                                </a>
                                <ul class="dropdown-menu dropdown-menu-end shadow border-0 mt-2">
                                    <li><h6 class="dropdown-header text-uppercase fs-7 fw-bold text-danger">Administration</h6></li>
                                    <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/admin/dashboard"><i class="fa-solid fa-gauge me-2 text-danger"></i> Tableau de bord</a></li>
                                    <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/admin/recharges"><i class="fa-solid fa-file-invoice-dollar me-2 text-success"></i> Valider Recharges</a></li>
                                    <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/admin/logements"><i class="fa-solid fa-hotel me-2 text-primary"></i> Gérer Logements</a></li>
                                    <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/admin/signals"><i class="fa-solid fa-triangle-exclamation me-2 text-warning"></i> Signalements</a></li>
                                    <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/admin/users"><i class="fa-solid fa-users-gear me-2 text-info"></i> Utilisateurs</a></li>
                                    <li><hr class="dropdown-divider"></li>
                                    <li><a class="dropdown-item py-2 text-danger" href="${pageContext.request.contextPath}/auth?action=logout"><i class="fa-solid fa-right-from-bracket me-2"></i> Déconnexion</a></li>
                                </ul>
                            </li>
                        </c:if>
                    </c:when>

                    <c:otherwise>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/auth?action=login"><i class="fa-solid fa-arrow-right-to-bracket me-1"></i> Connexion</a>
                        </li>
                        <li class="nav-item">
                            <a class="btn btn-primary btn-sm rounded-pill px-3" href="${pageContext.request.contextPath}/auth?action=register"><i class="fa-solid fa-user-plus me-1"></i> Inscription</a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<!-- Alertes globales (Success / Error) -->
<div class="container mt-3">
    <c:if test="${not empty param.success or not empty success}">
        <div class="alert alert-success alert-dismissible fade show border-0 shadow-sm d-flex align-items-center" role="alert">
            <i class="fa-solid fa-circle-check fs-5 me-2"></i>
            <div>${not empty param.success ? param.success : success}</div>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <c:if test="${not empty param.error or not empty error}">
        <div class="alert alert-danger alert-dismissible fade show border-0 shadow-sm d-flex align-items-center" role="alert">
            <i class="fa-solid fa-triangle-exclamation fs-5 me-2"></i>
            <div>${not empty param.error ? param.error : error}</div>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>
</div>
