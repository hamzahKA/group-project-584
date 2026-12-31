package com.unihustle.controller;

import com.unihustle.dao.*;
import com.unihustle.model.JobVacancy;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** Employer posts a new vacancy. GET = show the form, POST = save it. */
@WebServlet("/employer/postJob")
public class PostJobServlet extends HttpServlet {

    private JobVacancyDAO jobDAO = new JobVacancyDAO();
    private JobTypeDAO jobTypeDAO = new JobTypeDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("jobTypes", jobTypeDAO.getAllJobTypes());   // for the drop-down
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        request.getRequestDispatcher("/WEB-INF/views/postJob.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Put the form values into a JobVacancy bean
        JobVacancy job = new JobVacancy();
        job.setEmployerId((Integer) request.getSession().getAttribute("userId"));
        job.setJobTitle(request.getParameter("jobTitle").trim());
        job.setJobTypeId(Integer.parseInt(request.getParameter("jobTypeId")));
        job.setSalary(request.getParameter("salary").trim());
        job.setLocation(request.getParameter("location").trim());
        job.setJobDescription(request.getParameter("jobDesc").trim());

        // 2. Ask the DAO to save it
        try {
            jobDAO.addJob(job);
        } catch (SQLException e) {
            throw new ServletException(e);
        }

        // 3. Go back to the dashboard with a message
        request.getSession().setAttribute("message", "Vacancy submitted. Students can see it after an admin approves it.");
        response.sendRedirect(request.getContextPath() + "/dashboard");
    }
}
