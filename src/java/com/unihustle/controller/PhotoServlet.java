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
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/**
 * GET  /photo = send the logged-in user's picture to the browser (used by <img src=".../photo">)
 * POST /photo = save a newly uploaded picture
 * @MultipartConfig is needed because the upload form uses enctype="multipart/form-data".
 */
@WebServlet("/photo")
@MultipartConfig(maxFileSize = 2 * 1024 * 1024)      // max 2 MB
public class PhotoServlet extends HttpServlet {

    private ProfileDAO profileDAO = new ProfileDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String role = (String) session.getAttribute("role");
        int userId = (Integer) session.getAttribute("userId");

        try {
            byte[] photo = profileDAO.getPhoto(role, userId);
            if (photo == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }
            response.setContentType(profileDAO.getPhotoType(role, userId));
            response.setContentLength(photo.length);
            response.getOutputStream().write(photo);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String role = (String) session.getAttribute("role");
        int userId = (Integer) session.getAttribute("userId");

        try {
            Part file;
            try {
                file = request.getPart("photo");
            } catch (IllegalStateException e) {              // file bigger than 2 MB
                session.setAttribute("error", "Picture is too big (maximum 2 MB).");
                response.sendRedirect(request.getContextPath() + "/profile");
                return;
            }

            String type = file.getContentType();
            if (file.getSize() == 0) {
                session.setAttribute("error", "Please choose a picture first.");
            } else if (!"image/jpeg".equals(type) && !"image/png".equals(type) && !"image/gif".equals(type)) {
                session.setAttribute("error", "Only JPG, PNG or GIF pictures are allowed.");
            } else {
                profileDAO.savePhoto(role, userId, file.getInputStream(), file.getSize(), type);
                session.setAttribute("message", "Profile picture updated.");
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        response.sendRedirect(request.getContextPath() + "/profile");
    }
}