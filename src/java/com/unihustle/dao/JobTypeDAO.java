package com.unihustle.dao;

import com.unihustle.model.JobType;
import com.unihustle.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/** DAO for the JOBTYPE table (Part-Time, Internship ...). Used to fill drop-down lists. */
public class JobTypeDAO {

    public List<JobType> getAllJobTypes() throws SQLException {
        List<JobType> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery("SELECT jobTypeID, description FROM JobType ORDER BY description")) {
            while (rs.next()) {
                JobType type = new JobType();
                type.setJobTypeId(rs.getInt("jobTypeID"));
                type.setDescription(rs.getString("description"));
                list.add(type);
            }
        }
        return list;
    }
}
