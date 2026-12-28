package com.unihustle.dao;

import com.unihustle.model.JobApplication;
import com.unihustle.util.DBConnection;
import java.sql.*;
import java.util.*;

public class JobApplicationDAO {

    public static final int PENDING = 1, ACCEPTED = 2, REJECTED = 3;   // Status IDs

    private static final String BASE =
        "SELECT a.applicationID, a.employeeID, a.jobID, a.statusID, emp.employeeName, emp.email AS employeeEmail, "
      + "v.jobTitle, v.location, v.salary, er.employerName, s.description AS statusDesc "
      + "FROM JobApplication a JOIN Employee emp ON a.employeeID = emp.employeeID "
      + "JOIN JobVacancy v ON a.jobID = v.jobID "
      + "JOIN Employer er ON v.employerID = er.employerID "
      + "JOIN Status s ON a.statusID = s.statusID ";

    private JobApplication map(ResultSet rs) throws SQLException {
        JobApplication a = new JobApplication();
        a.setApplicationId(rs.getInt("applicationID"));
        a.setEmployeeId(rs.getInt("employeeID"));
        a.setJobId(rs.getInt("jobID"));
        a.setStatusId(rs.getInt("statusID"));
        a.setEmployeeName(rs.getString("employeeName"));
        a.setEmployeeEmail(rs.getString("employeeEmail"));
        a.setJobTitle(rs.getString("jobTitle"));
        a.setLocation(rs.getString("location"));
        a.setSalary(rs.getString("salary"));
        a.setEmployerName(rs.getString("employerName"));
        a.setStatusDesc(rs.getString("statusDesc"));
        return a;
    }

    private List<JobApplication> query(String sql, int param) throws SQLException {
        List<JobApplication> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, param);
            try (ResultSet rs = ps.executeQuery()) { while (rs.next()) list.add(map(rs)); }
        }
        return list;
    }

    public boolean hasApplied(int employeeId, int jobId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM JobApplication WHERE employeeID = ? AND jobID = ?";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, employeeId); ps.setInt(2, jobId);
            try (ResultSet rs = ps.executeQuery()) { rs.next(); return rs.getInt(1) > 0; }
        }
    }

    public boolean apply(int employeeId, int jobId) throws SQLException {
        String sql = "INSERT INTO JobApplication (employeeID, jobID, statusID) VALUES (?,?,?)";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, employeeId); ps.setInt(2, jobId); ps.setInt(3, PENDING);
            return ps.executeUpdate() == 1;
        }
    }

    public Set<Integer> findAppliedJobIds(int employeeId) throws SQLException {
        Set<Integer> ids = new HashSet<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT jobID FROM JobApplication WHERE employeeID = ?")) {
            ps.setInt(1, employeeId);
            try (ResultSet rs = ps.executeQuery()) { while (rs.next()) ids.add(rs.getInt(1)); }
        }
        return ids;
    }

    public List<JobApplication> findByEmployee(int employeeId) throws SQLException {
        return query(BASE + "WHERE a.employeeID = ? ORDER BY a.applicationID DESC", employeeId);
    }

    public List<JobApplication> findByJob(int jobId) throws SQLException {
        return query(BASE + "WHERE a.jobID = ? ORDER BY a.applicationID ASC", jobId);
    }

    /** Employer accepts / rejects - only works if the vacancy belongs to this employer. */
    public boolean updateStatus(int applicationId, int statusId, int employerId) throws SQLException {
        String sql = "UPDATE JobApplication SET statusID = ? WHERE applicationID = ? "
                   + "AND jobID IN (SELECT jobID FROM JobVacancy WHERE employerID = ?)";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, statusId); ps.setInt(2, applicationId); ps.setInt(3, employerId);
            return ps.executeUpdate() == 1;
        }
    }
}
