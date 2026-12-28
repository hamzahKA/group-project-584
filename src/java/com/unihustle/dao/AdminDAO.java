package com.unihustle.dao;

import com.unihustle.model.Admin;
import com.unihustle.util.DBConnection;
import java.sql.*;

public class AdminDAO {

    public Admin findByEmail(String email) throws SQLException {
        String sql = "SELECT adminID, password, adminName, email FROM Admin WHERE LOWER(email) = ?";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email.toLowerCase());
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                Admin a = new Admin();
                a.setAdminId(rs.getInt("adminID"));
                a.setPassword(rs.getString("password"));
                a.setAdminName(rs.getString("adminName"));
                a.setEmail(rs.getString("email"));
                return a;
            }
        }
    }

    public int count() throws SQLException {
        try (Connection c = DBConnection.getConnection(); Statement st = c.createStatement();
             ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM Admin")) {
            rs.next();
            return rs.getInt(1);
        }
    }

    public boolean insert(Admin a) throws SQLException {
        String sql = "INSERT INTO Admin (password, adminName, email) VALUES (?,?,?)";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, a.getPassword());
            ps.setString(2, a.getAdminName());
            ps.setString(3, a.getEmail().toLowerCase());
            return ps.executeUpdate() == 1;
        }
    }
}
