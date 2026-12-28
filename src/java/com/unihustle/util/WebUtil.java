package com.unihustle.util;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/** Small helpers shared by the servlets (controller layer). */
public class WebUtil {

    private WebUtil() { }

    /** Forward to /WEB-INF/views/{name}.jsp (JSPs are hidden from direct access). */
    public static void view(HttpServletRequest req, HttpServletResponse resp, String name)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/" + name + ".jsp").forward(req, resp);
    }

    public static void redirect(HttpServletRequest req, HttpServletResponse resp, String path) throws IOException {
        resp.sendRedirect(req.getContextPath() + path);
    }

    /** One-time message shown after a redirect (type: success | error | info). */
    public static void flash(HttpServletRequest req, String type, String message) {
        req.getSession(true).setAttribute("flashType", type);
        req.getSession(true).setAttribute("flash", message);
    }

    public static String trim(String s) { return s == null ? "" : s.trim(); }

    public static int toInt(String s, int fallback) {
        try { return Integer.parseInt(s.trim()); } catch (Exception e) { return fallback; }
    }

    public static int userId(HttpServletRequest req) {
        return (Integer) req.getSession().getAttribute("userId");
    }
}
