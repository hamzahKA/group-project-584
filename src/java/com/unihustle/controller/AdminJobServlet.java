package com.unihustle.controller;

import com.unihustle.dao.JobVacancyDAO;
import com.unihustle.util.WebUtil;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** Admin manages vacancies: approve / reject / delete. */
@WebServlet(name = "AdminJobServlet", urlPatterns = {"/admin/jobs"})
public class AdminJobServlet extends HttpServlet {

    private final JobVacancyDAO jobDAO = new JobVacancyDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int jobId = WebUtil.toInt(req.getParameter("jobId"), -1);
        String action = WebUtil.trim(req.getParameter("action"));
        int adminId = WebUtil.userId(req);
        try {
            boolean ok = false;
            String msg = "";
            if ("approve".equals(action)) { ok = jobDAO.updateApproval(jobId, JobVacancyDAO.APPROVED, adminId); msg = "Vacancy approved."; }
            else if ("reject".equals(action)) { ok = jobDAO.updateApproval(jobId, JobVacancyDAO.REJECTED, adminId); msg = "Vacancy rejected."; }
            else if ("delete".equals(action)) { ok = jobDAO.delete(jobId); msg = "Vacancy deleted."; }
            WebUtil.flash(req, ok ? "success" : "error", ok ? msg : "Action failed.");
        } catch (SQLException e) {
            throw new ServletException("Database error managing vacancy", e);
        }
        WebUtil.redirect(req, resp, "/dashboard");
    }
}
