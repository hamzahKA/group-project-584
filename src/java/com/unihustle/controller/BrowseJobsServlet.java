package com.unihustle.controller;

import com.unihustle.dao.*;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** Student job board: shows approved vacancies, with keyword / location / job type search. */
@WebServlet("/employee/jobs")
public class BrowseJobsServlet extends HttpServlet {

    private JobVacancyDAO jobDAO = new JobVacancyDAO();
    private JobTypeDAO jobTypeDAO = new JobTypeDAO();
    private JobApplicationDAO applicationDAO = new JobApplicationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Read the search boxes (empty text / 0 means "no filter")
        String keyword = request.getParameter("keyword");
        String location = request.getParameter("location");
        String typeText = request.getParameter("type");
        if (keyword == null) keyword = "";
        if (location == null) location = "";
        int jobTypeId = 0;
        if (typeText != null && !typeText.isEmpty()) {
            jobTypeId = Integer.parseInt(typeText);
        }

        int employeeId = (Integer) request.getSession().getAttribute("userId");

        try {
            request.setAttribute("jobs", jobDAO.searchApprovedJobs(keyword.trim(), location.trim(), jobTypeId));
            request.setAttribute("jobTypes", jobTypeDAO.getAllJobTypes());
            request.setAttribute("appliedIds", applicationDAO.getAppliedJobIds(employeeId));
            request.setAttribute("keyword", keyword);
            request.setAttribute("location", location);
            request.setAttribute("selectedType", jobTypeId);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        request.getRequestDispatcher("/WEB-INF/views/browseJobs.jsp").forward(request, response);
    }
}
