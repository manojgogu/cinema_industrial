package com.cinemafilm.dao;

import com.cinemafilm.model.Theater;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TheaterDAO {

    public List<Theater> findAll() {
        List<Theater> list = new ArrayList<>();
        String sql = "SELECT * FROM theaters ORDER BY name";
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

    public Theater findById(int id) {
        String sql = "SELECT * FROM theaters WHERE id = ?";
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

    public boolean create(Theater theater) {
        String sql = "INSERT INTO theaters (name, location, capacity) VALUES (?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, theater.getName());
            ps.setString(2, theater.getLocation());
            ps.setInt(3, theater.getCapacity());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean update(Theater theater) {
        String sql = "UPDATE theaters SET name=?, location=?, capacity=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, theater.getName());
            ps.setString(2, theater.getLocation());
            ps.setInt(3, theater.getCapacity());
            ps.setInt(4, theater.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM theaters WHERE id = ?";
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
        String sql = "SELECT COUNT(*) FROM theaters";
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

    private Theater mapRow(ResultSet rs) throws SQLException {
        Theater t = new Theater();
        t.setId(rs.getInt("id"));
        t.setName(rs.getString("name"));
        t.setLocation(rs.getString("location"));
        t.setCapacity(rs.getInt("capacity"));
        return t;
    }
}
