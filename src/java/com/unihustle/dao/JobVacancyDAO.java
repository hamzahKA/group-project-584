package com.unihustle.dao;

import com.unihustle.model.JobVacancy;
import com.unihustle.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/** DAO for the JOBVACANCY table. */
public class JobVacancyDAO {

    // JobApprove IDs (see the INSERT statements in schema.sql)
    public static final int PENDING = 1;
    public static final int APPROVED = 2;
    public static final int REJECTED = 3;

    // Every "get" method below starts with this same SELECT, so we write it once.
    // It JOINs the other tables so we also get employer name, job type and approval text.
    private static final String SELECT_JOB =
            "SELECT v.jobID, v.adminID, v.employerID, v.jobTypeID, v.jobApproveID, "
          + "v.location, v.jobTitle, v.jobDescription, v.salary, v.postDate, "
          + "e.employerName, t.description AS typeDesc, a.description AS approveDesc, "
          + "(SELECT COUNT(*) FROM JobApplication ja WHERE ja.jobID = v.jobID) AS applicantCount "
          + "FROM JobVacancy v "
          + "JOIN Employer e ON v.employerID = e.employerID "
          + "JOIN JobType t ON v.jobTypeID = t.jobTypeID "
          + "JOIN JobApprove a ON v.jobApproveID = a.jobApproveID ";

    // Copy ONE row of the ResultSet into a JobVacancy bean
    private JobVacancy extractJob(ResultSet rs) throws SQLException {
        JobVacancy job = new JobVacancy();
        job.setJobId(rs.getInt("jobID"));
        job.setEmployerId(rs.getInt("employerID"));
        job.setJobTypeId(rs.getInt("jobTypeID"));
        job.setJobApproveId(rs.getInt("jobApproveID"));
        job.setLocation(rs.getString("location"));
        job.setJobTitle(rs.getString("jobTitle"));
        job.setJobDescription(rs.getString("jobDescription"));
        job.setSalary(rs.getString("salary"));
        job.setPostDate(rs.getDate("postDate"));
        job.setEmployerName(rs.getString("employerName"));
        job.setJobTypeDesc(rs.getString("typeDesc"));
        job.setApproveDesc(rs.getString("approveDesc"));
        job.setApplicantCount(rs.getInt("applicantCount"));
        return job;
    }

    // Run a prepared SELECT and turn every row into a JobVacancy
    private List<JobVacancy> readJobs(PreparedStatement ps) throws SQLException {
        List<JobVacancy> list = new ArrayList<>();
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            list.add(extractJob(rs));
        }
        return list;
    }

    // CREATE: a new vacancy always starts as PENDING (waiting for admin)
    public void addJob(JobVacancy job) throws SQLException {
        String sql = "INSERT INTO JobVacancy (employerID, jobTypeID, jobApproveID, location, "
                   + "jobTitle, jobDescription, salary, postDate) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, job.getEmployerId());
            ps.setInt(2, job.getJobTypeId());
            ps.setInt(3, PENDING);
            ps.setString(4, job.getLocation());
            ps.setString(5, job.getJobTitle());
            ps.setString(6, job.getJobDescription());
            ps.setString(7, job.getSalary());
            ps.setDate(8, new java.sql.Date(System.currentTimeMillis()));
            ps.executeUpdate();
        }
    }

    // READ one vacancy (returns null if not found)
    public JobVacancy getJobById(int jobId) throws SQLException {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_JOB + "WHERE v.jobID = ?")) {
            ps.setInt(1, jobId);
            List<JobVacancy> list = readJobs(ps);
            return list.isEmpty() ? null : list.get(0);
        }
    }

    // READ for students: only APPROVED jobs that match the search boxes.
    // keyword -> job title or employer name, location -> location, jobTypeId 0 = all types
    public List<JobVacancy> searchApprovedJobs(String keyword, String location, int jobTypeId) throws SQLException {
        String sql = SELECT_JOB
                + "WHERE v.jobApproveID = 2 "
                + "AND (LOWER(v.jobTitle) LIKE ? OR LOWER(e.employerName) LIKE ?) "
                + "AND LOWER(v.location) LIKE ? "
                + "AND (CAST(? AS INTEGER) = 0 OR v.jobTypeID = ?) "
                + "ORDER BY v.jobID DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword.toLowerCase() + "%");
            ps.setString(2, "%" + keyword.toLowerCase() + "%");
            ps.setString(3, "%" + location.toLowerCase() + "%");
            ps.setInt(4, jobTypeId);
            ps.setInt(5, jobTypeId);
            return readJobs(ps);
        }
    }

    // READ for an employer: all of his own vacancies
    public List<JobVacancy> getJobsByEmployer(int employerId) throws SQLException {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_JOB + "WHERE v.employerID = ? ORDER BY v.jobID DESC")) {
            ps.setInt(1, employerId);
            return readJobs(ps);
        }
    }

    // READ for admin: every vacancy
    public List<JobVacancy> getAllJobs() throws SQLException {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_JOB + "ORDER BY v.jobApproveID, v.jobID DESC")) {
            return readJobs(ps);
        }
    }

    // UPDATE: admin approves or rejects (approveId = APPROVED or REJECTED)
    public void updateApproval(int jobId, int approveId, int adminId) throws SQLException {
        String sql = "UPDATE JobVacancy SET jobApproveID = ?, adminID = ? WHERE jobID = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, approveId);
            ps.setInt(2, adminId);
            ps.setInt(3, jobId);
            ps.executeUpdate();
        }
    }
    
        // UPDATE: an employer edits his OWN vacancy.
    // After an edit the vacancy goes back to PENDING so the admin can check the new details again.
    public void updateJob(JobVacancy job) throws SQLException {
        String sql = "UPDATE JobVacancy SET jobTypeID = ?, location = ?, jobTitle = ?, "
                   + "jobDescription = ?, salary = ?, jobApproveID = ?, adminID = NULL "
                   + "WHERE jobID = ? AND employerID = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, job.getJobTypeId());
            ps.setString(2, job.getLocation());
            ps.setString(3, job.getJobTitle());
            ps.setString(4, job.getJobDescription());
            ps.setString(5, job.getSalary());
            ps.setInt(6, PENDING);
            ps.setInt(7, job.getJobId());
            ps.setInt(8, job.getEmployerId());     // makes sure the job belongs to this employer
            ps.executeUpdate();
        }
    }

    // DELETE: an employer can only delete his OWN vacancy (applications are deleted by CASCADE)
    public void deleteJob(int jobId, int employerId) throws SQLException {
        String sql = "DELETE FROM JobVacancy WHERE jobID = ? AND employerID = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, jobId);
            ps.setInt(2, employerId);
            ps.executeUpdate();
        }
    }
}
