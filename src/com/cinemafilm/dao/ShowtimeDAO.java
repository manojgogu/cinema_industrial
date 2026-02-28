package com.cinemafilm.dao;

import com.cinemafilm.model.Showtime;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ShowtimeDAO {

    public List<Showtime> findAll() {
        List<Showtime> list = new ArrayList<>();
        String sql = "SELECT s.*, m.title AS movie_title, t.name AS theater_name FROM showtimes s JOIN movies m ON s.movie_id = m.id JOIN theaters t ON s.theater_id = t.id ORDER BY s.show_date, s.show_time";
        try (Connection conn = DBUtil.getConnection();
                Statement st = conn.createStatement();
                ResultSet rs = st.executeQuery(sql)) {
            while (rs.next())
                list.add(mapRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Showtime findById(int id) {
        String sql = "SELECT s.*, m.title AS movie_title, t.name AS theater_name FROM showtimes s JOIN movies m ON s.movie_id = m.id JOIN theaters t ON s.theater_id = t.id WHERE s.id = ?";
        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next())
                return mapRow(rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Showtime> findByMovie(int movieId) {
        List<Showtime> list = new ArrayList<>();
        String sql = "SELECT s.*, m.title AS movie_title, t.name AS theater_name FROM showtimes s JOIN movies m ON s.movie_id = m.id JOIN theaters t ON s.theater_id = t.id WHERE s.movie_id = ? AND s.show_date >= CURDATE() ORDER BY s.show_date, s.show_time";
        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            ResultSet rs = ps.executeQuery();
            while (rs.next())
                list.add(mapRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Showtime> findByTheater(int theaterId) {
        List<Showtime> list = new ArrayList<>();
        String sql = "SELECT s.*, m.title AS movie_title, t.name AS theater_name FROM showtimes s JOIN movies m ON s.movie_id = m.id JOIN theaters t ON s.theater_id = t.id WHERE s.theater_id = ? AND s.show_date >= CURDATE() ORDER BY s.show_date, s.show_time";
        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, theaterId);
            ResultSet rs = ps.executeQuery();
            while (rs.next())
                list.add(mapRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Showtime> findUpcoming() {
        List<Showtime> list = new ArrayList<>();
        String sql = "SELECT s.*, m.title AS movie_title, t.name AS theater_name FROM showtimes s JOIN movies m ON s.movie_id = m.id JOIN theaters t ON s.theater_id = t.id WHERE s.show_date >= CURDATE() ORDER BY s.show_date, s.show_time LIMIT 20";
        try (Connection conn = DBUtil.getConnection();
                Statement st = conn.createStatement();
                ResultSet rs = st.executeQuery(sql)) {
            while (rs.next())
                list.add(mapRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean create(Showtime showtime) {
        String sql = "INSERT INTO showtimes (movie_id, theater_id, show_date, show_time, price) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtime.getMovieId());
            ps.setInt(2, showtime.getTheaterId());
            ps.setDate(3, showtime.getShowDate());
            ps.setTime(4, showtime.getShowTime());
            ps.setDouble(5, showtime.getPrice());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean update(Showtime showtime) {
        String sql = "UPDATE showtimes SET movie_id=?, theater_id=?, show_date=?, show_time=?, price=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showtime.getMovieId());
            ps.setInt(2, showtime.getTheaterId());
            ps.setDate(3, showtime.getShowDate());
            ps.setTime(4, showtime.getShowTime());
            ps.setDouble(5, showtime.getPrice());
            ps.setInt(6, showtime.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM showtimes WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private Showtime mapRow(ResultSet rs) throws SQLException {
        Showtime s = new Showtime();
        s.setId(rs.getInt("id"));
        s.setMovieId(rs.getInt("movie_id"));
        s.setTheaterId(rs.getInt("theater_id"));
        s.setShowDate(rs.getDate("show_date"));
        s.setShowTime(rs.getTime("show_time"));
        s.setPrice(rs.getDouble("price"));
        s.setMovieTitle(rs.getString("movie_title"));
        s.setTheaterName(rs.getString("theater_name"));
        return s;
    }
}
