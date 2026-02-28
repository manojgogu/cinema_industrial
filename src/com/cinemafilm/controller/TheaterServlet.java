package com.cinemafilm.controller;

import com.cinemafilm.dao.ShowtimeDAO;
import com.cinemafilm.dao.TheaterDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/theaters")
public class TheaterServlet extends HttpServlet {

    private TheaterDAO theaterDAO = new TheaterDAO();
    private ShowtimeDAO showtimeDAO = new ShowtimeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("showtimes".equals(action)) {
            int theaterId = Integer.parseInt(req.getParameter("id"));
            req.setAttribute("theater", theaterDAO.findById(theaterId));
            req.setAttribute("showtimes", showtimeDAO.findByTheater(theaterId));
            req.getRequestDispatcher("showtimes.jsp").forward(req, resp);
        } else {
            req.setAttribute("theaters", theaterDAO.findAll());
            req.getRequestDispatcher("theaters.jsp").forward(req, resp);
        }
    }
}
