<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <jsp:include page="../includes/header.jsp">
            <jsp:param name="title" value="Manage Theaters" />
        </jsp:include>

        <div class="container py-5">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h1><i class="bi bi-building me-2"></i>Manage Theaters & Showtimes</h1>
                <a href="admin" class="btn btn-outline-custom btn-sm"><i class="bi bi-arrow-left me-1"></i>Dashboard</a>
            </div>

            <div class="row g-4 mb-5">
                <!-- Add Theater -->
                <div class="col-md-6">
                    <div class="review-card h-100" style="border-color: rgba(229,9,20,0.3);">
                        <h4 class="mb-3"><i class="bi bi-building me-2" style="color: var(--accent);"></i>Add Theater
                        </h4>
                        <form action="admin" method="post">
                            <input type="hidden" name="action" value="createTheater">
                            <div class="mb-3">
                                <label class="form-label-custom">Name</label>
                                <input type="text" class="form-control form-control-dark" name="name" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label-custom">Location</label>
                                <input type="text" class="form-control form-control-dark" name="location" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label-custom">Capacity</label>
                                <input type="number" class="form-control form-control-dark" name="capacity" value="100"
                                    min="1">
                            </div>
                            <button type="submit" class="btn btn-accent"><i class="bi bi-plus me-1"></i>Add
                                Theater</button>
                        </form>
                    </div>
                </div>

                <!-- Add Showtime -->
                <div class="col-md-6">
                    <div class="review-card h-100" style="border-color: rgba(245,197,24,0.3);">
                        <h4 class="mb-3"><i class="bi bi-clock me-2" style="color: var(--accent);"></i>Add Showtime</h4>
                        <form action="admin" method="post">
                            <input type="hidden" name="action" value="createShowtime">
                            <div class="mb-3">
                                <label class="form-label-custom">Movie</label>
                                <select class="form-control form-control-dark" name="movieId" required>
                                    <option value="">Select Movie</option>
                                    <c:forEach var="movie" items="${movies}">
                                        <option value="${movie.id}">${movie.title}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label-custom">Theater</label>
                                <select class="form-control form-control-dark" name="theaterId" required>
                                    <option value="">Select Theater</option>
                                    <c:forEach var="theater" items="${theaters}">
                                        <option value="${theater.id}">${theater.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="row g-3 mb-3">
                                <div class="col-6">
                                    <label class="form-label-custom">Date</label>
                                    <input type="date" class="form-control form-control-dark" name="showDate" required>
                                </div>
                                <div class="col-6">
                                    <label class="form-label-custom">Time</label>
                                    <input type="time" class="form-control form-control-dark" name="showTime" required>
                                </div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label-custom">Price ($)</label>
                                <input type="number" class="form-control form-control-dark" name="price" value="10.00"
                                    step="0.50" min="0">
                            </div>
                            <button type="submit" class="btn btn-accent"><i class="bi bi-plus me-1"></i>Add
                                Showtime</button>
                        </form>
                    </div>
                </div>
            </div>

            <!-- Theaters Table -->
            <h4 class="mb-3">All Theaters</h4>
            <div class="table-responsive mb-5">
                <table class="table table-dark-custom">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Location</th>
                            <th>Capacity</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="theater" items="${theaters}">
                            <tr>
                                <td>${theater.id}</td>
                                <td style="font-weight: 600;">${theater.name}</td>
                                <td style="color: var(--text-secondary);">${theater.location}</td>
                                <td>${theater.capacity}</td>
                                <td>
                                    <a href="admin?action=deleteTheater&id=${theater.id}"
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

            <!-- Showtimes Table -->
            <h4 class="mb-3">All Showtimes</h4>
            <div class="table-responsive">
                <table class="table table-dark-custom">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Movie</th>
                            <th>Theater</th>
                            <th>Date</th>
                            <th>Time</th>
                            <th>Price</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="st" items="${showtimes}">
                            <tr>
                                <td>${st.id}</td>
                                <td style="font-weight: 600;">${st.movieTitle}</td>
                                <td>${st.theaterName}</td>
                                <td>${st.showDate}</td>
                                <td style="color: var(--accent);">${st.showTime}</td>
                                <td>$${st.price}</td>
                                <td>
                                    <a href="admin?action=deleteShowtime&id=${st.id}"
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