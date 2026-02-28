<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <jsp:include page="includes/header.jsp">
            <jsp:param name="title" value="Book Tickets" />
        </jsp:include>

        <div class="page-header">
            <div class="container">
                <h1><i class="bi bi-ticket-perforated me-2"></i>Book Tickets</h1>
            </div>
        </div>

        <div class="container pb-5">
            <c:choose>
                <c:when test="${showtime == null}">
                    <div class="empty-placeholder">
                        <i class="bi bi-ticket-perforated d-block"></i>
                        <h4>Showtime not found</h4>
                        <a href="movies" class="btn btn-primary-custom">Browse Movies</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="row g-4">
                        <div class="col-md-7">
                            <div class="booking-summary">
                                <h4 class="mb-4"><i class="bi bi-film me-2" style="color: var(--accent);"></i>Booking
                                    Details</h4>

                                <div class="row g-3 mb-4">
                                    <div class="col-sm-6">
                                        <div class="p-3"
                                            style="background: var(--bg-surface); border-radius: var(--radius-md);">
                                            <small
                                                style="color: var(--text-muted); text-transform: uppercase; letter-spacing: 1px;">Movie</small>
                                            <p class="mb-0 mt-1" style="font-weight: 600; font-size: 1.1rem;">
                                                ${showtime.movieTitle}</p>
                                        </div>
                                    </div>
                                    <div class="col-sm-6">
                                        <div class="p-3"
                                            style="background: var(--bg-surface); border-radius: var(--radius-md);">
                                            <small
                                                style="color: var(--text-muted); text-transform: uppercase; letter-spacing: 1px;">Theater</small>
                                            <p class="mb-0 mt-1" style="font-weight: 600;">${showtime.theaterName}</p>
                                        </div>
                                    </div>
                                    <div class="col-sm-4">
                                        <div class="p-3"
                                            style="background: var(--bg-surface); border-radius: var(--radius-md);">
                                            <small
                                                style="color: var(--text-muted); text-transform: uppercase; letter-spacing: 1px;">Date</small>
                                            <p class="mb-0 mt-1" style="font-weight: 600;">${showtime.showDate}</p>
                                        </div>
                                    </div>
                                    <div class="col-sm-4">
                                        <div class="p-3"
                                            style="background: var(--bg-surface); border-radius: var(--radius-md);">
                                            <small
                                                style="color: var(--text-muted); text-transform: uppercase; letter-spacing: 1px;">Time</small>
                                            <p class="mb-0 mt-1" style="font-weight: 600; color: var(--accent);">
                                                ${showtime.showTime}</p>
                                        </div>
                                    </div>
                                    <div class="col-sm-4">
                                        <div class="p-3"
                                            style="background: var(--bg-surface); border-radius: var(--radius-md);">
                                            <small
                                                style="color: var(--text-muted); text-transform: uppercase; letter-spacing: 1px;">Price/Seat</small>
                                            <p class="mb-0 mt-1" style="font-weight: 600; color: var(--accent);">
                                                $${showtime.price}</p>
                                        </div>
                                    </div>
                                </div>

                                <form action="bookings" method="post">
                                    <input type="hidden" name="showtimeId" value="${showtime.id}">
                                    <input type="hidden" id="pricePerSeat" value="${showtime.price}">

                                    <div class="mb-4">
                                        <label class="form-label-custom" for="seatCount">Number of Seats</label>
                                        <input type="number" class="form-control form-control-dark" id="seatCount"
                                            name="seats" min="1" max="10" value="1" required style="max-width: 200px;">
                                    </div>

                                    <div class="d-flex justify-content-between align-items-center p-3 mb-4"
                                        style="background: var(--bg-surface); border-radius: var(--radius-md); border: 1px solid var(--border-color);">
                                        <span style="color: var(--text-secondary); font-weight: 500;">Total
                                            Amount</span>
                                        <span class="total-price" id="totalPrice">$${showtime.price}</span>
                                    </div>

                                    <button type="submit" class="btn btn-accent w-100 py-3" style="font-size: 1.1rem;">
                                        <i class="bi bi-ticket-perforated me-2"></i>Confirm Booking
                                    </button>
                                </form>
                            </div>
                        </div>

                        <div class="col-md-5">
                            <div class="booking-summary text-center">
                                <i class="bi bi-info-circle d-block mb-3"
                                    style="font-size: 2rem; color: var(--accent);"></i>
                                <h5 class="mb-3">Booking Information</h5>
                                <ul class="list-unstyled text-start" style="color: var(--text-secondary);">
                                    <li class="mb-2"><i class="bi bi-check-circle me-2"
                                            style="color: #10b981;"></i>Select 1–10 seats per booking</li>
                                    <li class="mb-2"><i class="bi bi-check-circle me-2"
                                            style="color: #10b981;"></i>Instant confirmation</li>
                                    <li class="mb-2"><i class="bi bi-check-circle me-2" style="color: #10b981;"></i>Free
                                        cancellation available</li>
                                    <li class="mb-2"><i class="bi bi-check-circle me-2" style="color: #10b981;"></i>View
                                        bookings in your profile</li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <jsp:include page="includes/footer.jsp" />