package com.unihustle.controller;

import com.unihustle.dao.*;
import com.unihustle.model.JobVacancy;
import com.unihustle.util.WebUtil;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** GET: list applicants of one of the employer's vacancies.  POST: accept / reject an applicant. */
@WebServlet(name = "ApplicantsServlet", urlPatterns = {"/employer/applicants"})
public class ApplicantsServlet extends HttpServlet {

    private final JobVacancyDAO jobDAO = new JobVacancyDAO();
    private final JobApplicationDAO appDAO = new JobApplicationDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int jobId = WebUtil.toInt(req.getParameter("jobId"), -1);
        try {
            JobVacancy job = jobDAO.findById(jobId);
            if (job == null || job.getEmployerId() != WebUtil.userId(req)) {
                WebUtil.flash(req, "error", "Vacancy not found.");
                WebUtil.redirect(req, resp, "/dashboard");
                return;
            }
            req.setAttribute("job", job);
            req.setAttribute("applicants", appDAO.findByJob(jobId));
            WebUtil.view(req, resp, "applicants");
        } catch (SQLException e) {
            throw new ServletException("Database error loading applicants", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int jobId = WebUtil.toInt(req.getParameter("jobId"), -1);
        int appId = WebUtil.toInt(req.getParameter("applicationId"), -1);
        String action = WebUtil.trim(req.getParameter("action"));
        int status = "accept".equals(action) ? JobApplicationDAO.ACCEPTED
                   : "reject".equals(action) ? JobApplicationDAO.REJECTED : -1;
        try {
            if (status > 0 && appDAO.updateStatus(appId, status, WebUtil.userId(req)))
                WebUtil.flash(req, "success", "Application " + ("accept".equals(action) ? "accepted." : "rejected."));
            else
                WebUtil.flash(req, "error", "Could not update that application.");
        } catch (SQLException e) {
            throw new ServletException("Database error updating application", e);
        }
        WebUtil.redirect(req, resp, "/employer/applicants?jobId=" + jobId);
    }
}
