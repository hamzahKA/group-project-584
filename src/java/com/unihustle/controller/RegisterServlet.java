package com.unihustle.controller;

import com.unihustle.dao.*;
import com.unihustle.model.*;
import com.unihustle.util.PasswordUtil;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** Controller for registration. Only students (employee) and employers can register. */
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private EmployerDAO employerDAO = new EmployerDAO();
    private EmployeeDAO employeeDAO = new EmployeeDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String role = request.getParameter("role");
        String name = request.getParameter("name").trim();
        String email = request.getParameter("email").trim();
        String password = request.getParameter("password");

        String error = null;
        try {
            // Simple validation
            if (name.isEmpty() || email.isEmpty()) {
                error = "Please fill in all the fields.";
            } else if (password.length() < 6) {
                error = "Password must be at least 6 characters.";
            } else if ("employer".equals(role) && employerDAO.getEmployerByEmail(email) != null) {
                error = "This email is already registered.";
            } else if ("employee".equals(role) && employeeDAO.getEmployeeByEmail(email) != null) {
                error = "This email is already registered.";
            }

            // No error -> save to the database (password is hashed, never stored as plain text)
            if (error == null) {
                String hashed = PasswordUtil.hash(password);
                if ("employer".equals(role)) {
                    Employer employer = new Employer();
                    employer.setEmployerName(name);
                    employer.setEmail(email);
                    employer.setPassword(hashed);
                    employerDAO.addEmployer(employer);
                } else {
                    Employee employee = new Employee();
                    employee.setEmployeeName(name);
                    employee.setEmail(email);
                    employee.setPassword(hashed);
                    employeeDAO.addEmployee(employee);
                }
                request.getSession().setAttribute("message", "Account created. Please sign in.");
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }

        // Error -> show the form again (keep what the user typed)
        request.setAttribute("error", error);
        request.setAttribute("selectedRole", role);
        request.setAttribute("name", name);
        request.setAttribute("email", email);
        request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
    }
}
