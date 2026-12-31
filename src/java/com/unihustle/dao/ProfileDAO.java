/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.unihustle.dao;

/**
 *
 * @author Hamzah KA
 */
import com.unihustle.model.UserProfile;
import com.unihustle.util.DBConnection;
import java.io.InputStream;
import java.sql.*;

/** One DAO for the profile of all 3 roles. The table depends on the role. */
public class ProfileDAO {

    // Returns {table, id column, name column}. The role comes from the SESSION (not from the
    // user's form), so building the SQL text with these fixed words is safe.
    private String[] tableInfo(String role) {
        if (role.equals("admin")) {
            return new String[]{"Admin", "adminID", "adminName"};
        }
        if (role.equals("employer")) {
            return new String[]{"Employer", "employerID", "employerName"};
        }
        return new String[]{"Employee", "employeeID", "employeeName"};
    }

    // READ the profile (without the picture bytes)
    public UserProfile getProfile(String role, int userId) throws SQLException {
        String[] t = tableInfo(role);
        String sql = "SELECT " + t[2] + " AS userName, email, photoType FROM " + t[0] + " WHERE " + t[1] + " = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (!rs.next()) {
                return null;
            }
            UserProfile p = new UserProfile();
            p.setUserId(userId);
            p.setRole(role);
            p.setName(rs.getString("userName"));
            p.setEmail(rs.getString("email"));
            p.setHasPhoto(rs.getString("photoType") != null);
            return p;
        }
    }

    // Does ANOTHER user of the same role already use this email?
    public boolean emailTaken(String role, int userId, String email) throws SQLException {
        String[] t = tableInfo(role);
        String sql = "SELECT COUNT(*) FROM " + t[0] + " WHERE LOWER(email) = ? AND " + t[1] + " <> ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email.toLowerCase());
            ps.setInt(2, userId);
            ResultSet rs = ps.executeQuery();
            rs.next();
            return rs.getInt(1) > 0;
        }
    }

    // UPDATE name + email
    public void updateProfile(String role, int userId, String name, String email) throws SQLException {
        String[] t = tableInfo(role);
        String sql = "UPDATE " + t[0] + " SET " + t[2] + " = ?, email = ? WHERE " + t[1] + " = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, name);
            ps.setString(2, email.toLowerCase());
            ps.setInt(3, userId);
            ps.executeUpdate();
        }
    }

    // The saved (hashed) password - used to check the "current password" box
    public String getPasswordHash(String role, int userId) throws SQLException {
        String[] t = tableInfo(role);
        String sql = "SELECT password FROM " + t[0] + " WHERE " + t[1] + " = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            rs.next();
            return rs.getString("password");
        }
    }

    // UPDATE password (give it an already hashed password)
    public void updatePassword(String role, int userId, String hashedPassword) throws SQLException {
        String[] t = tableInfo(role);
        String sql = "UPDATE " + t[0] + " SET password = ? WHERE " + t[1] + " = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, hashedPassword);
            ps.setInt(2, userId);
            ps.executeUpdate();
        }
    }

    // Save the uploaded picture into the BLOB column
    public void savePhoto(String role, int userId, InputStream data, long size, String type) throws SQLException {
        String[] t = tableInfo(role);
        String sql = "UPDATE " + t[0] + " SET photo = ?, photoType = ? WHERE " + t[1] + " = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setBinaryStream(1, data, (int) size);
            ps.setString(2, type);
            ps.setInt(3, userId);
            ps.executeUpdate();
        }
    }

    // The picture bytes (null if the user has no picture)
    public byte[] getPhoto(String role, int userId) throws SQLException {
        String[] t = tableInfo(role);
        String sql = "SELECT photo FROM " + t[0] + " WHERE " + t[1] + " = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getBytes("photo");
            }
            return null;
        }
    }

    // The picture type, e.g. "image/png"
    public String getPhotoType(String role, int userId) throws SQLException {
        String[] t = tableInfo(role);
        String sql = "SELECT photoType FROM " + t[0] + " WHERE " + t[1] + " = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getString("photoType");
            }
            return null;
        }
    }
}