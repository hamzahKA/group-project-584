package com.unihustle.controller;

import com.unihustle.dao.*;
import com.unihustle.model.*;
import com.unihustle.util.WebUtil;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** One entry point (/dashboard) that loads the right data + view for the logged-in role. */
@WebServlet(name = "DashboardServlet", urlPatterns = {"/dashboard"})
public class DashboardServlet extends HttpServlet {

    private final JobVacancyDAO jobDAO = new JobVacancyDAO();
    private final JobApplicationDAO appDAO = new JobApplicationDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String role = (String) req.getSession().getAttribute("role");
        int userId = WebUtil.userId(req);
        try {
            if ("employee".equals(role)) {
                List<JobApplication> apps = appDAO.findByEmployee(userId);
                int pending = 0, accepted = 0, rejected = 0;
                for (JobApplication a : apps) {
                    if (a.getStatusId() == JobApplicationDAO.PENDING) pending++;
                    else if (a.getStatusId() == JobApplicationDAO.ACCEPTED) accepted++;
                    else rejected++;
                }
                req.setAttribute("applications", apps);
                req.setAttribute("pendingCount", pending);
                req.setAttribute("acceptedCount", accepted);
                req.setAttribute("rejectedCount", rejected);
                WebUtil.view(req, resp, "employeeDashboard");

            } else if ("employer".equals(role)) {
                List<JobVacancy> jobs = jobDAO.findByEmployer(userId);
                int approved = 0, pending = 0, applicants = 0;
                for (JobVacancy j : jobs) {
                    if (j.getJobApproveId() == JobVacancyDAO.APPROVED) approved++;
                    else if (j.getJobApproveId() == JobVacancyDAO.PENDING) pending++;
                    applicants += j.getApplicantCount();
                }
                req.setAttribute("jobs", jobs);
                req.setAttribute("approvedCount", approved);
                req.setAttribute("pendingCount", pending);
                req.setAttribute("applicantTotal", applicants);
                WebUtil.view(req, resp, "employerDashboard");

            } else {   // admin
                List<JobVacancy> jobs = jobDAO.findAll();
                int pending = 0, approved = 0, rejected = 0;
                for (JobVacancy j : jobs) {
                    if (j.getJobApproveId() == JobVacancyDAO.PENDING) pending++;
                    else if (j.getJobApproveId() == JobVacancyDAO.APPROVED) approved++;
                    else rejected++;
                }
                req.setAttribute("jobs", jobs);
                req.setAttribute("pendingCount", pending);
                req.setAttribute("approvedCount", approved);
                req.setAttribute("rejectedCount", rejected);
                WebUtil.view(req, resp, "adminDashboard");
            }
        } catch (SQLException e) {
            throw new ServletException("Database error loading dashboard", e);
        }
    }
}
