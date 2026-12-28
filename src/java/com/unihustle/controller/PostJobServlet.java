package com.unihustle.controller;

import com.unihustle.dao.*;
import com.unihustle.model.JobVacancy;
import com.unihustle.util.WebUtil;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "PostJobServlet", urlPatterns = {"/employer/postJob"})
public class PostJobServlet extends HttpServlet {

    private final JobVacancyDAO jobDAO = new JobVacancyDAO();
    private final LookupDAO lookupDAO = new LookupDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        showForm(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String title = WebUtil.trim(req.getParameter("jobTitle"));
        String salary = WebUtil.trim(req.getParameter("salary"));
        String location = WebUtil.trim(req.getParameter("location"));
        String desc = WebUtil.trim(req.getParameter("jobDesc"));
        int typeId = WebUtil.toInt(req.getParameter("jobTypeId"), -1);

        String error = null;
        if (title.isEmpty() || title.length() > 255) error = "Job title is required (max 255 characters).";
        else if (typeId < 1) error = "Please select a job type.";
        else if (salary.isEmpty() || salary.length() > 50) error = "Salary is required (max 50 characters).";
        else if (location.isEmpty() || location.length() > 100) error = "Location is required (max 100 characters).";
        else if (desc.isEmpty() || desc.length() > 1000) error = "Description is required (max 1000 characters).";

        if (error != null) {
            req.setAttribute("error", error);
            req.setAttribute("f_title", title); req.setAttribute("f_salary", salary);
            req.setAttribute("f_location", location); req.setAttribute("f_desc", desc);
            req.setAttribute("f_type", typeId);
            showForm(req, resp);
            return;
        }

        JobVacancy v = new JobVacancy();
        v.setEmployerId(WebUtil.userId(req));
        v.setJobTypeId(typeId);
        v.setJobTitle(title); v.setSalary(salary); v.setLocation(location); v.setJobDescription(desc);
        try {
            jobDAO.insert(v);
        } catch (SQLException e) {
            throw new ServletException("Database error posting job", e);
        }
        WebUtil.flash(req, "success", "Job vacancy submitted! It will be visible to students once an admin approves it.");
        WebUtil.redirect(req, resp, "/dashboard");
    }

    private void showForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            req.setAttribute("jobTypes", lookupDAO.findAllJobTypes());
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        WebUtil.view(req, resp, "postJob");
    }
}
