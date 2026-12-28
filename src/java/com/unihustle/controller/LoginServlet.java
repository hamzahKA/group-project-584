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

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {

    private final AdminDAO adminDAO = new AdminDAO();
    private final EmployerDAO employerDAO = new EmployerDAO();
    private final EmployeeDAO employeeDAO = new EmployeeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        if (s != null && s.getAttribute("role") != null) {
            WebUtil.redirect(req, resp, "/dashboard");
            return;
        }
        WebUtil.view(req, resp, "login");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String role = WebUtil.trim(req.getParameter("role"));
        String email = WebUtil.trim(req.getParameter("email"));
        String password = req.getParameter("password");

        int id = -1;
        String name = null;
        try {
            if ("admin".equals(role)) {
                Admin a = adminDAO.findByEmail(email);
                if (a != null && PasswordUtil.verify(password, a.getPassword())) { id = a.getAdminId(); name = a.getAdminName(); }
            } else if ("employer".equals(role)) {
                Employer e = employerDAO.findByEmail(email);
                if (e != null && PasswordUtil.verify(password, e.getPassword())) { id = e.getEmployerId(); name = e.getEmployerName(); }
            } else if ("employee".equals(role)) {
                Employee e = employeeDAO.findByEmail(email);
                if (e != null && PasswordUtil.verify(password, e.getPassword())) { id = e.getEmployeeId(); name = e.getEmployeeName(); }
            }
        } catch (SQLException ex) {
            throw new ServletException("Database error during login", ex);
        }

        if (id < 0) {
            req.setAttribute("error", "Invalid role, email or password.");
            req.setAttribute("selectedRole", role);
            req.setAttribute("email", email);
            WebUtil.view(req, resp, "login");
            return;
        }

        HttpSession old = req.getSession(false);
        if (old != null) old.invalidate();                // prevent session fixation
        HttpSession s = req.getSession(true);
        s.setAttribute("userId", id);
        s.setAttribute("userName", name);
        s.setAttribute("role", role);
        s.setMaxInactiveInterval(30 * 60);
        WebUtil.redirect(req, resp, "/dashboard");
    }
}
