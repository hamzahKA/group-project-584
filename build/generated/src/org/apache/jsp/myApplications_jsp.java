package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class myApplications_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("    <title>UniHustle - My applications</title>\n");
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
      out.write("/myApplications.jsp\" class=\"active\">My applications</a>\n");
      out.write("            </nav>\n");
      out.write("            <div class=\"nav-actions\">\n");
      out.write("                <a href=\"");
      out.print( ctx );
      out.write("/login.jsp\" class=\"btn btn-outline btn-sm\">Sign out</a>\n");
      out.write("            </div>\n");
      out.write("        </div>\n");
      out.write("    </header>\n");
      out.write("\n");
      out.write("    <div class=\"container app-shell\">\n");
      out.write("        <aside class=\"sidebar\">\n");
      out.write("            <div class=\"sidebar-label\">Employee Portal</div>\n");
      out.write("            <a href=\"");
      out.print( ctx );
      out.write("/jobs.jsp\" class=\"side-link\">Find jobs</a>\n");
      out.write("            <a href=\"");
      out.print( ctx );
      out.write("/myApplications.jsp\" class=\"side-link active\">My applications</a>\n");
      out.write("        </aside>\n");
      out.write("\n");
      out.write("        <main>\n");
      out.write("            <div style=\"display: flex; justify-content: space-between; align-items: flex-start; gap: 16px; flex-wrap: wrap; margin-bottom: 22px;\">\n");
      out.write("                <div>\n");
      out.write("                    <span class=\"eyebrow\" style=\"margin-bottom: 6px;\">Employee Tracker</span>\n");
      out.write("                    <h1 style=\"font-size: 1.85rem; letter-spacing: -0.02em;\">My applications</h1>\n");
      out.write("                    <p style=\"color: var(--muted); font-size: 0.94rem;\">Track status updates for roles you have applied to.</p>\n");
      out.write("                </div>\n");
      out.write("                <a href=\"");
      out.print( ctx );
      out.write("/jobs.jsp\" class=\"btn btn-primary\">Browse more jobs &rarr;</a>\n");
      out.write("            </div>\n");
      out.write("\n");
      out.write("            <!-- Stats -->\n");
      out.write("            <div class=\"cards-3\" style=\"margin-bottom: 22px;\">\n");
      out.write("                <div class=\"card\" style=\"min-height: auto; justify-content: flex-start;\">\n");
      out.write("                    <span style=\"font-size: 0.78rem; color: var(--muted); font-weight: 600;\">Total submitted</span>\n");
      out.write("                    <strong style=\"font-size: 1.9rem; margin-top: 6px;\">03</strong>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"card\" style=\"min-height: auto; justify-content: flex-start;\">\n");
      out.write("                    <span style=\"font-size: 0.78rem; color: var(--muted); font-weight: 600;\">In review</span>\n");
      out.write("                    <strong style=\"font-size: 1.9rem; margin-top: 6px; color: var(--warn-ink);\">01</strong>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"card\" style=\"min-height: auto; justify-content: flex-start;\">\n");
      out.write("                    <span style=\"font-size: 0.78rem; color: var(--muted); font-weight: 600;\">Shortlisted / Accepted</span>\n");
      out.write("                    <strong style=\"font-size: 1.9rem; margin-top: 6px; color: var(--ok-ink);\">01</strong>\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("\n");
      out.write("            <!-- Filter Tabs -->\n");
      out.write("            <div style=\"display: flex; gap: 8px; flex-wrap: wrap; margin-bottom: 14px;\" id=\"statusTabs\">\n");
      out.write("                <button type=\"button\" class=\"btn btn-primary btn-sm\" onclick=\"filterApps('all', this)\">All (3)</button>\n");
      out.write("                <button type=\"button\" class=\"btn btn-outline btn-sm\" onclick=\"filterApps('submitted', this)\">Submitted</button>\n");
      out.write("                <button type=\"button\" class=\"btn btn-outline btn-sm\" onclick=\"filterApps('review', this)\">In review</button>\n");
      out.write("                <button type=\"button\" class=\"btn btn-outline btn-sm\" onclick=\"filterApps('accepted', this)\">Accepted</button>\n");
      out.write("            </div>\n");
      out.write("\n");
      out.write("            <!-- Applications Table -->\n");
      out.write("            <div class=\"table-wrap\">\n");
      out.write("                <table>\n");
      out.write("                    <thead>\n");
      out.write("                        <tr>\n");
      out.write("                            <th>Role &amp; Organization</th>\n");
      out.write("                            <th>App ID</th>\n");
      out.write("                            <th>Submitted</th>\n");
      out.write("                            <th>Status</th>\n");
      out.write("                            <th>Action</th>\n");
      out.write("                        </tr>\n");
      out.write("                    </thead>\n");
      out.write("                    <tbody id=\"appsBody\">\n");
      out.write("                        <tr class=\"app-row\" data-status=\"submitted\">\n");
      out.write("                            <td>\n");
      out.write("                                <strong>Library Desk Assistant</strong><br>\n");
      out.write("                                <span style=\"color: var(--muted); font-size: 0.84rem;\">Northbridge &middot; Part-time</span>\n");
      out.write("                            </td>\n");
      out.write("                            <td>APP-501</td>\n");
      out.write("                            <td>Jan 06, 2026</td>\n");
      out.write("                            <td><span class=\"tag\">Submitted</span></td>\n");
      out.write("                            <td><a href=\"");
      out.print( ctx );
      out.write("/applicationDetails.jsp?id=APP-501\" class=\"btn btn-outline btn-sm\">View details</a></td>\n");
      out.write("                        </tr>\n");
      out.write("                        <tr class=\"app-row\" data-status=\"review\">\n");
      out.write("                            <td>\n");
      out.write("                                <strong>Social Media Intern</strong><br>\n");
      out.write("                                <span style=\"color: var(--muted); font-size: 0.84rem;\">Studio North &middot; Internship</span>\n");
      out.write("                            </td>\n");
      out.write("                            <td>APP-502</td>\n");
      out.write("                            <td>Jan 04, 2026</td>\n");
      out.write("                            <td><span class=\"tag badge-warn\">In review</span></td>\n");
      out.write("                            <td><a href=\"");
      out.print( ctx );
      out.write("/applicationDetails.jsp?id=APP-502\" class=\"btn btn-outline btn-sm\">View details</a></td>\n");
      out.write("                        </tr>\n");
      out.write("                        <tr class=\"app-row\" data-status=\"accepted\">\n");
      out.write("                            <td>\n");
      out.write("                                <strong>Events Crew Member</strong><br>\n");
      out.write("                                <span style=\"color: var(--muted); font-size: 0.84rem;\">EventPro Asia &middot; Temporary</span>\n");
      out.write("                            </td>\n");
      out.write("                            <td>APP-503</td>\n");
      out.write("                            <td>Jan 02, 2026</td>\n");
      out.write("                            <td><span class=\"tag badge-ok\">Shortlisted</span></td>\n");
      out.write("                            <td><a href=\"");
      out.print( ctx );
      out.write("/applicationDetails.jsp?id=APP-503\" class=\"btn btn-outline btn-sm\">View details</a></td>\n");
      out.write("                        </tr>\n");
      out.write("                    </tbody>\n");
      out.write("                </table>\n");
      out.write("            </div>\n");
      out.write("        </main>\n");
      out.write("    </div>\n");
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
      out.write("        function filterApps(status, btn) {\n");
      out.write("            document.querySelectorAll('#statusTabs button').forEach(b => {\n");
      out.write("                b.classList.remove('btn-primary');\n");
      out.write("                b.classList.add('btn-outline');\n");
      out.write("            });\n");
      out.write("            btn.classList.remove('btn-outline');\n");
      out.write("            btn.classList.add('btn-primary');\n");
      out.write("\n");
      out.write("            document.querySelectorAll('.app-row').forEach(row => {\n");
      out.write("                row.style.display = (status === 'all' || row.dataset.status === status) ? '' : 'none';\n");
      out.write("            });\n");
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
