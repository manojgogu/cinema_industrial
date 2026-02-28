<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <jsp:include page="includes/header.jsp">
            <jsp:param name="title" value="Movies" />
        </jsp:include>

        <!-- Page Header -->
        <div class="page-header">
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-md-6">
                        <h1><i class="bi bi-film me-2"></i>Movies</h1>
                        <p class="text-secondary mb-0">Explore our collection of films</p>
                    </div>
                    <div class="col-md-6">
                        <form action="movies" method="get" class="search-bar ms-md-auto">
                            <input type="hidden" name="action" value="search">
                            <i class="bi bi-search search-icon"></i>
                            <input type="text" class="form-control form-control-dark" id="movieSearch" name="q"
                                placeholder="Search movies by title or director..." value="${searchQuery}">
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <div class="container pb-5">
            <!-- Genre Filter -->
            <div class="mb-4">
                <div class="d-flex flex-wrap gap-2">
                    <a href="movies"
                        class="btn ${selectedGenre == null ? 'btn-primary-custom' : 'btn-outline-custom'} btn-sm">All</a>
                    <c:forEach var="genre" items="${genres}">
                        <a href="movies?action=genre&id=${genre.id}"
                            class="btn ${selectedGenre == genre.id ? 'btn-primary-custom' : 'btn-outline-custom'} btn-sm">
                            ${genre.name}
                        </a>
                    </c:forEach>
                </div>
            </div>

            <!-- Movies Grid -->
            <c:if test="${searchQuery != null}">
                <p class="text-secondary mb-3">Showing results for: <strong
                        style="color: var(--accent);">"${searchQuery}"</strong></p>
            </c:if>

            <div class="row g-4">
                <c:choose>
                    <c:when test="${empty movies}">
                        <div class="col-12">
                            <div class="empty-placeholder">
                                <i class="bi bi-film d-block"></i>
                                <h4>No movies found</h4>
                                <p>Try a different search or browse all movies.</p>
                                <a href="movies" class="btn btn-primary-custom">Browse All</a>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="movie" items="${movies}">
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
                                        <div class="mt-2 mb-3">
                                            <c:forEach var="genre" items="${movie.genres}">
                                                <span class="genre-tag">${genre.name}</span>
                                            </c:forEach>
                                        </div>
                                        <a href="movies?action=view&id=${movie.id}"
                                            class="btn btn-primary-custom btn-sm w-100">
                                            View Details <i class="bi bi-arrow-right ms-1"></i>
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <jsp:include page="includes/footer.jsp" />