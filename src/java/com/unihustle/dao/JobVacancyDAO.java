package com.unihustle.dao;

import com.unihustle.model.JobVacancy;
import com.unihustle.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class JobVacancyDAO {

    public static final int PENDING = 1, APPROVED = 2, REJECTED = 3;   // JobApprove IDs

    private static final String BASE =
        "SELECT v.jobID, v.adminID, v.employerID, v.jobTypeID, v.jobApproveID, v.location, v.jobTitle, "
      + "v.jobDescription, v.salary, v.postDate, e.employerName, t.description AS typeDesc, a.description AS approveDesc, "
      + "(SELECT COUNT(*) FROM JobApplication ja WHERE ja.jobID = v.jobID) AS applicantCount "
      + "FROM JobVacancy v JOIN Employer e ON v.employerID = e.employerID "
      + "JOIN JobType t ON v.jobTypeID = t.jobTypeID "
      + "JOIN JobApprove a ON v.jobApproveID = a.jobApproveID ";

    private JobVacancy map(ResultSet rs) throws SQLException {
        JobVacancy v = new JobVacancy();
        v.setJobId(rs.getInt("jobID"));
        int adm = rs.getInt("adminID");
        v.setAdminId(rs.wasNull() ? null : adm);
        v.setEmployerId(rs.getInt("employerID"));
        v.setJobTypeId(rs.getInt("jobTypeID"));
        v.setJobApproveId(rs.getInt("jobApproveID"));
        v.setLocation(rs.getString("location"));
        v.setJobTitle(rs.getString("jobTitle"));
        v.setJobDescription(rs.getString("jobDescription"));
        v.setSalary(rs.getString("salary"));
        v.setPostDate(rs.getDate("postDate"));
        v.setEmployerName(rs.getString("employerName"));
        v.setJobTypeDesc(rs.getString("typeDesc"));
        v.setApproveDesc(rs.getString("approveDesc"));
        v.setApplicantCount(rs.getInt("applicantCount"));
        return v;
    }

    private List<JobVacancy> query(String sql, Object... params) throws SQLException {
        List<JobVacancy> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            for (int i = 0; i < params.length; i++) ps.setObject(i + 1, params[i]);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(map(rs));
            }
        }
        return list;
    }

    /** CREATE - returns generated jobID. New vacancies always start as Pending. */
    public int insert(JobVacancy v) throws SQLException {
        String sql = "INSERT INTO JobVacancy (employerID, jobTypeID, jobApproveID, location, jobTitle, jobDescription, salary, postDate) "
                   + "VALUES (?,?,?,?,?,?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, v.getEmployerId());
            ps.setInt(2, v.getJobTypeId());
            ps.setInt(3, PENDING);
            ps.setString(4, v.getLocation());
            ps.setString(5, v.getJobTitle());
            ps.setString(6, v.getJobDescription());
            ps.setString(7, v.getSalary());
            ps.setDate(8, new java.sql.Date(System.currentTimeMillis()));
            ps.executeUpdate();
            try (ResultSet keys = ps.getGeneratedKeys()) { return keys.next() ? keys.getInt(1) : -1; }
        }
    }

    public JobVacancy findById(int jobId) throws SQLException {
        List<JobVacancy> l = query(BASE + "WHERE v.jobID = ?", jobId);
        return l.isEmpty() ? null : l.get(0);
    }

    /** Employee browsing: only APPROVED vacancies, optional keyword + job type filter. */
    public List<JobVacancy> findApproved(String keyword, int jobTypeId) throws SQLException {
        StringBuilder sql = new StringBuilder(BASE).append("WHERE v.jobApproveID = ").append(APPROVED);
        List<Object> params = new ArrayList<>();
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (LOWER(v.jobTitle) LIKE ? OR LOWER(v.location) LIKE ? OR LOWER(v.jobDescription) LIKE ?)");
            String k = "%" + keyword.trim().toLowerCase() + "%";
            params.add(k); params.add(k); params.add(k);
        }
        if (jobTypeId > 0) { sql.append(" AND v.jobTypeID = ?"); params.add(jobTypeId); }
        sql.append(" ORDER BY v.jobID DESC");
        return query(sql.toString(), params.toArray());
    }

    public List<JobVacancy> findByEmployer(int employerId) throws SQLException {
        return query(BASE + "WHERE v.employerID = ? ORDER BY v.jobID DESC", employerId);
    }

    /** Admin view of everything. */
    public List<JobVacancy> findAll() throws SQLException {
        return query(BASE + "ORDER BY v.jobApproveID ASC, v.jobID DESC");
    }

    /** Admin approve / reject. */
    public boolean updateApproval(int jobId, int approveId, int adminId) throws SQLException {
        String sql = "UPDATE JobVacancy SET jobApproveID = ?, adminID = ? WHERE jobID = ?";
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, approveId); ps.setInt(2, adminId); ps.setInt(3, jobId);
            return ps.executeUpdate() == 1;
        }
    }

    /** Employer can only delete their own vacancy (applications are removed by ON DELETE CASCADE). */
    public boolean deleteByEmployer(int jobId, int employerId) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("DELETE FROM JobVacancy WHERE jobID = ? AND employerID = ?")) {
            ps.setInt(1, jobId); ps.setInt(2, employerId);
            return ps.executeUpdate() == 1;
        }
    }

    /** Admin can delete any vacancy. */
    public boolean delete(int jobId) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("DELETE FROM JobVacancy WHERE jobID = ?")) {
            ps.setInt(1, jobId);
            return ps.executeUpdate() == 1;
        }
    }
}
