<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <jsp:include page="../includes/header.jsp">
            <jsp:param name="title" value="Manage Movies" />
        </jsp:include>

        <div class="container py-5">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h1><i class="bi bi-film me-2"></i>Manage Movies</h1>
                <a href="admin" class="btn btn-outline-custom btn-sm"><i class="bi bi-arrow-left me-1"></i>Dashboard</a>
            </div>

            <!-- Add Movie Form -->
            <div class="review-card mb-5" style="border-color: rgba(229,9,20,0.3);">
                <h4 class="mb-3"><i class="bi bi-plus-circle me-2" style="color: var(--accent);"></i>Add New Movie</h4>
                <form action="admin" method="post">
                    <input type="hidden" name="action" value="createMovie">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label-custom">Title</label>
                            <input type="text" class="form-control form-control-dark" name="title" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label-custom">Director</label>
                            <input type="text" class="form-control form-control-dark" name="director" required>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label-custom">Year</label>
                            <input type="number" class="form-control form-control-dark" name="releaseYear" value="2024"
                                min="1900" max="2030">
                        </div>
                        <div class="col-md-3">
                            <label class="form-label-custom">Duration (min)</label>
                            <input type="number" class="form-control form-control-dark" name="duration" value="120"
                                min="1">
                        </div>
                        <div class="col-md-3">
                            <label class="form-label-custom">Rating</label>
                            <input type="number" class="form-control form-control-dark" name="rating" value="0"
                                step="0.1" min="0" max="10">
                        </div>
                        <div class="col-md-3">
                            <label class="form-label-custom">Genres</label>
                            <select class="form-control form-control-dark" name="genreIds" multiple
                                style="min-height: 80px;">
                                <c:forEach var="genre" items="${genres}">
                                    <option value="${genre.id}">${genre.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-12">
                            <label class="form-label-custom">Poster URL</label>
                            <input type="text" class="form-control form-control-dark" name="posterUrl"
                                placeholder="https://...">
                        </div>
                        <div class="col-md-12">
                            <label class="form-label-custom">Synopsis</label>
                            <textarea class="form-control form-control-dark" name="synopsis" rows="3"></textarea>
                        </div>
                    </div>
                    <button type="submit" class="btn btn-accent mt-3">
                        <i class="bi bi-plus me-1"></i> Add Movie
                    </button>
                </form>
            </div>

            <!-- Movies Table -->
            <h4 class="mb-3">All Movies (${movies.size()})</h4>
            <div class="table-responsive">
                <table class="table table-dark-custom">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Title</th>
                            <th>Director</th>
                            <th>Year</th>
                            <th>Rating</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="movie" items="${movies}">
                            <tr>
                                <td>${movie.id}</td>
                                <td style="font-weight: 600;">${movie.title}</td>
                                <td>${movie.director}</td>
                                <td>${movie.releaseYear}</td>
                                <td><span class="rating-badge"><i class="bi bi-star-fill"></i> ${movie.rating}</span>
                                </td>
                                <td>
                                    <a href="movies?action=view&id=${movie.id}"
                                        class="btn btn-sm btn-outline-custom me-1" style="padding: 0.25rem 0.5rem;">
                                        <i class="bi bi-eye"></i>
                                    </a>
                                    <a href="admin?action=deleteMovie&id=${movie.id}"
                                        class="btn btn-sm btn-delete-confirm"
                                        style="color: var(--primary); border: 1px solid var(--primary); padding: 0.25rem 0.5rem; border-radius: var(--radius-sm);">
                                        <i class="bi bi-trash"></i>
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>

        <jsp:include page="../includes/footer.jsp" />