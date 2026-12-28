package com.unihustle.controller;

import com.unihustle.dao.*;
import com.unihustle.util.WebUtil;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "BrowseJobsServlet", urlPatterns = {"/employee/jobs"})
public class BrowseJobsServlet extends HttpServlet {

    private final JobVacancyDAO jobDAO = new JobVacancyDAO();
    private final JobApplicationDAO appDAO = new JobApplicationDAO();
    private final LookupDAO lookupDAO = new LookupDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String keyword = WebUtil.trim(req.getParameter("q"));
        int typeId = WebUtil.toInt(req.getParameter("type"), 0);
        try {
            req.setAttribute("jobs", jobDAO.findApproved(keyword, typeId));
            req.setAttribute("jobTypes", lookupDAO.findAllJobTypes());
            req.setAttribute("appliedIds", appDAO.findAppliedJobIds(WebUtil.userId(req)));
            req.setAttribute("q", keyword);
            req.setAttribute("typeId", typeId);
            WebUtil.view(req, resp, "browseJobs");
        } catch (SQLException e) {
            throw new ServletException("Database error loading jobs", e);
        }
    }
}
