package com.unihustle.filter;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;

/** Protects every private URL: must be logged in AND have the correct role for the URL prefix. */
@WebFilter(filterName = "AuthFilter", urlPatterns = {"/dashboard", "/employee/*", "/employer/*", "/admin/*"})
public class AuthFilter implements Filter {

    @Override public void init(FilterConfig cfg) { }
    @Override public void destroy() { }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        HttpSession session = req.getSession(false);
        String role = (session == null) ? null : (String) session.getAttribute("role");

        if (role == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String path = req.getServletPath();
        boolean allowed = !(path.startsWith("/employee/") && !"employee".equals(role))
                       && !(path.startsWith("/employer/") && !"employer".equals(role))
                       && !(path.startsWith("/admin/") && !"admin".equals(role));
        if (!allowed) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN, "You are not allowed to access this page.");
            return;
        }

        // stop the browser showing private pages from cache after logout (Back button)
        res.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        res.setHeader("Pragma", "no-cache");
        res.setDateHeader("Expires", 0);
        chain.doFilter(request, response);
    }
}
