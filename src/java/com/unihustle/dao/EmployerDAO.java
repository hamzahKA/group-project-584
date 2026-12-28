package com.unihustle.dao;

import com.unihustle.model.Employer;
import com.unihustle.util.DBConnection;
import java.sql.*;

public class EmployerDAO {

    private Employer map(ResultSet rs) throws SQLException {
        Employer e = new Employer();
        e.setEmployerId(rs.getInt("employerID"));
        e.setEmployerName(rs.getString("employerName"));
        e.setPassword(rs.getString("password"));
        e.setEmail(rs.getString("email"));
        return e;
    }

    public Employer findByEmail(String email) throws SQLException {
        String sql = "SELECT employerID, employerName, password, email FROM Employer WHERE LOWER(email) = ?";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email.toLowerCase());
            try (ResultSet rs = ps.executeQuery()) { return rs.next() ? map(rs) : null; }
        }
    }

    public boolean emailExists(String email) throws SQLException {
        return findByEmail(email) != null;
    }

    public boolean insert(Employer e) throws SQLException {
        String sql = "INSERT INTO Employer (employerName, password, email) VALUES (?,?,?)";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, e.getEmployerName());
            ps.setString(2, e.getPassword());
            ps.setString(3, e.getEmail().toLowerCase());
            return ps.executeUpdate() == 1;
        }
    }
}
