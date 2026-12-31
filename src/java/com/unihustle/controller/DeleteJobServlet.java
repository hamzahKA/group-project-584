package com.unihustle.controller;

import com.unihustle.dao.JobVacancyDAO;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** Employer deletes one of his own vacancies. */
@WebServlet("/employer/deleteJob")
public class DeleteJobServlet extends HttpServlet {

    private JobVacancyDAO jobDAO = new JobVacancyDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        int employerId = (Integer) session.getAttribute("userId");
        int jobId = Integer.parseInt(request.getParameter("jobId"));

        try {
            jobDAO.deleteJob(jobId, employerId);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        session.setAttribute("message", "Vacancy deleted.");
        response.sendRedirect(request.getContextPath() + "/dashboard");
    }
}
