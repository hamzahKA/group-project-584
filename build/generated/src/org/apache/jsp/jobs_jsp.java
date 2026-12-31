package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class jobs_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      out.write("    <title>UniHustle - Find jobs</title>\n");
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
      out.write("/jobs.jsp\" class=\"active\">Find jobs</a>\n");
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
      out.write("    <main class=\"container\" style=\"padding: 40px 24px 60px; flex: 1;\">\n");
      out.write("        <div style=\"margin-bottom: 24px;\">\n");
      out.write("            <span class=\"eyebrow\" style=\"margin-bottom: 8px;\">Opportunity Board</span>\n");
      out.write("            <h1 style=\"font-size: 2rem; letter-spacing: -0.02em; margin-bottom: 6px;\">Find jobs</h1>\n");
      out.write("            <p style=\"color: var(--muted); font-size: 0.96rem;\">Browse part-time work, internships, and flexible roles that fit your schedule.</p>\n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("        <!-- Search & Filter Bar -->\n");
      out.write("        <form onsubmit=\"filterJobs(event)\" style=\"background: var(--surface); border: 1px solid var(--line); border-radius: 16px; padding: 18px; display: grid; grid-template-columns: 1.5fr 1fr 1fr auto; gap: 12px; align-items: end; margin-bottom: 28px;\">\n");
      out.write("            <div class=\"field\" style=\"margin-bottom: 0;\">\n");
      out.write("                <label for=\"searchKeyword\">Keyword</label>\n");
      out.write("                <input type=\"text\" id=\"searchKeyword\" class=\"input\" placeholder=\"Search job title or company...\">\n");
      out.write("            </div>\n");
      out.write("            <div class=\"field\" style=\"margin-bottom: 0;\">\n");
      out.write("                <label for=\"filterLocation\">Location</label>\n");
      out.write("                <select id=\"filterLocation\">\n");
      out.write("                    <option value=\"\">All locations</option>\n");
      out.write("                    <option value=\"on site\">On site</option>\n");
      out.write("                    <option value=\"remote\">Remote</option>\n");
      out.write("                    <option value=\"hybrid\">Hybrid</option>\n");
      out.write("                </select>\n");
      out.write("            </div>\n");
      out.write("            <div class=\"field\" style=\"margin-bottom: 0;\">\n");
      out.write("                <label for=\"filterType\">Job type</label>\n");
      out.write("                <select id=\"filterType\">\n");
      out.write("                    <option value=\"\">All types</option>\n");
      out.write("                    <option value=\"part-time\">Part-time</option>\n");
      out.write("                    <option value=\"internship\">Internship</option>\n");
      out.write("                    <option value=\"temporary\">Temporary</option>\n");
      out.write("                </select>\n");
      out.write("            </div>\n");
      out.write("            <button type=\"submit\" class=\"btn btn-primary\" style=\"height: 44px; padding: 0 22px;\">Search</button>\n");
      out.write("        </form>\n");
      out.write("\n");
      out.write("        <!-- Results Header -->\n");
      out.write("        <div style=\"display: flex; justify-content: space-between; align-items: center; margin-bottom: 14px;\">\n");
      out.write("            <h2 style=\"font-size: 1.05rem; color: var(--muted); font-weight: 600;\">\n");
      out.write("                Showing <span id=\"jobCount\">4</span> opportunities\n");
      out.write("            </h2>\n");
      out.write("            <button type=\"button\" onclick=\"resetFilters()\" class=\"btn btn-outline btn-sm\">Clear filters</button>\n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("        <!-- Job Listings -->\n");
      out.write("        <div id=\"jobsList\" style=\"display: flex; flex-direction: column; gap: 14px;\">\n");
      out.write("            <article class=\"card job-item\" data-title=\"library desk assistant northbridge\" data-location=\"on site\" data-type=\"part-time\" style=\"min-height: auto; flex-direction: row; align-items: center; justify-content: space-between; gap: 20px; flex-wrap: wrap;\">\n");
      out.write("                <div>\n");
      out.write("                    <div style=\"display: flex; align-items: center; gap: 10px; margin-bottom: 6px;\">\n");
      out.write("                        <h3 style=\"margin-bottom: 0;\">Library Desk Assistant</h3>\n");
      out.write("                        <span class=\"tag\">Part-time</span>\n");
      out.write("                    </div>\n");
      out.write("                    <div class=\"meta\" style=\"margin-bottom: 0;\">Northbridge &middot; On site &middot; Apply by Jan 15</div>\n");
      out.write("                </div>\n");
      out.write("                <div style=\"display: flex; align-items: center; gap: 16px;\">\n");
      out.write("                    <span style=\"font-weight: 700; font-size: 0.95rem;\">RM 10.00 / hr</span>\n");
      out.write("                    <a href=\"");
      out.print( ctx );
      out.write("/jobDetails.jsp?id=JOB-101\" class=\"btn btn-outline btn-sm\">View job &rarr;</a>\n");
      out.write("                </div>\n");
      out.write("            </article>\n");
      out.write("\n");
      out.write("            <article class=\"card job-item\" data-title=\"social media intern studio north\" data-location=\"remote\" data-type=\"internship\" style=\"min-height: auto; flex-direction: row; align-items: center; justify-content: space-between; gap: 20px; flex-wrap: wrap;\">\n");
      out.write("                <div>\n");
      out.write("                    <div style=\"display: flex; align-items: center; gap: 10px; margin-bottom: 6px;\">\n");
      out.write("                        <h3 style=\"margin-bottom: 0;\">Social Media Intern</h3>\n");
      out.write("                        <span class=\"tag\">Internship</span>\n");
      out.write("                    </div>\n");
      out.write("                    <div class=\"meta\" style=\"margin-bottom: 0;\">Studio North &middot; Remote &middot; Apply by Jan 20</div>\n");
      out.write("                </div>\n");
      out.write("                <div style=\"display: flex; align-items: center; gap: 16px;\">\n");
      out.write("                    <span style=\"font-weight: 700; font-size: 0.95rem;\">RM 1,000 / mo</span>\n");
      out.write("                    <a href=\"");
      out.print( ctx );
      out.write("/jobDetails.jsp?id=JOB-102\" class=\"btn btn-outline btn-sm\">View job &rarr;</a>\n");
      out.write("                </div>\n");
      out.write("            </article>\n");
      out.write("\n");
      out.write("            <article class=\"card job-item\" data-title=\"events crew member eventpro asia\" data-location=\"on site\" data-type=\"temporary\" style=\"min-height: auto; flex-direction: row; align-items: center; justify-content: space-between; gap: 20px; flex-wrap: wrap;\">\n");
      out.write("                <div>\n");
      out.write("                    <div style=\"display: flex; align-items: center; gap: 10px; margin-bottom: 6px;\">\n");
      out.write("                        <h3 style=\"margin-bottom: 0;\">Events Crew Member</h3>\n");
      out.write("                        <span class=\"tag\">Temporary</span>\n");
      out.write("                    </div>\n");
      out.write("                    <div class=\"meta\" style=\"margin-bottom: 0;\">EventPro Asia &middot; On site &middot; Apply by Jan 12</div>\n");
      out.write("                </div>\n");
      out.write("                <div style=\"display: flex; align-items: center; gap: 16px;\">\n");
      out.write("                    <span style=\"font-weight: 700; font-size: 0.95rem;\">RM 12.00 / hr</span>\n");
      out.write("                    <a href=\"");
      out.print( ctx );
      out.write("/jobDetails.jsp?id=JOB-103\" class=\"btn btn-outline btn-sm\">View job &rarr;</a>\n");
      out.write("                </div>\n");
      out.write("            </article>\n");
      out.write("\n");
      out.write("            <article class=\"card job-item\" data-title=\"junior web support techwave solutions\" data-location=\"hybrid\" data-type=\"part-time\" style=\"min-height: auto; flex-direction: row; align-items: center; justify-content: space-between; gap: 20px; flex-wrap: wrap;\">\n");
      out.write("                <div>\n");
      out.write("                    <div style=\"display: flex; align-items: center; gap: 10px; margin-bottom: 6px;\">\n");
      out.write("                        <h3 style=\"margin-bottom: 0;\">Junior Web Support</h3>\n");
      out.write("                        <span class=\"tag\">Part-time</span>\n");
      out.write("                    </div>\n");
      out.write("                    <div class=\"meta\" style=\"margin-bottom: 0;\">TechWave Solutions &middot; Hybrid &middot; Apply by Jan 28</div>\n");
      out.write("                </div>\n");
      out.write("                <div style=\"display: flex; align-items: center; gap: 16px;\">\n");
      out.write("                    <span style=\"font-weight: 700; font-size: 0.95rem;\">RM 15.00 / hr</span>\n");
      out.write("                    <a href=\"");
      out.print( ctx );
      out.write("/jobDetails.jsp?id=JOB-104\" class=\"btn btn-outline btn-sm\">View job &rarr;</a>\n");
      out.write("                </div>\n");
      out.write("            </article>\n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("        <div id=\"noResults\" style=\"display: none; text-align: center; padding: 48px 20px; background: var(--surface); border: 1px solid var(--line); border-radius: 16px; color: var(--muted);\">\n");
      out.write("            No matching jobs found. Try clearing your filters.\n");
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
      out.write("        function filterJobs(e) {\n");
      out.write("            if (e) e.preventDefault();\n");
      out.write("            const keyword = document.getElementById('searchKeyword').value.trim().toLowerCase();\n");
      out.write("            const location = document.getElementById('filterLocation').value.toLowerCase();\n");
      out.write("            const type = document.getElementById('filterType').value.toLowerCase();\n");
      out.write("\n");
      out.write("            const items = document.querySelectorAll('.job-item');\n");
      out.write("            let visible = 0;\n");
      out.write("\n");
      out.write("            items.forEach(item => {\n");
      out.write("                const matchTitle = !keyword || item.dataset.title.includes(keyword);\n");
      out.write("                const matchLoc = !location || item.dataset.location === location;\n");
      out.write("                const matchType = !type || item.dataset.type === type;\n");
      out.write("\n");
      out.write("                if (matchTitle && matchLoc && matchType) {\n");
      out.write("                    item.style.display = 'flex';\n");
      out.write("                    visible++;\n");
      out.write("                } else {\n");
      out.write("                    item.style.display = 'none';\n");
      out.write("                }\n");
      out.write("            });\n");
      out.write("\n");
      out.write("            document.getElementById('jobCount').textContent = visible;\n");
      out.write("            document.getElementById('noResults').style.display = visible === 0 ? 'block' : 'none';\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        function resetFilters() {\n");
      out.write("            document.getElementById('searchKeyword').value = '';\n");
      out.write("            document.getElementById('filterLocation').value = '';\n");
      out.write("            document.getElementById('filterType').value = '';\n");
      out.write("            filterJobs();\n");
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
