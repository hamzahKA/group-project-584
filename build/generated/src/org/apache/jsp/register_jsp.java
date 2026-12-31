package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class register_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write('\n');
 String ctx = request.getContextPath(); 
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\">\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n");
      out.write("    <title>UniHustle - Create account</title>\n");
      out.write("    <link rel=\"stylesheet\" href=\"");
      out.print( ctx );
      out.write("/css/style.css\">\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("    <header class=\"site-header\">\n");
      out.write("        <div class=\"container nav-inner\">\n");
      out.write("            <a href=\"");
      out.print( ctx );
      out.write("/index.jsp\" class=\"brand\">\n");
      out.write("                <svg width=\"26\" height=\"26\" viewBox=\"0 0 28 28\" fill=\"none\" aria-hidden=\"true\">\n");
      out.write("                    <rect width=\"28\" height=\"28\" rx=\"8\" fill=\"#1d4ed8\"/>\n");
      out.write("                    <path d=\"M8 17L13 11L16 14L20 9\" stroke=\"#ffffff\" stroke-width=\"2.4\" stroke-linecap=\"round\" stroke-linejoin=\"round\"/>\n");
      out.write("                    <circle cx=\"20\" cy=\"9\" r=\"2.5\" fill=\"#f97316\"/>\n");
      out.write("                </svg>\n");
      out.write("                <span>unihustle</span>\n");
      out.write("            </a>\n");
      out.write("            <nav class=\"nav-links\">\n");
      out.write("                <a href=\"");
      out.print( ctx );
      out.write("/jobs.jsp\">Find jobs</a>\n");
      out.write("                <a href=\"");
      out.print( ctx );
      out.write("/postJob.jsp\">For employers</a>\n");
      out.write("            </nav>\n");
      out.write("            <div class=\"nav-actions\">\n");
      out.write("                <a href=\"");
      out.print( ctx );
      out.write("/login.jsp\" class=\"btn btn-outline\">Sign in</a>\n");
      out.write("                <a href=\"");
      out.print( ctx );
      out.write("/register.jsp\" class=\"btn btn-primary\">Create account</a>\n");
      out.write("            </div>\n");
      out.write("        </div>\n");
      out.write("    </header>\n");
      out.write("\n");
      out.write("    <main class=\"auth-wrap\">\n");
      out.write("        <div class=\"auth-card\">\n");
      out.write("            <h1 style=\"font-size: 1.55rem; letter-spacing: -0.02em; margin-bottom: 6px;\">Create your account</h1>\n");
      out.write("            <p style=\"color: var(--muted); font-size: 0.92rem; margin-bottom: 20px;\">\n");
      out.write("                Choose your role to apply for jobs or post vacancies.\n");
      out.write("            </p>\n");
      out.write("\n");
      out.write("            ");

                String error = (String) request.getAttribute("error");
                if (error != null) {
            
      out.write("\n");
      out.write("                <div style=\"background: var(--bad-bg); color: var(--bad-ink); padding: 10px 12px; border-radius: 10px; font-size: 0.85rem; margin-bottom: 16px;\">\n");
      out.write("                    ");
      out.print( error );
      out.write("\n");
      out.write("                </div>\n");
      out.write("            ");
 } 
      out.write("\n");
      out.write("\n");
      out.write("            <form action=\"");
      out.print( ctx );
      out.write("/RegisterServlet\" method=\"POST\" onsubmit=\"return validateRegister()\">\n");
      out.write("                <input type=\"hidden\" id=\"regRoleInput\" name=\"role\" value=\"employee\">\n");
      out.write("\n");
      out.write("                <div class=\"segmented\" style=\"grid-template-columns: repeat(2, 1fr);\" role=\"tablist\" aria-label=\"Select account role\">\n");
      out.write("                    <button type=\"button\" class=\"active\" data-role=\"employee\" onclick=\"selectRegRole('employee', this)\">Employee</button>\n");
      out.write("                    <button type=\"button\" data-role=\"employer\" onclick=\"selectRegRole('employer', this)\">Employer</button>\n");
      out.write("                </div>\n");
      out.write("\n");
      out.write("                <div class=\"field\">\n");
      out.write("                    <label for=\"fullName\" id=\"nameLabel\">Full Name</label>\n");
      out.write("                    <input type=\"text\" id=\"fullName\" name=\"fullName\" class=\"input\" placeholder=\"e.g. Muhammad Akid\" required>\n");
      out.write("                </div>\n");
      out.write("\n");
      out.write("                <div class=\"field\">\n");
      out.write("                    <label for=\"email\" id=\"emailLabel\">Email Address</label>\n");
      out.write("                    <input type=\"email\" id=\"email\" name=\"email\" class=\"input\" placeholder=\"name@example.com\" required>\n");
      out.write("                </div>\n");
      out.write("\n");
      out.write("                <div class=\"field\">\n");
      out.write("                    <label for=\"phone\">Phone Number</label>\n");
      out.write("                    <input type=\"text\" id=\"phone\" name=\"phone\" class=\"input\" placeholder=\"e.g. 012-3456789\" required>\n");
      out.write("                </div>\n");
      out.write("\n");
      out.write("                <div class=\"field\">\n");
      out.write("                    <label for=\"password\">Password</label>\n");
      out.write("                    <input type=\"password\" id=\"password\" name=\"password\" class=\"input\" minlength=\"6\" placeholder=\"At least 6 characters\" required>\n");
      out.write("                </div>\n");
      out.write("\n");
      out.write("                <div class=\"field\">\n");
      out.write("                    <label for=\"confirmPassword\">Confirm Password</label>\n");
      out.write("                    <input type=\"password\" id=\"confirmPassword\" name=\"confirmPassword\" class=\"input\" minlength=\"6\" placeholder=\"Re-enter your password\" required>\n");
      out.write("                </div>\n");
      out.write("\n");
      out.write("                <button type=\"submit\" class=\"btn btn-primary\" style=\"width: 100%; margin-top: 6px;\">Create account &rarr;</button>\n");
      out.write("            </form>\n");
      out.write("\n");
      out.write("            <p style=\"text-align: center; font-size: 0.86rem; color: var(--muted); margin-top: 18px;\">\n");
      out.write("                Already have an account?\n");
      out.write("                <a href=\"");
      out.print( ctx );
      out.write("/login.jsp\" style=\"color: var(--brand); font-weight: 700;\">Sign in</a>\n");
      out.write("            </p>\n");
      out.write("        </div>\n");
      out.write("    </main>\n");
      out.write("\n");
      out.write("    <footer class=\"site-footer\">\n");
      out.write("        <div class=\"container footer-inner\">\n");
      out.write("            <span class=\"brand\" style=\"font-size:1.05rem;\">unihustle</span>\n");
      out.write("            <span>Flexible jobs, made simpler.</span>\n");
      out.write("            <span>&copy; 2026 UniHustle</span>\n");
      out.write("        </div>\n");
      out.write("    </footer>\n");
      out.write("\n");
      out.write("    <script>\n");
      out.write("        function selectRegRole(role, btn) {\n");
      out.write("            document.getElementById('regRoleInput').value = role;\n");
      out.write("            document.querySelectorAll('.segmented button').forEach(b => b.classList.remove('active'));\n");
      out.write("            btn.classList.add('active');\n");
      out.write("\n");
      out.write("            const nameLabel = document.getElementById('nameLabel');\n");
      out.write("            const nameInput = document.getElementById('fullName');\n");
      out.write("            const emailLabel = document.getElementById('emailLabel');\n");
      out.write("\n");
      out.write("            if (role === 'employer') {\n");
      out.write("                nameLabel.textContent = 'Company / Organization Name';\n");
      out.write("                nameInput.placeholder = 'e.g. Cafe BrewCorp';\n");
      out.write("                emailLabel.textContent = 'Company Email';\n");
      out.write("            } else {\n");
      out.write("                nameLabel.textContent = 'Full Name';\n");
      out.write("                nameInput.placeholder = 'e.g. Muhammad Akid';\n");
      out.write("                emailLabel.textContent = 'Email Address';\n");
      out.write("            }\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        function validateRegister() {\n");
      out.write("            const pw = document.getElementById('password').value;\n");
      out.write("            const confirmPw = document.getElementById('confirmPassword').value;\n");
      out.write("            if (pw !== confirmPw) {\n");
      out.write("                alert('Password and Confirm Password do not match.');\n");
      out.write("                return false;\n");
      out.write("            }\n");
      out.write("            return true;\n");
      out.write("        }\n");
      out.write("    </script>\n");
      out.write("</body>\n");
      out.write("</html>");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
