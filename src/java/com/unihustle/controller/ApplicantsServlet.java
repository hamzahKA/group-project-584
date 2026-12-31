package com.unihustle.controller;

import com.unihustle.dao.*;
import com.unihustle.model.JobVacancy;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** GET = list the students who applied for one vacancy. POST = accept / reject one student. */
@WebServlet("/employer/applicants")
public class ApplicantsServlet extends HttpServlet {

    private JobVacancyDAO jobDAO = new JobVacancyDAO();
    private JobApplicationDAO applicationDAO = new JobApplicationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int employerId = (Integer) request.getSession().getAttribute("userId");
        int jobId = Integer.parseInt(request.getParameter("jobId"));

        try {
            JobVacancy job = jobDAO.getJobById(jobId);

            // An employer may only see applicants of HIS OWN vacancy
            if (job == null || job.getEmployerId() != employerId) {
                response.sendRedirect(request.getContextPath() + "/dashboard");
                return;
            }
            request.setAttribute("job", job);
            request.setAttribute("applicants", applicationDAO.getApplicationsByJob(jobId));
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        request.getRequestDispatcher("/WEB-INF/views/applicants.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int employerId = (Integer) request.getSession().getAttribute("userId");
        int jobId = Integer.parseInt(request.getParameter("jobId"));
        int applicationId = Integer.parseInt(request.getParameter("applicationId"));
        String action = request.getParameter("action");      // "accept" or "reject"

        int statusId = JobApplicationDAO.REJECTED;
        if (action.equals("accept")) {
            statusId = JobApplicationDAO.ACCEPTED;
        }

        try {
            applicationDAO.updateStatus(applicationId, statusId, employerId);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        response.sendRedirect(request.getContextPath() + "/employer/applicants?jobId=" + jobId);
    }
}
