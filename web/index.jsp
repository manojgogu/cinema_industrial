<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <jsp:include page="includes/header.jsp">
            <jsp:param name="title" value="Home" />
        </jsp:include>

        <%-- Instantiate DAOs for home page data --%>
            <jsp:useBean id="movieDAO" class="com.cinemafilm.dao.MovieDAO" />
            <jsp:useBean id="reviewDAO" class="com.cinemafilm.dao.ReviewDAO" />

            <c:set var="topMovies" value="${movieDAO.getTopRated(6)}" />
            <c:set var="recentReviews" value="${reviewDAO.getRecent(3)}" />

            <!-- Hero Section -->
            <section class="hero-section">
                <div class="container position-relative" style="z-index:1;">
                    <div class="row align-items-center">
                        <div class="col-lg-7 animate-fade-in">
                            <h1 class="hero-title">
                                Discover the Magic of <span class="highlight">Cinema</span>
                            </h1>
                            <p class="hero-subtitle">
                                Explore thousands of movies, read reviews from fellow cinephiles, find showtimes at
                                theaters near you, and book your tickets — all in one place.
                            </p>
                            <div class="d-flex gap-3 flex-wrap">
                                <a href="movies" class="btn btn-primary-custom">
                                    <i class="bi bi-play-fill me-1"></i> Browse Movies
                                </a>
                                <a href="theaters" class="btn btn-outline-custom">
                                    <i class="bi bi-building me-1"></i> Find Theaters
                                </a>
                            </div>
                        </div>
                        <div class="col-lg-5 text-center mt-4 mt-lg-0 animate-fade-in animate-delay-2">
                            <div style="font-size: 12rem; opacity: 0.2;">🎬</div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Featured Movies Section -->
            <section class="py-5">
                <div class="container">
                    <div class="d-flex justify-content-between align-items-end mb-4">
                        <div>
                            <h2 class="section-title">Top Rated Movies</h2>
                            <p class="section-subtitle">The best films according to our community</p>
                        </div>
                        <a href="movies" class="btn btn-outline-custom btn-sm">View All <i
                                class="bi bi-arrow-right ms-1"></i></a>
                    </div>
                    <div class="row g-4">
                        <c:forEach var="movie" items="${topMovies}" varStatus="loop">
                            <div class="col-lg-4 col-md-6 animate-on-scroll">
                                <div class="movie-card">
                                    <div class="card-img-wrapper">
                                        <img src="${movie.posterUrl != null && !movie.posterUrl.isEmpty() ? movie.posterUrl : 'https://via.placeholder.com/400x550/1a1a2e/666?text=No+Poster'}"
                                            class="card-img-top" alt="${movie.title}">
                                        <div class="card-img-overlay-custom">
                                            <span class="rating-badge">
                                                <i class="bi bi-star-fill"></i> ${movie.rating}
                                            </span>
                                        </div>
                                    </div>
                                    <div class="card-body">
                                        <h5 class="card-title">${movie.title}</h5>
                                        <p class="card-text">
                                            <i class="bi bi-camera-reels me-1"></i>${movie.director} &nbsp;
                                            <i class="bi bi-calendar3 me-1"></i>${movie.releaseYear} &nbsp;
                                            <i class="bi bi-clock me-1"></i>${movie.getDurationFormatted()}
                                        </p>
                                        <div class="mt-2">
                                            <c:forEach var="genre" items="${movie.genres}">
                                                <span class="genre-tag">${genre.name}</span>
                                            </c:forEach>
                                        </div>
                                        <a href="movies?action=view&id=${movie.id}"
                                            class="btn btn-primary-custom btn-sm mt-3 w-100">
                                            View Details <i class="bi bi-arrow-right ms-1"></i>
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </section>

            <!-- Latest Reviews Section -->
            <section class="py-5" style="background: var(--bg-surface);">
                <div class="container">
                    <div class="d-flex justify-content-between align-items-end mb-4">
                        <div>
                            <h2 class="section-title">Latest Reviews</h2>
                            <p class="section-subtitle">What our community is saying</p>
                        </div>
                        <a href="reviews" class="btn btn-outline-custom btn-sm">All Reviews <i
                                class="bi bi-arrow-right ms-1"></i></a>
                    </div>
                    <div class="row g-4">
                        <c:forEach var="review" items="${recentReviews}">
                            <div class="col-md-4 animate-on-scroll">
                                <div class="review-card h-100">
                                    <div class="review-header">
                                        <span class="reviewer-name"><i
                                                class="bi bi-person-circle me-1"></i>${review.userName}</span>
                                        <span class="rating-badge">
                                            <i class="bi bi-star-fill"></i> ${review.rating}/5
                                        </span>
                                    </div>
                                    <h6 class="mb-2" style="color: var(--accent);">
                                        <i class="bi bi-film me-1"></i>${review.movieTitle}
                                    </h6>
                                    <p class="card-text mb-0">${review.comment}</p>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </section>

            <!-- Stats Strip -->
            <section class="py-5">
                <div class="container">
                    <div class="row g-4 text-center">
                        <div class="col-6 col-md-3 animate-on-scroll">
                            <div class="stat-card stat-movies p-4">
                                <div class="stat-value" style="color: var(--primary);">500+</div>
                                <div class="stat-label">Movies</div>
                            </div>
                        </div>
                        <div class="col-6 col-md-3 animate-on-scroll">
                            <div class="stat-card stat-users p-4">
                                <div class="stat-value" style="color: #6366f1;">10K+</div>
                                <div class="stat-label">Users</div>
                            </div>
                        </div>
                        <div class="col-6 col-md-3 animate-on-scroll">
                            <div class="stat-card stat-reviews p-4">
                                <div class="stat-value" style="color: var(--accent);">25K+</div>
                                <div class="stat-label">Reviews</div>
                            </div>
                        </div>
                        <div class="col-6 col-md-3 animate-on-scroll">
                            <div class="stat-card stat-theaters p-4">
                                <div class="stat-value" style="color: #8b5cf6;">50+</div>
                                <div class="stat-label">Theaters</div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <jsp:include page="includes/footer.jsp" />