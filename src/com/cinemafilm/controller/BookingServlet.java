package com.cinemafilm.controller;

import com.cinemafilm.dao.BookingDAO;
import com.cinemafilm.dao.ShowtimeDAO;
import com.cinemafilm.model.Booking;
import com.cinemafilm.model.Showtime;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/bookings")
public class BookingServlet extends HttpServlet {

    private BookingDAO bookingDAO = new BookingDAO();
    private ShowtimeDAO showtimeDAO = new ShowtimeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String action = req.getParameter("action");

        if ("book".equals(action)) {
            int showtimeId = Integer.parseInt(req.getParameter("showtimeId"));
            Showtime st = showtimeDAO.findById(showtimeId);
            req.setAttribute("showtime", st);
            req.getRequestDispatcher("booking.jsp").forward(req, resp);
        } else if ("cancel".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            bookingDAO.cancel(id);
            resp.sendRedirect("bookings");
        } else {
            int userId = (int) session.getAttribute("userId");
            req.setAttribute("bookings", bookingDAO.findByUser(userId));
            req.getRequestDispatcher("profile.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        int showtimeId = Integer.parseInt(req.getParameter("showtimeId"));
        int seats = Integer.parseInt(req.getParameter("seats"));

        Showtime st = showtimeDAO.findById(showtimeId);
        double totalPrice = st.getPrice() * seats;

        Booking booking = new Booking();
        booking.setUserId(userId);
        booking.setShowtimeId(showtimeId);
        booking.setSeats(seats);
        booking.setTotalPrice(totalPrice);

        if (bookingDAO.create(booking)) {
            req.setAttribute("success", "Booking confirmed! " + seats + " seat(s) for $" + totalPrice);
        } else {
            req.setAttribute("error", "Booking failed. Please try again.");
        }

        req.setAttribute("bookings", bookingDAO.findByUser(userId));
        req.getRequestDispatcher("profile.jsp").forward(req, resp);
    }
}
