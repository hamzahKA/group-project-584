package com.unihustle.controller;

import com.unihustle.dao.JobVacancyDAO;
import com.unihustle.util.WebUtil;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "DeleteJobServlet", urlPatterns = {"/employer/deleteJob"})
public class DeleteJobServlet extends HttpServlet {

    private final JobVacancyDAO jobDAO = new JobVacancyDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int jobId = WebUtil.toInt(req.getParameter("jobId"), -1);
        try {
            if (jobDAO.deleteByEmployer(jobId, WebUtil.userId(req)))
                WebUtil.flash(req, "success", "Job vacancy deleted successfully.");
            else
                WebUtil.flash(req, "error", "Vacancy not found or not yours.");
        } catch (SQLException e) {
            throw new ServletException("Database error deleting job", e);
        }
        WebUtil.redirect(req, resp, "/dashboard");
    }
}
