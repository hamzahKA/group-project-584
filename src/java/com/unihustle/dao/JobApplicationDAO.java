package com.unihustle.dao;

import com.unihustle.model.JobApplication;
import com.unihustle.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/** DAO for the JOBAPPLICATION table (a student applying for a job). */
public class JobApplicationDAO {

    // Status IDs (see the INSERT statements in schema.sql)
    public static final int PENDING = 1;
    public static final int ACCEPTED = 2;
    public static final int REJECTED = 3;

    // Same idea as JobVacancyDAO: one shared SELECT with JOINs
    private static final String SELECT_APPLICATION =
            "SELECT a.applicationID, a.employeeID, a.jobID, a.statusID, "
          + "emp.employeeName, emp.email AS employeeEmail, "
          + "v.jobTitle, v.location, v.salary, er.employerName, s.description AS statusDesc "
          + "FROM JobApplication a "
          + "JOIN Employee emp ON a.employeeID = emp.employeeID "
          + "JOIN JobVacancy v ON a.jobID = v.jobID "
          + "JOIN Employer er ON v.employerID = er.employerID "
          + "JOIN Status s ON a.statusID = s.statusID ";

    private List<JobApplication> readApplications(PreparedStatement ps) throws SQLException {
        List<JobApplication> list = new ArrayList<>();
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            JobApplication app = new JobApplication();
            app.setApplicationId(rs.getInt("applicationID"));
            app.setEmployeeId(rs.getInt("employeeID"));
            app.setJobId(rs.getInt("jobID"));
            app.setStatusId(rs.getInt("statusID"));
            app.setEmployeeName(rs.getString("employeeName"));
            app.setEmployeeEmail(rs.getString("employeeEmail"));
            app.setJobTitle(rs.getString("jobTitle"));
            app.setLocation(rs.getString("location"));
            app.setSalary(rs.getString("salary"));
            app.setEmployerName(rs.getString("employerName"));
            app.setStatusDesc(rs.getString("statusDesc"));
            list.add(app);
        }
        return list;
    }

    // CREATE: student applies (status starts as PENDING)
    public void applyForJob(int employeeId, int jobId) throws SQLException {
        String sql = "INSERT INTO JobApplication (employeeID, jobID, statusID) VALUES (?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, employeeId);
            ps.setInt(2, jobId);
            ps.setInt(3, PENDING);
            ps.executeUpdate();
        }
    }

    // Has this student already applied for this job?
    public boolean hasApplied(int employeeId, int jobId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM JobApplication WHERE employeeID = ? AND jobID = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, employeeId);
            ps.setInt(2, jobId);
            ResultSet rs = ps.executeQuery();
            rs.next();
            return rs.getInt(1) > 0;
        }
    }

    // IDs of the jobs this student has already applied for (so the page can show "Applied")
    public List<Integer> getAppliedJobIds(int employeeId) throws SQLException {
        List<Integer> ids = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT jobID FROM JobApplication WHERE employeeID = ?")) {
            ps.setInt(1, employeeId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ids.add(rs.getInt("jobID"));
            }
        }
        return ids;
    }

    // READ: all applications of one student
    public List<JobApplication> getApplicationsByEmployee(int employeeId) throws SQLException {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_APPLICATION + "WHERE a.employeeID = ? ORDER BY a.applicationID DESC")) {
            ps.setInt(1, employeeId);
            return readApplications(ps);
        }
    }

    // READ: all applications for one vacancy (employer view)
    public List<JobApplication> getApplicationsByJob(int jobId) throws SQLException {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_APPLICATION + "WHERE a.jobID = ? ORDER BY a.applicationID")) {
            ps.setInt(1, jobId);
            return readApplications(ps);
        }
    }

    // UPDATE: employer accepts or rejects. The sub-query makes sure the job belongs to this employer.
    public void updateStatus(int applicationId, int statusId, int employerId) throws SQLException {
        String sql = "UPDATE JobApplication SET statusID = ? WHERE applicationID = ? "
                   + "AND jobID IN (SELECT jobID FROM JobVacancy WHERE employerID = ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, statusId);
            ps.setInt(2, applicationId);
            ps.setInt(3, employerId);
            ps.executeUpdate();
        }
    }
}
