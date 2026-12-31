package com.unihustle.controller;

import com.unihustle.dao.*;
import com.unihustle.model.JobVacancy;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** Employer edits one of his own vacancies. GET = show the filled form, POST = save the changes. */
@WebServlet("/employer/editJob")
public class EditJobServlet extends HttpServlet {

    private JobVacancyDAO jobDAO = new JobVacancyDAO();
    private JobTypeDAO jobTypeDAO = new JobTypeDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int employerId = (Integer) request.getSession().getAttribute("userId");
        int jobId = Integer.parseInt(request.getParameter("jobId"));

        try {
            JobVacancy job = jobDAO.getJobById(jobId);

            // An employer may only edit HIS OWN vacancy
            if (job == null || job.getEmployerId() != employerId) {
                response.sendRedirect(request.getContextPath() + "/dashboard");
                return;
            }
            request.setAttribute("job", job);                              // fills the form
            request.setAttribute("jobTypes", jobTypeDAO.getAllJobTypes()); // fills the drop-down
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        request.getRequestDispatcher("/WEB-INF/views/editJob.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Put the form values into a JobVacancy bean
        JobVacancy job = new JobVacancy();
        job.setJobId(Integer.parseInt(request.getParameter("jobId")));
        job.setEmployerId((Integer) request.getSession().getAttribute("userId"));
        job.setJobTitle(request.getParameter("jobTitle").trim());
        job.setJobTypeId(Integer.parseInt(request.getParameter("jobTypeId")));
        job.setSalary(request.getParameter("salary").trim());
        job.setLocation(request.getParameter("location").trim());
        job.setJobDescription(request.getParameter("jobDesc").trim());

        // 2. Ask the DAO to update it
        try {
            jobDAO.updateJob(job);
        } catch (SQLException e) {
            throw new ServletException(e);
        }

        // 3. Back to the dashboard with a message
        request.getSession().setAttribute("message", "Vacancy updated. An admin will review it again.");
        response.sendRedirect(request.getContextPath() + "/dashboard");
    }
}