package com.unihustle.controller;

import com.unihustle.dao.JobApplicationDAO;
import com.unihustle.util.WebUtil;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "MyApplicationsServlet", urlPatterns = {"/employee/applications"})
public class MyApplicationsServlet extends HttpServlet {

    private final JobApplicationDAO appDAO = new JobApplicationDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            req.setAttribute("applications", appDAO.findByEmployee(WebUtil.userId(req)));
            WebUtil.view(req, resp, "myApplications");
        } catch (SQLException e) {
            throw new ServletException("Database error loading applications", e);
        }
    }
}
