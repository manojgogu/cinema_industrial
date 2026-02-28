<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <jsp:include page="includes/header.jsp">
            <jsp:param name="title" value="Theaters" />
        </jsp:include>

        <div class="page-header">
            <div class="container">
                <h1><i class="bi bi-building me-2"></i>Theaters</h1>
                <p class="text-secondary mb-0">Find a theater near you and explore showtimes</p>
            </div>
        </div>

        <div class="container pb-5">
            <c:choose>
                <c:when test="${empty theaters}">
                    <div class="empty-placeholder">
                        <i class="bi bi-building d-block"></i>
                        <h4>No theaters found</h4>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="row g-4">
                        <c:forEach var="theater" items="${theaters}">
                            <div class="col-lg-4 col-md-6 animate-on-scroll">
                                <div class="theater-card">
                                    <div class="theater-icon">
                                        <i class="bi bi-camera-reels"></i>
                                    </div>
                                    <h4 style="font-weight: 700;">${theater.name}</h4>
                                    <p class="mb-2" style="color: var(--text-secondary);">
                                        <i class="bi bi-geo-alt me-1"></i>${theater.location}
                                    </p>
                                    <p class="mb-3" style="color: var(--text-muted);">
                                        <i class="bi bi-people me-1"></i>Capacity: ${theater.capacity} seats
                                    </p>
                                    <a href="theaters?action=showtimes&id=${theater.id}"
                                        class="btn btn-primary-custom btn-sm w-100">
                                        <i class="bi bi-clock me-1"></i> View Showtimes
                                    </a>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <jsp:include page="includes/footer.jsp" />