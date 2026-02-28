package com.cinemafilm.controller;

import com.cinemafilm.dao.ReviewDAO;
import com.cinemafilm.model.Review;
import com.cinemafilm.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/reviews")
public class ReviewServlet extends HttpServlet {

    private ReviewDAO reviewDAO = new ReviewDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("delete".equals(action)) {
            deleteReview(req, resp);
        } else {
            req.setAttribute("reviews", reviewDAO.findAll());
            req.getRequestDispatcher("reviews.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("create".equals(action)) {
            createReview(req, resp);
        } else if ("update".equals(action)) {
            updateReview(req, resp);
        }
    }

    private void createReview(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        int movieId = Integer.parseInt(req.getParameter("movieId"));
        int rating = Integer.parseInt(req.getParameter("rating"));
        String comment = req.getParameter("comment");

        Review review = new Review(userId, movieId, rating, comment);
        reviewDAO.create(review);
        resp.sendRedirect("movies?action=view&id=" + movieId);
    }

    private void updateReview(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        int reviewId = Integer.parseInt(req.getParameter("reviewId"));
        int rating = Integer.parseInt(req.getParameter("rating"));
        String comment = req.getParameter("comment");
        String movieId = req.getParameter("movieId");

        Review review = new Review();
        review.setId(reviewId);
        review.setUserId(userId);
        review.setRating(rating);
        review.setComment(comment);
        reviewDAO.update(review);
        resp.sendRedirect("movies?action=view&id=" + movieId);
    }

    private void deleteReview(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        String role = (String) session.getAttribute("userRole");
        int reviewId = Integer.parseInt(req.getParameter("id"));
        String movieId = req.getParameter("movieId");

        if ("admin".equals(role)) {
            reviewDAO.deleteByAdmin(reviewId);
        } else {
            reviewDAO.delete(reviewId, userId);
        }

        if (movieId != null) {
            resp.sendRedirect("movies?action=view&id=" + movieId);
        } else {
            resp.sendRedirect("reviews");
        }
    }
}
