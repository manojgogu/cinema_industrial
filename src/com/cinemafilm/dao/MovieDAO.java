package com.cinemafilm.dao;

import com.cinemafilm.model.Genre;
import com.cinemafilm.model.Movie;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MovieDAO {

    public List<Movie> findAll() {
        List<Movie> list = new ArrayList<>();
        String sql = "SELECT * FROM movies ORDER BY created_at DESC";
        try (Connection conn = DBUtil.getConnection();
                Statement st = conn.createStatement();
                ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Movie m = mapRow(rs);
                m.setGenres(getGenresForMovie(conn, m.getId()));
                list.add(m);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Movie findById(int id) {
        String sql = "SELECT * FROM movies WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Movie m = mapRow(rs);
                m.setGenres(getGenresForMovie(conn, m.getId()));
                return m;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Movie> search(String keyword) {
        List<Movie> list = new ArrayList<>();
        String sql = "SELECT * FROM movies WHERE title LIKE ? OR director LIKE ? ORDER BY rating DESC";
        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            String q = "%" + keyword + "%";
            ps.setString(1, q);
            ps.setString(2, q);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Movie m = mapRow(rs);
                m.setGenres(getGenresForMovie(conn, m.getId()));
                list.add(m);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Movie> findByGenre(int genreId) {
        List<Movie> list = new ArrayList<>();
        String sql = "SELECT m.* FROM movies m JOIN movie_genres mg ON m.id = mg.movie_id WHERE mg.genre_id = ? ORDER BY m.rating DESC";
        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, genreId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Movie m = mapRow(rs);
                m.setGenres(getGenresForMovie(conn, m.getId()));
                list.add(m);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Movie> getTopRated(int limit) {
        List<Movie> list = new ArrayList<>();
        String sql = "SELECT * FROM movies ORDER BY rating DESC LIMIT ?";
        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Movie m = mapRow(rs);
                m.setGenres(getGenresForMovie(conn, m.getId()));
                list.add(m);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean create(Movie movie, int[] genreIds) {
        String sql = "INSERT INTO movies (title, director, release_year, duration, synopsis, poster_url, rating) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, movie.getTitle());
            ps.setString(2, movie.getDirector());
            ps.setInt(3, movie.getReleaseYear());
            ps.setInt(4, movie.getDuration());
            ps.setString(5, movie.getSynopsis());
            ps.setString(6, movie.getPosterUrl());
            ps.setDouble(7, movie.getRating());
            int rows = ps.executeUpdate();
            if (rows > 0 && genreIds != null) {
                ResultSet keys = ps.getGeneratedKeys();
                if (keys.next()) {
                    int movieId = keys.getInt(1);
                    linkGenres(conn, movieId, genreIds);
                }
            }
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean update(Movie movie, int[] genreIds) {
        String sql = "UPDATE movies SET title=?, director=?, release_year=?, duration=?, synopsis=?, poster_url=?, rating=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, movie.getTitle());
            ps.setString(2, movie.getDirector());
            ps.setInt(3, movie.getReleaseYear());
            ps.setInt(4, movie.getDuration());
            ps.setString(5, movie.getSynopsis());
            ps.setString(6, movie.getPosterUrl());
            ps.setDouble(7, movie.getRating());
            ps.setInt(8, movie.getId());
            int rows = ps.executeUpdate();
            if (rows > 0 && genreIds != null) {
                unlinkGenres(conn, movie.getId());
                linkGenres(conn, movie.getId(), genreIds);
            }
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM movies WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public int getCount() {
        String sql = "SELECT COUNT(*) FROM movies";
        try (Connection conn = DBUtil.getConnection();
                Statement st = conn.createStatement();
                ResultSet rs = st.executeQuery(sql)) {
            if (rs.next())
                return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public List<Genre> getAllGenres() {
        List<Genre> list = new ArrayList<>();
        String sql = "SELECT * FROM genres ORDER BY name";
        try (Connection conn = DBUtil.getConnection();
                Statement st = conn.createStatement();
                ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                list.add(new Genre(rs.getInt("id"), rs.getString("name")));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // --- Private helpers ---

    private List<Genre> getGenresForMovie(Connection conn, int movieId) throws SQLException {
        List<Genre> genres = new ArrayList<>();
        String sql = "SELECT g.* FROM genres g JOIN movie_genres mg ON g.id = mg.genre_id WHERE mg.movie_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                genres.add(new Genre(rs.getInt("id"), rs.getString("name")));
            }
        }
        return genres;
    }

    private void linkGenres(Connection conn, int movieId, int[] genreIds) throws SQLException {
        String sql = "INSERT INTO movie_genres (movie_id, genre_id) VALUES (?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            for (int gid : genreIds) {
                ps.setInt(1, movieId);
                ps.setInt(2, gid);
                ps.addBatch();
            }
            ps.executeBatch();
        }
    }

    private void unlinkGenres(Connection conn, int movieId) throws SQLException {
        String sql = "DELETE FROM movie_genres WHERE movie_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            ps.executeUpdate();
        }
    }

    private Movie mapRow(ResultSet rs) throws SQLException {
        Movie m = new Movie();
        m.setId(rs.getInt("id"));
        m.setTitle(rs.getString("title"));
        m.setDirector(rs.getString("director"));
        m.setReleaseYear(rs.getInt("release_year"));
        m.setDuration(rs.getInt("duration"));
        m.setSynopsis(rs.getString("synopsis"));
        m.setPosterUrl(rs.getString("poster_url"));
        m.setRating(rs.getDouble("rating"));
        m.setCreatedAt(rs.getTimestamp("created_at"));
        return m;
    }
}
