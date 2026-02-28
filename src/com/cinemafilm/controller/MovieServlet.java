package com.cinemafilm.controller;

import com.cinemafilm.dao.MovieDAO;
import com.cinemafilm.dao.ReviewDAO;
import com.cinemafilm.dao.ShowtimeDAO;
import com.cinemafilm.model.Movie;
import com.cinemafilm.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/movies")
public class MovieServlet extends HttpServlet {

    private MovieDAO movieDAO = new MovieDAO();
    private ReviewDAO reviewDAO = new ReviewDAO();
    private ShowtimeDAO showtimeDAO = new ShowtimeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null)
            action = "list";

        switch (action) {
            case "view":
                viewMovie(req, resp);
                break;
            case "search":
                searchMovies(req, resp);
                break;
            case "genre":
                filterByGenre(req, resp);
                break;
            case "create":
                showCreateForm(req, resp);
                break;
            case "edit":
                showEditForm(req, resp);
                break;
            case "delete":
                deleteMovie(req, resp);
                break;
            default:
                listMovies(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("create".equals(action)) {
            createMovie(req, resp);
        } else if ("update".equals(action)) {
            updateMovie(req, resp);
        }
    }

    private void listMovies(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("movies", movieDAO.findAll());
        req.setAttribute("genres", movieDAO.getAllGenres());
        req.getRequestDispatcher("movies.jsp").forward(req, resp);
    }

    private void viewMovie(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        Movie movie = movieDAO.findById(id);
        if (movie != null) {
            req.setAttribute("movie", movie);
            req.setAttribute("reviews", reviewDAO.findByMovie(id));
            req.setAttribute("showtimes", showtimeDAO.findByMovie(id));
            req.getRequestDispatcher("movie-detail.jsp").forward(req, resp);
        } else {
            resp.sendRedirect("movies");
        }
    }

    private void searchMovies(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String keyword = req.getParameter("q");
        req.setAttribute("movies", movieDAO.search(keyword != null ? keyword : ""));
        req.setAttribute("genres", movieDAO.getAllGenres());
        req.setAttribute("searchQuery", keyword);
        req.getRequestDispatcher("movies.jsp").forward(req, resp);
    }

    private void filterByGenre(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int genreId = Integer.parseInt(req.getParameter("id"));
        req.setAttribute("movies", movieDAO.findByGenre(genreId));
        req.setAttribute("genres", movieDAO.getAllGenres());
        req.setAttribute("selectedGenre", genreId);
        req.getRequestDispatcher("movies.jsp").forward(req, resp);
    }

    private void showCreateForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("genres", movieDAO.getAllGenres());
        req.getRequestDispatcher("admin/manage-movies.jsp").forward(req, resp);
    }

    private void showEditForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        req.setAttribute("movie", movieDAO.findById(id));
        req.setAttribute("genres", movieDAO.getAllGenres());
        req.getRequestDispatcher("admin/manage-movies.jsp").forward(req, resp);
    }

    private void createMovie(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        Movie movie = extractMovie(req);
        int[] genreIds = getGenreIds(req);
        movieDAO.create(movie, genreIds);
        resp.sendRedirect("movies");
    }

    private void updateMovie(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        Movie movie = extractMovie(req);
        movie.setId(Integer.parseInt(req.getParameter("id")));
        int[] genreIds = getGenreIds(req);
        movieDAO.update(movie, genreIds);
        resp.sendRedirect("movies?action=view&id=" + movie.getId());
    }

    private void deleteMovie(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        movieDAO.delete(id);
        resp.sendRedirect("movies");
    }

    private Movie extractMovie(HttpServletRequest req) {
        Movie m = new Movie();
        m.setTitle(req.getParameter("title"));
        m.setDirector(req.getParameter("director"));
        m.setReleaseYear(parseInt(req.getParameter("releaseYear"), 2024));
        m.setDuration(parseInt(req.getParameter("duration"), 120));
        m.setSynopsis(req.getParameter("synopsis"));
        m.setPosterUrl(req.getParameter("posterUrl"));
        m.setRating(parseDouble(req.getParameter("rating"), 0.0));
        return m;
    }

    private int[] getGenreIds(HttpServletRequest req) {
        String[] ids = req.getParameterValues("genreIds");
        if (ids == null)
            return new int[0];
        int[] result = new int[ids.length];
        for (int i = 0; i < ids.length; i++) {
            result[i] = Integer.parseInt(ids[i]);
        }
        return result;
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
}
