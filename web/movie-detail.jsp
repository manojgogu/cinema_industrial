<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <jsp:include page="includes/header.jsp">
            <jsp:param name="title" value="${movie.title}" />
        </jsp:include>

        <!-- Movie Detail Hero -->
        <section class="movie-detail-hero">
            <div class="container position-relative" style="z-index: 1;">
                <div class="row g-4">
                    <div class="col-md-4 text-center">
                        <img src="${movie.posterUrl != null && !movie.posterUrl.isEmpty() ? movie.posterUrl : 'https://via.placeholder.com/400x600/1a1a2e/666?text=No+Poster'}"
                            class="movie-poster-detail" alt="${movie.title}">
                    </div>
                    <div class="col-md-8">
                        <div class="d-flex align-items-center gap-3 mb-3">
                            <span class="rating-badge" style="font-size: 1.1rem; padding: 0.4rem 1rem;">
                                <i class="bi bi-star-fill"></i> ${movie.rating}
                            </span>
                            <span style="color: var(--text-muted);">${movie.getDurationFormatted()}</span>
                            <span style="color: var(--text-muted);">${movie.releaseYear}</span>
                        </div>
                        <h1 style="font-size: 2.5rem; font-weight: 800;">${movie.title}</h1>
                        <p class="mt-2 mb-3">
                            <span style="color: var(--text-secondary);"><i class="bi bi-camera-reels me-1"></i> Directed
                                by</span>
                            <strong style="color: var(--accent);">${movie.director}</strong>
                        </p>
                        <div class="mb-3">
                            <c:forEach var="genre" items="${movie.genres}">
                                <span class="genre-tag">${genre.name}</span>
                            </c:forEach>
                        </div>
                        <p style="color: var(--text-secondary); font-size: 1.05rem; line-height: 1.7;">
                            ${movie.synopsis}
                        </p>

                        <!-- Action Buttons -->
                        <div class="d-flex gap-3 mt-4">
                            <c:if test="${not empty showtimes}">
                                <a href="#showtimes" class="btn btn-primary-custom">
                                    <i class="bi bi-ticket-perforated me-1"></i> Book Tickets
                                </a>
                            </c:if>
                            <a href="#reviews" class="btn btn-outline-custom">
                                <i class="bi bi-chat-square-text me-1"></i> Read Reviews
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <div class="container py-5">
            <!-- Showtimes Section -->
            <c:if test="${not empty showtimes}">
                <section id="showtimes" class="mb-5">
                    <h3 class="section-title mb-4">Showtimes</h3>
                    <div class="d-flex flex-wrap gap-3 mt-4">
                        <c:forEach var="st" items="${showtimes}">
                            <a href="bookings?action=book&showtimeId=${st.id}" class="text-decoration-none">
                                <div class="showtime-badge">
                                    <span class="time">${st.showTime}</span>
                                    <small style="color: var(--text-secondary);">${st.showDate}</small>
                                    <small style="color: var(--text-muted);">${st.theaterName}</small>
                                    <span class="price">$${st.price}</span>
                                </div>
                            </a>
                        </c:forEach>
                    </div>
                </section>
            </c:if>

            <!-- Reviews Section -->
            <section id="reviews">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h3 class="section-title">Reviews (${reviews.size()})</h3>
                </div>

                <!-- Write Review Form (logged in users only) -->
                <c:if test="${sessionScope.userId != null}">
                    <div class="review-card mb-4" style="border-color: rgba(229,9,20,0.3);">
                        <h5 class="mb-3"><i class="bi bi-pencil-square me-2"></i>Write a Review</h5>
                        <form action="reviews" method="post">
                            <input type="hidden" name="action" value="create">
                            <input type="hidden" name="movieId" value="${movie.id}">
                            <div class="mb-3">
                                <label class="form-label-custom">Your Rating</label><br>
                                <div class="star-rating">
                                    <input type="radio" id="star5" name="rating" value="5" required>
                                    <label for="star5"><i class="bi bi-star-fill"></i></label>
                                    <input type="radio" id="star4" name="rating" value="4">
                                    <label for="star4"><i class="bi bi-star-fill"></i></label>
                                    <input type="radio" id="star3" name="rating" value="3">
                                    <label for="star3"><i class="bi bi-star-fill"></i></label>
                                    <input type="radio" id="star2" name="rating" value="2">
                                    <label for="star2"><i class="bi bi-star-fill"></i></label>
                                    <input type="radio" id="star1" name="rating" value="1">
                                    <label for="star1"><i class="bi bi-star-fill"></i></label>
                                </div>
                            </div>
                            <div class="mb-3">
                                <textarea class="form-control form-control-dark" name="comment" rows="3"
                                    placeholder="Share your thoughts about this movie..." required></textarea>
                            </div>
                            <button type="submit" class="btn btn-accent btn-sm">
                                <i class="bi bi-send me-1"></i> Submit Review
                            </button>
                        </form>
                    </div>
                </c:if>
                <c:if test="${sessionScope.userId == null}">
                    <div class="alert alert-custom mb-4">
                        <i class="bi bi-info-circle me-2"></i>
                        <a href="login.jsp" style="color: var(--primary-light);">Sign in</a> to write a review.
                    </div>
                </c:if>

                <!-- Reviews List -->
                <c:choose>
                    <c:when test="${empty reviews}">
                        <div class="empty-placeholder">
                            <i class="bi bi-chat-square-text d-block"></i>
                            <p>No reviews yet. Be the first to review!</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="review" items="${reviews}">
                            <div class="review-card">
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
                                <p class="mb-0" style="color: var(--text-secondary);">${review.comment}</p>
                                <c:if
                                    test="${sessionScope.userId == review.userId || sessionScope.userRole == 'admin'}">
                                    <div class="mt-2">
                                        <a href="reviews?action=delete&id=${review.id}&movieId=${movie.id}"
                                            class="btn btn-sm btn-delete-confirm"
                                            style="color: var(--primary); font-size: 0.8rem;">
                                            <i class="bi bi-trash me-1"></i>Delete
                                        </a>
                                    </div>
                                </c:if>
                            </div>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </section>
        </div>

        <jsp:include page="includes/footer.jsp" />