/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.unihustle.controller;

/**
 *
 * @author Hamzah KA
 */
import com.unihustle.dao.ProfileDAO;
import com.unihustle.util.PasswordUtil;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/** Profile page for every role. GET = show it, POST = save name/email OR change password. */
@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    private ProfileDAO profileDAO = new ProfileDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String role = (String) session.getAttribute("role");
        int userId = (Integer) session.getAttribute("userId");

        try {
            request.setAttribute("profile", profileDAO.getProfile(role, userId));
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        request.getRequestDispatcher("/WEB-INF/views/profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String role = (String) session.getAttribute("role");
        int userId = (Integer) session.getAttribute("userId");
        String action = request.getParameter("action");      // "info" or "password"

        try {
            if (action.equals("info")) {
                // ----- Update name and email -----
                String name = request.getParameter("name").trim();
                String email = request.getParameter("email").trim();

                if (name.isEmpty() || email.isEmpty()) {
                    session.setAttribute("error", "Name and email cannot be empty.");
                } else if (name.length() > 120) {
                    session.setAttribute("error", "Name is too long (max 120 characters).");
                } else if (profileDAO.emailTaken(role, userId, email)) {
                    session.setAttribute("error", "That email is already used by another account.");
                } else {
                    profileDAO.updateProfile(role, userId, name, email);
                    session.setAttribute("userName", name);     // so the top bar shows the new name
                    session.setAttribute("message", "Profile updated.");
                }

            } else if (action.equals("password")) {
                // ----- Change password -----
                String current = request.getParameter("currentPassword");
                String newPass = request.getParameter("newPassword");
                String confirm = request.getParameter("confirmPassword");

                String savedHash = profileDAO.getPasswordHash(role, userId);
                if (!PasswordUtil.verify(current, savedHash)) {
                    session.setAttribute("error", "Current password is wrong.");
                } else if (newPass.length() < 6) {
                    session.setAttribute("error", "New password must be at least 6 characters.");
                } else if (!newPass.equals(confirm)) {
                    session.setAttribute("error", "New password and confirmation do not match.");
                } else {
                    profileDAO.updatePassword(role, userId, PasswordUtil.hash(newPass));
                    session.setAttribute("message", "Password changed.");
                }
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        response.sendRedirect(request.getContextPath() + "/profile");
    }
}