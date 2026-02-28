<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Register — CineVerse</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
            <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.2/font/bootstrap-icons.css" rel="stylesheet">
            <link href="css/style.css" rel="stylesheet">
        </head>

        <body>
            <div class="auth-container">
                <div class="auth-card animate-fade-in" style="max-width: 480px;">
                    <div class="auth-logo">🎬 CineVerse</div>
                    <p class="auth-subtitle">Create your account and join the community</p>

                    <c:if test="${error != null}">
                        <div class="alert alert-custom alert-danger alert-dismissible fade show" role="alert">
                            <i class="bi bi-exclamation-circle me-2"></i>${error}
                            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <form action="auth" method="post" class="needs-validation" novalidate>
                        <input type="hidden" name="action" value="register">

                        <div class="mb-3">
                            <label class="form-label-custom" for="regName">Full Name</label>
                            <div class="input-group">
                                <span class="input-group-text"
                                    style="background: var(--bg-input); border-color: var(--border-color); color: var(--text-muted);">
                                    <i class="bi bi-person"></i>
                                </span>
                                <input type="text" class="form-control form-control-dark" id="regName" name="name"
                                    placeholder="John Doe" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label-custom" for="regEmail">Email Address</label>
                            <div class="input-group">
                                <span class="input-group-text"
                                    style="background: var(--bg-input); border-color: var(--border-color); color: var(--text-muted);">
                                    <i class="bi bi-envelope"></i>
                                </span>
                                <input type="email" class="form-control form-control-dark" id="regEmail" name="email"
                                    placeholder="you@example.com" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label-custom" for="registerPassword">Password</label>
                            <div class="input-group">
                                <span class="input-group-text"
                                    style="background: var(--bg-input); border-color: var(--border-color); color: var(--text-muted);">
                                    <i class="bi bi-lock"></i>
                                </span>
                                <input type="password" class="form-control form-control-dark" id="registerPassword"
                                    name="password" placeholder="Create a strong password" required minlength="6">
                                <button class="btn toggle-password" type="button" data-target="#registerPassword"
                                    style="background: var(--bg-input); border-color: var(--border-color); color: var(--text-muted);">
                                    <i class="bi bi-eye"></i>
                                </button>
                            </div>
                            <div class="progress mt-2" style="height: 4px; background: var(--bg-input);">
                                <div class="progress-bar" id="passwordStrength" role="progressbar" style="width: 0;">
                                </div>
                            </div>
                            <small class="text-muted" style="font-size: 0.75rem;">Minimum 6 characters</small>
                        </div>

                        <div class="mb-4">
                            <label class="form-label-custom" for="regConfirm">Confirm Password</label>
                            <div class="input-group">
                                <span class="input-group-text"
                                    style="background: var(--bg-input); border-color: var(--border-color); color: var(--text-muted);">
                                    <i class="bi bi-lock-fill"></i>
                                </span>
                                <input type="password" class="form-control form-control-dark" id="regConfirm"
                                    name="confirmPassword" placeholder="Confirm your password" required>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary-custom w-100 py-2 mb-3">
                            <i class="bi bi-person-plus me-2"></i>Create Account
                        </button>
                    </form>

                    <p class="text-center mt-3" style="color: var(--text-secondary);">
                        Already have an account? <a href="login.jsp"
                            style="color: var(--primary-light); font-weight: 600;">Sign in</a>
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