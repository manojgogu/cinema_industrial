<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <jsp:include page="../includes/header.jsp">
            <jsp:param name="title" value="Admin Dashboard" />
        </jsp:include>

        <div class="container py-5">

            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h1 style="font-weight: 800;"><i class="bi bi-speedometer2 me-2"></i>Admin Dashboard</h1>
                    <p class="text-secondary">Overview of your cinema portal</p>
                </div>
            </div>

            <!-- Stats Cards -->
            <div class="row g-4 mb-5">
                <div class="col-lg-4 col-md-6">
                    <div class="stat-card stat-users">
                        <i class="bi bi-people stat-icon"></i>
                        <div class="stat-label">Total Users</div>
                        <div class="stat-value" style="color: #6366f1;">${userCount}</div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="stat-card stat-movies">
                        <i class="bi bi-film stat-icon"></i>
                        <div class="stat-label">Movies</div>
                        <div class="stat-value" style="color: var(--primary);">${movieCount}</div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="stat-card stat-reviews">
                        <i class="bi bi-chat-square-text stat-icon"></i>
                        <div class="stat-label">Reviews</div>
                        <div class="stat-value" style="color: var(--accent);">${reviewCount}</div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="stat-card stat-bookings">
                        <i class="bi bi-ticket-perforated stat-icon"></i>
                        <div class="stat-label">Bookings</div>
                        <div class="stat-value" style="color: #10b981;">${bookingCount}</div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="stat-card stat-theaters">
                        <i class="bi bi-building stat-icon"></i>
                        <div class="stat-label">Theaters</div>
                        <div class="stat-value" style="color: #8b5cf6;">${theaterCount}</div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6">
                    <div class="stat-card stat-revenue">
                        <i class="bi bi-currency-dollar stat-icon"></i>
                        <div class="stat-label">Revenue</div>
                        <div class="stat-value" style="color: #f59e0b;">$${totalRevenue}</div>
                    </div>
                </div>
            </div>

            <!-- Quick Actions -->
            <div class="row g-3 mb-5">
                <div class="col-auto">
                    <a href="admin?action=users" class="btn btn-outline-custom">
                        <i class="bi bi-people me-1"></i> Manage Users
                    </a>
                </div>
                <div class="col-auto">
                    <a href="admin?action=movies" class="btn btn-outline-custom">
                        <i class="bi bi-film me-1"></i> Manage Movies
                    </a>
                </div>
                <div class="col-auto">
                    <a href="admin?action=theaters" class="btn btn-outline-custom">
                        <i class="bi bi-building me-1"></i> Manage Theaters
                    </a>
                </div>
            </div>

            <!-- Recent Reviews -->
            <h3 class="section-title mb-4">Recent Reviews</h3>
            <c:forEach var="review" items="${recentReviews}">
                <div class="review-card">
                    <div class="review-header">
                        <div>
                            <span class="reviewer-name"><i
                                    class="bi bi-person-circle me-1"></i>${review.userName}</span>
                            <span class="ms-2" style="color: var(--accent);">${review.movieTitle}</span>
                        </div>
                        <span class="rating-badge">
                            <i class="bi bi-star-fill"></i> ${review.rating}/5
                        </span>
                    </div>
                    <p class="mb-0" style="color: var(--text-secondary);">${review.comment}</p>
                </div>
            </c:forEach>

        </div>

        <jsp:include page="../includes/footer.jsp" />