package com.unihustle.dao;

import com.unihustle.model.JobType;
import com.unihustle.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/** Reads small lookup tables (JobType). JobApprove / Status IDs are constants in the other DAOs. */
public class LookupDAO {

    public List<JobType> findAllJobTypes() throws SQLException {
        List<JobType> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection(); Statement st = c.createStatement();
             ResultSet rs = st.executeQuery("SELECT jobTypeID, description FROM JobType ORDER BY description")) {
            while (rs.next()) {
                JobType t = new JobType();
                t.setJobTypeId(rs.getInt("jobTypeID"));
                t.setDescription(rs.getString("description"));
                list.add(t);
            }
        }
        return list;
    }
}
