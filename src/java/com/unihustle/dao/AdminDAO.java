package com.unihustle.dao;

import com.unihustle.model.Admin;
import com.unihustle.util.DBConnection;
import java.sql.*;

/** DAO = Data Access Object. This class is the ONLY place that talks to the ADMIN table. */
public class AdminDAO {

    // Find one admin by email (returns null if not found) - used for login
    public Admin getAdminByEmail(String email) throws SQLException {
        String sql = "SELECT adminID, password, adminName, email FROM Admin WHERE LOWER(email) = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email.toLowerCase());
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Admin admin = new Admin();
                admin.setAdminId(rs.getInt("adminID"));
                admin.setPassword(rs.getString("password"));
                admin.setAdminName(rs.getString("adminName"));
                admin.setEmail(rs.getString("email"));
                return admin;
            }
            return null;
        }
    }

    // How many admins exist? (used by AppInitListener)
    public int countAdmins() throws SQLException {
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM Admin")) {
            rs.next();
            return rs.getInt(1);
        }
    }

    public void addAdmin(Admin admin) throws SQLException {
        String sql = "INSERT INTO Admin (password, adminName, email) VALUES (?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, admin.getPassword());
            ps.setString(2, admin.getAdminName());
            ps.setString(3, admin.getEmail().toLowerCase());
            ps.executeUpdate();
        }
    }
}
