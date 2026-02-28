<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <jsp:include page="includes/header.jsp">
            <jsp:param name="title" value="My Profile" />
        </jsp:include>

        <div class="container py-5">

            <c:if test="${success != null}">
                <div class="alert alert-custom alert-success alert-dismissible fade show" role="alert">
                    <i class="bi bi-check-circle me-2"></i>${success}
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            <c:if test="${error != null}">
                <div class="alert alert-custom alert-danger alert-dismissible fade show" role="alert">
                    <i class="bi bi-exclamation-circle me-2"></i>${error}
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- Profile Header -->
            <div class="profile-header d-flex align-items-center gap-4">
                <div class="profile-avatar">
                    ${sessionScope.userName.substring(0,1).toUpperCase()}
                </div>
                <div>
                    <h2 class="mb-1">${sessionScope.userName}</h2>
                    <span class="genre-tag" style="font-size: 0.85rem;">
                        <i class="bi bi-shield-check me-1"></i>${sessionScope.userRole}
                    </span>
                </div>
            </div>

            <!-- Bookings Section -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h3 class="section-title">My Bookings</h3>
                <a href="movies" class="btn btn-primary-custom btn-sm">
                    <i class="bi bi-plus me-1"></i>Book Now
                </a>
            </div>

            <c:choose>
                <c:when test="${empty bookings}">
                    <div class="empty-placeholder">
                        <i class="bi bi-ticket-perforated d-block"></i>
                        <h4>No bookings yet</h4>
                        <p>Browse movies and book your first ticket!</p>
                        <a href="movies" class="btn btn-primary-custom">Browse Movies</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="table-responsive">
                        <table class="table table-dark-custom">
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>Movie</th>
                                    <th>Theater</th>
                                    <th>Date</th>
                                    <th>Time</th>
                                    <th>Seats</th>
                                    <th>Total</th>
                                    <th>Booked On</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="booking" items="${bookings}" varStatus="loop">
                                    <tr>
                                        <td>${loop.count}</td>
                                        <td style="font-weight: 600;">${booking.movieTitle}</td>
                                        <td>${booking.theaterName}</td>
                                        <td>${booking.showDate}</td>
                                        <td><span style="color: var(--accent);">${booking.showTime}</span></td>
                                        <td>${booking.seats}</td>
                                        <td><span
                                                style="color: var(--accent); font-weight: 700;">$${booking.totalPrice}</span>
                                        </td>
                                        <td style="color: var(--text-muted);">${booking.bookedAt}</td>
                                        <td>
                                            <a href="bookings?action=cancel&id=${booking.id}"
                                                class="btn btn-sm btn-delete-confirm"
                                                style="color: var(--primary); border: 1px solid var(--primary); border-radius: var(--radius-sm);">
                                                <i class="bi bi-x-circle me-1"></i>Cancel
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <jsp:include page="includes/footer.jsp" />