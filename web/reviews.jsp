<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <jsp:include page="includes/header.jsp">
            <jsp:param name="title" value="Reviews" />
        </jsp:include>

        <div class="page-header">
            <div class="container">
                <h1><i class="bi bi-chat-square-text me-2"></i>Community Reviews</h1>
                <p class="text-secondary mb-0">See what our community thinks about the latest films</p>
            </div>
        </div>

        <div class="container pb-5">
            <c:choose>
                <c:when test="${empty reviews}">
                    <div class="empty-placeholder">
                        <i class="bi bi-chat-square-text d-block"></i>
                        <h4>No reviews yet</h4>
                        <p>Be the first to share your thoughts on a movie!</p>
                        <a href="movies" class="btn btn-primary-custom">Browse Movies</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="row g-4">
                        <c:forEach var="review" items="${reviews}">
                            <div class="col-md-6 animate-on-scroll">
                                <div class="review-card h-100">
                                    <div class="review-header">
                                        <div>
                                            <span class="reviewer-name"><i
                                                    class="bi bi-person-circle me-1"></i>${review.userName}</span>
                                            <span class="review-date ms-2">${review.createdAt}</span>
                                        </div>
                                        <span class="rating-badge">
                                            <i class="bi bi-star-fill"></i> ${review.rating}/5
                                        </span>
                                    </div>
                                    <h6 class="mb-2">
                                        <a href="movies?action=view&id=${review.movieId}" style="color: var(--accent);">
                                            <i class="bi bi-film me-1"></i>${review.movieTitle}
                                        </a>
                                    </h6>
                                    <p class="mb-0" style="color: var(--text-secondary);">${review.comment}</p>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <jsp:include page="includes/footer.jsp" />