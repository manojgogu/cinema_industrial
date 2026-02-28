<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${param.title != null ? param.title : 'CineVerse'} — Cinema & Film Portal</title>
    <meta name="description" content="CineVerse — Your ultimate destination for movies, reviews, showtimes, and ticket booking.">
    <!-- Bootstrap 5.3 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.2/font/bootstrap-icons.css" rel="stylesheet">
    <!-- Custom styles -->
    <link href="css/style.css" rel="stylesheet">
</head>
<body>

<!-- Navigation -->
<nav class="navbar navbar-expand-lg navbar-dark fixed-top">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <span class="brand-icon">🎬</span> CineVerse
        </a>
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="mainNav">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link" href="index.jsp"><i class="bi bi-house-door me-1"></i>Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="movies"><i class="bi bi-film me-1"></i>Movies</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="reviews"><i class="bi bi-chat-square-text me-1"></i>Reviews</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="theaters"><i class="bi bi-building me-1"></i>Theaters</a>
                </li>
            </ul>
            <ul class="navbar-nav ms-auto">
                <c:choose>
                    <c:when test="${sessionScope.userId != null}">
                        <c:if test="${sessionScope.userRole == 'admin'}">
                            <li class="nav-item">
                                <a class="nav-link" href="admin"><i class="bi bi-speedometer2 me-1"></i>Admin</a>
                            </li>
                        </c:if>
                        <li class="nav-item">
                            <a class="nav-link" href="bookings"><i class="bi bi-person-circle me-1"></i>${sessionScope.userName}</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link btn-nav-login ms-2" href="auth?action=logout"><i class="bi bi-box-arrow-right me-1"></i>Logout</a>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item">
                            <a class="nav-link" href="login.jsp"><i class="bi bi-box-arrow-in-right me-1"></i>Login</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link btn-nav-login ms-2" href="register.jsp">Sign Up</a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<!-- Spacer for fixed navbar -->
<div style="height: 76px;"></div>
