package com.unihustle.controller;

import com.unihustle.dao.JobVacancyDAO;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** Admin approves or rejects a vacancy. */
@WebServlet("/admin/jobs")
public class AdminJobServlet extends HttpServlet {

    private JobVacancyDAO jobDAO = new JobVacancyDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        int adminId = (Integer) session.getAttribute("userId");
        int jobId = Integer.parseInt(request.getParameter("jobId"));
        String action = request.getParameter("action");      // "approve" or "reject"

        try {
            if (action.equals("approve")) {
                jobDAO.updateApproval(jobId, JobVacancyDAO.APPROVED, adminId);
                session.setAttribute("message", "Vacancy approved.");
            } else {
                jobDAO.updateApproval(jobId, JobVacancyDAO.REJECTED, adminId);
                session.setAttribute("message", "Vacancy rejected.");
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        response.sendRedirect(request.getContextPath() + "/dashboard");
    }
}
