package com.cinemafilm.controller;

import com.cinemafilm.dao.*;
import com.cinemafilm.model.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.sql.Time;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();
    private MovieDAO movieDAO = new MovieDAO();
    private TheaterDAO theaterDAO = new TheaterDAO();
    private ReviewDAO reviewDAO = new ReviewDAO();
    private BookingDAO bookingDAO = new BookingDAO();
    private ShowtimeDAO showtimeDAO = new ShowtimeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("userRole"))) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String action = req.getParameter("action");
        if (action == null)
            action = "dashboard";

        switch (action) {
            case "users":
                req.setAttribute("users", userDAO.findAll());
                req.getRequestDispatcher("admin/manage-users.jsp").forward(req, resp);
                break;
            case "movies":
                req.setAttribute("movies", movieDAO.findAll());
                req.setAttribute("genres", movieDAO.getAllGenres());
                req.getRequestDispatcher("admin/manage-movies.jsp").forward(req, resp);
                break;
            case "theaters":
                req.setAttribute("theaters", theaterDAO.findAll());
                req.setAttribute("movies", movieDAO.findAll());
                req.setAttribute("showtimes", showtimeDAO.findAll());
                req.getRequestDispatcher("admin/manage-theaters.jsp").forward(req, resp);
                break;
            case "deleteUser":
                userDAO.delete(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect("admin?action=users");
                break;
            case "deleteMovie":
                movieDAO.delete(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect("admin?action=movies");
                break;
            case "deleteTheater":
                theaterDAO.delete(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect("admin?action=theaters");
                break;
            case "deleteShowtime":
                showtimeDAO.delete(Integer.parseInt(req.getParameter("id")));
                resp.sendRedirect("admin?action=theaters");
                break;
            default:
                // Dashboard
                req.setAttribute("userCount", userDAO.getCount());
                req.setAttribute("movieCount", movieDAO.getCount());
                req.setAttribute("reviewCount", reviewDAO.getCount());
                req.setAttribute("bookingCount", bookingDAO.getCount());
                req.setAttribute("theaterCount", theaterDAO.getCount());
                req.setAttribute("totalRevenue", bookingDAO.getTotalRevenue());
                req.setAttribute("recentReviews", reviewDAO.getRecent(5));
                req.getRequestDispatcher("admin/dashboard.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("userRole"))) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String action = req.getParameter("action");

        if ("createMovie".equals(action)) {
            Movie movie = new Movie();
            movie.setTitle(req.getParameter("title"));
            movie.setDirector(req.getParameter("director"));
            movie.setReleaseYear(parseInt(req.getParameter("releaseYear"), 2024));
            movie.setDuration(parseInt(req.getParameter("duration"), 120));
            movie.setSynopsis(req.getParameter("synopsis"));
            movie.setPosterUrl(req.getParameter("posterUrl"));
            movie.setRating(parseDouble(req.getParameter("rating"), 0.0));
            int[] genreIds = getIntArray(req.getParameterValues("genreIds"));
            movieDAO.create(movie, genreIds);
            resp.sendRedirect("admin?action=movies");

        } else if ("createTheater".equals(action)) {
            Theater theater = new Theater();
            theater.setName(req.getParameter("name"));
            theater.setLocation(req.getParameter("location"));
            theater.setCapacity(parseInt(req.getParameter("capacity"), 100));
            theaterDAO.create(theater);
            resp.sendRedirect("admin?action=theaters");

        } else if ("createShowtime".equals(action)) {
            Showtime showtime = new Showtime();
            showtime.setMovieId(parseInt(req.getParameter("movieId"), 0));
            showtime.setTheaterId(parseInt(req.getParameter("theaterId"), 0));
            showtime.setShowDate(Date.valueOf(req.getParameter("showDate")));
            showtime.setShowTime(Time.valueOf(req.getParameter("showTime") + ":00"));
            showtime.setPrice(parseDouble(req.getParameter("price"), 10.0));
            showtimeDAO.create(showtime);
            resp.sendRedirect("admin?action=theaters");

        } else if ("updateUser".equals(action)) {
            User user = new User();
            user.setId(parseInt(req.getParameter("id"), 0));
            user.setName(req.getParameter("name"));
            user.setEmail(req.getParameter("email"));
            user.setRole(req.getParameter("role"));
            userDAO.update(user);
            resp.sendRedirect("admin?action=users");
        }
    }

    private int parseInt(String s, int def) {
        try {
            return Integer.parseInt(s);
        } catch (Exception e) {
            return def;
        }
    }

    private double parseDouble(String s, double def) {
        try {
            return Double.parseDouble(s);
        } catch (Exception e) {
            return def;
        }
    }

    private int[] getIntArray(String[] arr) {
        if (arr == null)
            return new int[0];
        int[] result = new int[arr.length];
        for (int i = 0; i < arr.length; i++)
            result[i] = parseInt(arr[i], 0);
        return result;
    }
}
