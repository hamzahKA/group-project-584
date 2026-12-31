package com.unihustle.controller;

import com.unihustle.dao.*;
import com.unihustle.model.JobVacancy;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** A student clicks "Apply" on a job. */
@WebServlet("/employee/apply")
public class ApplyServlet extends HttpServlet {

    private JobVacancyDAO jobDAO = new JobVacancyDAO();
    private JobApplicationDAO applicationDAO = new JobApplicationDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        int employeeId = (Integer) session.getAttribute("userId");
        int jobId = Integer.parseInt(request.getParameter("jobId"));

        try {
            JobVacancy job = jobDAO.getJobById(jobId);
            if (job == null || job.getJobApproveId() != JobVacancyDAO.APPROVED) {
                session.setAttribute("error", "This job is not available.");
            } else if (applicationDAO.hasApplied(employeeId, jobId)) {
                session.setAttribute("error", "You have already applied for this job.");
            } else {
                applicationDAO.applyForJob(employeeId, jobId);
                session.setAttribute("message", "Application submitted for " + job.getJobTitle() + ".");
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        response.sendRedirect(request.getContextPath() + "/employee/jobs");
    }
}
