package com.unihustle.dao;

import com.unihustle.model.Employer;
import com.unihustle.util.DBConnection;
import java.sql.*;

/** DAO for the EMPLOYER table. */
public class EmployerDAO {

    public Employer getEmployerByEmail(String email) throws SQLException {
        String sql = "SELECT employerID, employerName, password, email FROM Employer WHERE LOWER(email) = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email.toLowerCase());
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Employer emp = new Employer();
                emp.setEmployerId(rs.getInt("employerID"));
                emp.setEmployerName(rs.getString("employerName"));
                emp.setPassword(rs.getString("password"));
                emp.setEmail(rs.getString("email"));
                return emp;
            }
            return null;
        }
    }

    public void addEmployer(Employer emp) throws SQLException {
        String sql = "INSERT INTO Employer (employerName, password, email) VALUES (?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, emp.getEmployerName());
            ps.setString(2, emp.getPassword());
            ps.setString(3, emp.getEmail().toLowerCase());
            ps.executeUpdate();
        }
    }
}
