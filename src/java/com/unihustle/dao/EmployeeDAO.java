package com.unihustle.dao;

import com.unihustle.model.Employee;
import com.unihustle.util.DBConnection;
import java.sql.*;

public class EmployeeDAO {

    private Employee map(ResultSet rs) throws SQLException {
        Employee e = new Employee();
        e.setEmployeeId(rs.getInt("employeeID"));
        e.setEmployeeName(rs.getString("employeeName"));
        e.setPassword(rs.getString("password"));
        e.setEmail(rs.getString("email"));
        return e;
    }

    public Employee findByEmail(String email) throws SQLException {
        String sql = "SELECT employeeID, employeeName, password, email FROM Employee WHERE LOWER(email) = ?";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email.toLowerCase());
            try (ResultSet rs = ps.executeQuery()) { return rs.next() ? map(rs) : null; }
        }
    }

    public boolean emailExists(String email) throws SQLException {
        return findByEmail(email) != null;
    }

    public boolean insert(Employee e) throws SQLException {
        String sql = "INSERT INTO Employee (employeeName, password, email) VALUES (?,?,?)";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, e.getEmployeeName());
            ps.setString(2, e.getPassword());
            ps.setString(3, e.getEmail().toLowerCase());
            return ps.executeUpdate() == 1;
        }
    }
}
