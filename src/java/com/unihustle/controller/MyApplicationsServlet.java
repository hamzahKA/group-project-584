package com.unihustle.controller;

import com.unihustle.dao.JobApplicationDAO;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** Student sees the status of every job he applied for. */
@WebServlet("/employee/applications")
public class MyApplicationsServlet extends HttpServlet {

    private JobApplicationDAO applicationDAO = new JobApplicationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int employeeId = (Integer) request.getSession().getAttribute("userId");
        try {
            request.setAttribute("applications", applicationDAO.getApplicationsByEmployee(employeeId));
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        request.getRequestDispatcher("/WEB-INF/views/myApplications.jsp").forward(request, response);
    }
}
