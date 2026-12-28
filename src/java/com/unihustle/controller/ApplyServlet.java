package com.unihustle.controller;

import com.unihustle.dao.*;
import com.unihustle.model.JobVacancy;
import com.unihustle.util.WebUtil;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "ApplyServlet", urlPatterns = {"/employee/apply"})
public class ApplyServlet extends HttpServlet {

    private final JobVacancyDAO jobDAO = new JobVacancyDAO();
    private final JobApplicationDAO appDAO = new JobApplicationDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int jobId = WebUtil.toInt(req.getParameter("jobId"), -1);
        int empId = WebUtil.userId(req);
        try {
            JobVacancy job = jobDAO.findById(jobId);
            if (job == null || job.getJobApproveId() != JobVacancyDAO.APPROVED) {
                WebUtil.flash(req, "error", "That vacancy is not available.");
            } else if (appDAO.hasApplied(empId, jobId)) {
                WebUtil.flash(req, "info", "You have already applied for \"" + job.getJobTitle() + "\".");
            } else {
                appDAO.apply(empId, jobId);
                WebUtil.flash(req, "success", "Application submitted for: " + job.getJobTitle());
            }
        } catch (SQLException e) {
            throw new ServletException("Database error while applying", e);
        }
        WebUtil.redirect(req, resp, "/employee/jobs");
    }
}
