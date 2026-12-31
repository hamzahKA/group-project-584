package com.unihustle.controller;

import com.unihustle.dao.*;
import com.unihustle.model.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** After login everybody lands here. We load the data for the user's role and show the right JSP. */
@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private JobVacancyDAO jobDAO = new JobVacancyDAO();
    private JobApplicationDAO applicationDAO = new JobApplicationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String role = (String) session.getAttribute("role");
        int userId = (Integer) session.getAttribute("userId");

        try {
            if (role.equals("employee")) {
                // Student: show his applications + counts
                List<JobApplication> applications = applicationDAO.getApplicationsByEmployee(userId);
                int pending = 0, accepted = 0, rejected = 0;
                for (JobApplication app : applications) {
                    if (app.getStatusId() == JobApplicationDAO.PENDING) pending++;
                    if (app.getStatusId() == JobApplicationDAO.ACCEPTED) accepted++;
                    if (app.getStatusId() == JobApplicationDAO.REJECTED) rejected++;
                }
                request.setAttribute("applications", applications);
                request.setAttribute("pendingCount", pending);
                request.setAttribute("acceptedCount", accepted);
                request.setAttribute("rejectedCount", rejected);
                request.getRequestDispatcher("/WEB-INF/views/employeeDashboard.jsp").forward(request, response);

            } else if (role.equals("employer")) {
                // Employer: show his own vacancies + counts
                List<JobVacancy> jobs = jobDAO.getJobsByEmployer(userId);
                int approved = 0, pending = 0;
                for (JobVacancy job : jobs) {
                    if (job.getJobApproveId() == JobVacancyDAO.APPROVED) approved++;
                    if (job.getJobApproveId() == JobVacancyDAO.PENDING) pending++;
                }
                request.setAttribute("jobs", jobs);
                request.setAttribute("totalCount", jobs.size());
                request.setAttribute("approvedCount", approved);
                request.setAttribute("pendingCount", pending);
                request.getRequestDispatcher("/WEB-INF/views/employerDashboard.jsp").forward(request, response);

            } else {
                // Admin: show every vacancy + counts
                List<JobVacancy> jobs = jobDAO.getAllJobs();
                int approved = 0, pending = 0, rejected = 0;
                for (JobVacancy job : jobs) {
                    if (job.getJobApproveId() == JobVacancyDAO.APPROVED) approved++;
                    if (job.getJobApproveId() == JobVacancyDAO.PENDING) pending++;
                    if (job.getJobApproveId() == JobVacancyDAO.REJECTED) rejected++;
                }
                request.setAttribute("jobs", jobs);
                request.setAttribute("approvedCount", approved);
                request.setAttribute("pendingCount", pending);
                request.setAttribute("rejectedCount", rejected);
                request.getRequestDispatcher("/WEB-INF/views/adminDashboard.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
