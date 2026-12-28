package com.unihustle.controller;

import com.unihustle.dao.*;
import com.unihustle.model.*;
import com.unihustle.util.PasswordUtil;
import com.unihustle.util.WebUtil;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** Self-registration for Employee and Employer only (the Admin account is seeded, not self-registered). */
@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {

    private final EmployerDAO employerDAO = new EmployerDAO();
    private final EmployeeDAO employeeDAO = new EmployeeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        WebUtil.view(req, resp, "register");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String role = WebUtil.trim(req.getParameter("role"));
        String name = WebUtil.trim(req.getParameter("name"));
        String email = WebUtil.trim(req.getParameter("email"));
        String password = req.getParameter("password") == null ? "" : req.getParameter("password");
        String confirm = req.getParameter("confirm") == null ? "" : req.getParameter("confirm");

        String error = null;
        if (!"employee".equals(role) && !"employer".equals(role)) error = "Please select a valid role.";
        else if (name.isEmpty() || name.length() > 120) error = "Full name is required (max 120 characters).";
        else if (!email.matches("^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$") || email.length() > 255) error = "Please enter a valid email address.";
        else if (password.length() < 6) error = "Password must be at least 6 characters.";
        else if (!password.equals(confirm)) error = "Passwords do not match.";

        try {
            if (error == null) {
                boolean exists = "employer".equals(role) ? employerDAO.emailExists(email) : employeeDAO.emailExists(email);
                if (exists) error = "This email is already registered for that role.";
            }
            if (error == null) {
                String hash = PasswordUtil.hash(password);
                if ("employer".equals(role)) {
                    Employer e = new Employer();
                    e.setEmployerName(name); e.setEmail(email); e.setPassword(hash);
                    employerDAO.insert(e);
                } else {
                    Employee e = new Employee();
                    e.setEmployeeName(name); e.setEmail(email); e.setPassword(hash);
                    employeeDAO.insert(e);
                }
                WebUtil.flash(req, "success", "Account registered successfully! Please login.");
                WebUtil.redirect(req, resp, "/login");
                return;
            }
        } catch (SQLException ex) {
            throw new ServletException("Database error during registration", ex);
        }

        req.setAttribute("error", error);
        req.setAttribute("selectedRole", role);
        req.setAttribute("name", name);
        req.setAttribute("email", email);
        WebUtil.view(req, resp, "register");
    }
}
