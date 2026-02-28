<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Login — CineVerse</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
            <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.2/font/bootstrap-icons.css" rel="stylesheet">
            <link href="css/style.css" rel="stylesheet">
        </head>

        <body>
            <div class="auth-container">
                <div class="auth-card animate-fade-in">
                    <div class="auth-logo">🎬 CineVerse</div>
                    <p class="auth-subtitle">Welcome back! Sign in to continue</p>

                    <c:if test="${error != null}">
                        <div class="alert alert-custom alert-danger alert-dismissible fade show" role="alert">
                            <i class="bi bi-exclamation-circle me-2"></i>${error}
                            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <c:if test="${success != null}">
                        <div class="alert alert-custom alert-success alert-dismissible fade show" role="alert">
                            <i class="bi bi-check-circle me-2"></i>${success}
                            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <form action="auth" method="post" class="needs-validation" novalidate>
                        <input type="hidden" name="action" value="login">

                        <div class="mb-3">
                            <label class="form-label-custom" for="loginEmail">Email Address</label>
                            <div class="input-group">
                                <span class="input-group-text"
                                    style="background: var(--bg-input); border-color: var(--border-color); color: var(--text-muted);">
                                    <i class="bi bi-envelope"></i>
                                </span>
                                <input type="email" class="form-control form-control-dark" id="loginEmail" name="email"
                                    placeholder="you@example.com" required>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label-custom" for="loginPassword">Password</label>
                            <div class="input-group">
                                <span class="input-group-text"
                                    style="background: var(--bg-input); border-color: var(--border-color); color: var(--text-muted);">
                                    <i class="bi bi-lock"></i>
                                </span>
                                <input type="password" class="form-control form-control-dark" id="loginPassword"
                                    name="password" placeholder="Enter your password" required>
                                <button class="btn toggle-password" type="button" data-target="#loginPassword"
                                    style="background: var(--bg-input); border-color: var(--border-color); color: var(--text-muted);">
                                    <i class="bi bi-eye"></i>
                                </button>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary-custom w-100 py-2 mb-3">
                            <i class="bi bi-box-arrow-in-right me-2"></i>Sign In
                        </button>
                    </form>

                    <p class="text-center mt-3" style="color: var(--text-secondary);">
                        Don't have an account? <a href="register.jsp"
                            style="color: var(--primary-light); font-weight: 600;">Create one</a>
                    </p>
                    <p class="text-center mt-2">
                        <a href="index.jsp" style="color: var(--text-muted); font-size: 0.85rem;">
                            <i class="bi bi-arrow-left me-1"></i>Back to home
                        </a>
                    </p>
                </div>
            </div>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
            <script src="js/main.js"></script>
        </body>

        </html>