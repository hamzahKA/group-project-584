package com.unihustle.filter;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;

/**
 * A Filter runs BEFORE the servlet. This one is the "security guard":
 *   1. not logged in          -> go to the login page
 *   2. logged in, wrong role  -> 403 error
 *   3. otherwise              -> let the request continue to the servlet
 */
@WebFilter(urlPatterns = {"/dashboard", "/profile", "/photo", "/employee/*", "/employer/*", "/admin/*"})
public class AuthFilter implements Filter {

    public void init(FilterConfig config) { }

    public void destroy() { }

    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        // Read the role that LoginServlet saved in the session
        String role = null;
        HttpSession session = request.getSession(false);
        if (session != null) {
            role = (String) session.getAttribute("role");
        }

        // 1. Not logged in
        if (role == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // 2. Wrong role for this URL
        String path = request.getServletPath();      // e.g. "/employer/postJob"
        if (path.startsWith("/employee/") && !role.equals("employee")) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        if (path.startsWith("/employer/") && !role.equals("employer")) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        if (path.startsWith("/admin/") && !role.equals("admin")) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        // Do not let the browser cache private pages (so Back button after logout shows nothing)
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");

        // 3. Allowed -> continue to the servlet
        chain.doFilter(req, res);
    }
}
