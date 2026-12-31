package com.unihustle.controller;

import com.unihustle.dao.*;
import com.unihustle.model.*;
import com.unihustle.util.PasswordUtil;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** Controller for the login page. GET = show the form, POST = check the password. */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private AdminDAO adminDAO = new AdminDAO();
    private EmployerDAO employerDAO = new EmployerDAO();
    private EmployeeDAO employeeDAO = new EmployeeDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Read the form
        String role = request.getParameter("role");
        String email = request.getParameter("email").trim();
        String password = request.getParameter("password");

        int userId = 0;          // stays 0 if the login fails
        String userName = "";

        try {
            // 2. Ask the right DAO for the user, then check the password
            if ("admin".equals(role)) {
                Admin admin = adminDAO.getAdminByEmail(email);
                if (admin != null && PasswordUtil.verify(password, admin.getPassword())) {
                    userId = admin.getAdminId();
                    userName = admin.getAdminName();
                }
            } else if ("employer".equals(role)) {
                Employer employer = employerDAO.getEmployerByEmail(email);
                if (employer != null && PasswordUtil.verify(password, employer.getPassword())) {
                    userId = employer.getEmployerId();
                    userName = employer.getEmployerName();
                }
            } else if ("employee".equals(role)) {
                Employee employee = employeeDAO.getEmployeeByEmail(email);
                if (employee != null && PasswordUtil.verify(password, employee.getPassword())) {
                    userId = employee.getEmployeeId();
                    userName = employee.getEmployeeName();
                }
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }

        // 3. Wrong email/password -> back to the form with an error
        if (userId == 0) {
            request.setAttribute("error", "Wrong email, password or role.");
            request.setAttribute("selectedRole", role);
            request.setAttribute("email", email);
            request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
            return;
        }

        // 4. Correct -> remember the user in the SESSION, then go to the dashboard
        HttpSession session = request.getSession();
        session.setAttribute("userId", userId);
        session.setAttribute("userName", userName);
        session.setAttribute("role", role);
        response.sendRedirect(request.getContextPath() + "/dashboard");
    }
}
