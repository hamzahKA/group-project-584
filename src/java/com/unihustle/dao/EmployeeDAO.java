package com.unihustle.dao;

import com.unihustle.model.Employee;
import com.unihustle.util.DBConnection;
import java.sql.*;

/** DAO for the EMPLOYEE table (students). */
public class EmployeeDAO {

    public Employee getEmployeeByEmail(String email) throws SQLException {
        String sql = "SELECT employeeID, employeeName, password, email FROM Employee WHERE LOWER(email) = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email.toLowerCase());
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Employee emp = new Employee();
                emp.setEmployeeId(rs.getInt("employeeID"));
                emp.setEmployeeName(rs.getString("employeeName"));
                emp.setPassword(rs.getString("password"));
                emp.setEmail(rs.getString("email"));
                return emp;
            }
            return null;
        }
    }

    public void addEmployee(Employee emp) throws SQLException {
        String sql = "INSERT INTO Employee (employeeName, password, email) VALUES (?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, emp.getEmployeeName());
            ps.setString(2, emp.getPassword());
            ps.setString(3, emp.getEmail().toLowerCase());
            ps.executeUpdate();
        }
    }
}
