<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <jsp:include page="includes/header.jsp">
            <jsp:param name="title" value="Showtimes" />
        </jsp:include>

        <div class="page-header">
            <div class="container">
                <h1><i class="bi bi-clock me-2"></i>Showtimes</h1>
                <c:if test="${theater != null}">
                    <p class="text-secondary mb-0">
                        <i class="bi bi-building me-1"></i>${theater.name} — ${theater.location}
                    </p>
                </c:if>
            </div>
        </div>

        <div class="container pb-5">
            <c:choose>
                <c:when test="${empty showtimes}">
                    <div class="empty-placeholder">
                        <i class="bi bi-clock d-block"></i>
                        <h4>No upcoming showtimes</h4>
                        <p>Check back later for new screenings.</p>
                        <a href="theaters" class="btn btn-primary-custom">Browse Theaters</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="table-responsive">
                        <table class="table table-dark-custom">
                            <thead>
                                <tr>
                                    <th>Movie</th>
                                    <th>Date</th>
                                    <th>Time</th>
                                    <th>Theater</th>
                                    <th>Price</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="st" items="${showtimes}">
                                    <tr>
                                        <td>
                                            <a href="movies?action=view&id=${st.movieId}"
                                                style="color: var(--text-primary); font-weight: 600;">
                                                ${st.movieTitle}
                                            </a>
                                        </td>
                                        <td>${st.showDate}</td>
                                        <td><span style="color: var(--accent); font-weight: 600;">${st.showTime}</span>
                                        </td>
                                        <td>${st.theaterName}</td>
                                        <td><span style="color: var(--accent);">$${st.price}</span></td>
                                        <td>
                                            <a href="bookings?action=book&showtimeId=${st.id}"
                                                class="btn btn-primary-custom btn-sm">
                                                <i class="bi bi-ticket-perforated me-1"></i>Book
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