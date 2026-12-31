package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class jobDetails_jsp extends org.apache.jasper.runtime.HttpJspBase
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
    String jobId = request.getParameter("id");
    if (jobId == null || jobId.trim().isEmpty()) {
        jobId = "JOB-101";
    }

    String title = "Library Desk Assistant";
    String company = "Northbridge";
    String type = "Part-time";
    String location = "On site";
    String pay = "RM 10.00 / hr";
    String deadline = "Jan 15";
    String summary = "Support front-desk operations, assist visitors with borrowing and returning books, and help keep reading areas organized during evening and weekend shifts.";

    if ("JOB-102".equals(jobId)) {
        title = "Social Media Intern";
        company = "Studio North";
        type = "Internship";
        location = "Remote";
        pay = "RM 1,000 / mo";
        deadline = "Jan 20";
        summary = "Plan short-form campaign calendars, draft copy for social channels, and track engagement metrics alongside the marketing team.";
    } else if ("JOB-103".equals(jobId)) {
        title = "Events Crew Member";
        company = "EventPro Asia";
        type = "Temporary";
        location = "On site";
        pay = "RM 12.00 / hr";
        deadline = "Jan 12";
        summary = "Assist with registration booths, crowd flow, equipment staging, and pack-down during scheduled community and campus events.";
    } else if ("JOB-104".equals(jobId)) {
        title = "Junior Web Support";
        company = "TechWave Solutions";
        type = "Part-time";
        location = "Hybrid";
        pay = "RM 15.00 / hr";
        deadline = "Jan 28";
        summary = "Triage incoming support tickets, reproduce UI bugs, and document fixes for client-facing web portals.";
    }

      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\">\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n");
      out.write("    <title>UniHustle - ");
      out.print( title );
      out.write("</title>\n");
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
      out.write("    <main class=\"container\" style=\"padding: 36px 24px 60px; flex: 1;\">\n");
      out.write("        <div style=\"margin-bottom: 18px;\">\n");
      out.write("            <a href=\"");
      out.print( ctx );
      out.write("/jobs.jsp\" style=\"color: var(--brand); font-size: 0.9rem; font-weight: 600;\">&larr; Back to all jobs</a>\n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("        <div style=\"display: flex; justify-content: space-between; align-items: flex-start; gap: 20px; flex-wrap: wrap; margin-bottom: 24px;\">\n");
      out.write("            <div>\n");
      out.write("                <span class=\"tag\" style=\"margin-bottom: 10px;\">");
      out.print( type );
      out.write("</span>\n");
      out.write("                <h1 style=\"font-size: 2rem; letter-spacing: -0.02em; margin-bottom: 4px;\">");
      out.print( title );
      out.write("</h1>\n");
      out.write("                <p style=\"color: var(--muted); font-size: 0.96rem;\">");
      out.print( company );
      out.write(" &middot; ");
      out.print( location );
      out.write(" &middot; ID: ");
      out.print( jobId );
      out.write("</p>\n");
      out.write("            </div>\n");
      out.write("            <a href=\"");
      out.print( ctx );
      out.write("/applyJob.jsp?id=");
      out.print( jobId );
      out.write("\" class=\"btn btn-primary\">Apply for this job &rarr;</a>\n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("        <div style=\"display: grid; grid-template-columns: 1.5fr 0.75fr; gap: 24px; align-items: start;\">\n");
      out.write("            <section class=\"card\" style=\"min-height: auto; justify-content: flex-start; gap: 20px;\">\n");
      out.write("                <div>\n");
      out.write("                    <h2 style=\"font-size: 1.15rem; margin-bottom: 8px;\">About the role</h2>\n");
      out.write("                    <p style=\"color: var(--muted); font-size: 0.95rem;\">");
      out.print( summary );
      out.write("</p>\n");
      out.write("                </div>\n");
      out.write("\n");
      out.write("                <div>\n");
      out.write("                    <h2 style=\"font-size: 1.15rem; margin-bottom: 8px;\">What you'll do</h2>\n");
      out.write("                    <ul style=\"color: var(--muted); font-size: 0.94rem; padding-left: 20px; display: flex; flex-direction: column; gap: 6px;\">\n");
      out.write("                        <li>Greet visitors and answer routine inquiries clearly and politely.</li>\n");
      out.write("                        <li>Maintain accurate daily logs and escalate issues to the shift supervisor.</li>\n");
      out.write("                        <li>Follow workplace safety, punctuality, and communication standards.</li>\n");
      out.write("                    </ul>\n");
      out.write("                </div>\n");
      out.write("\n");
      out.write("                <div>\n");
      out.write("                    <h2 style=\"font-size: 1.15rem; margin-bottom: 8px;\">What we're looking for</h2>\n");
      out.write("                    <ul style=\"color: var(--muted); font-size: 0.94rem; padding-left: 20px; display: flex; flex-direction: column; gap: 6px;\">\n");
      out.write("                        <li>Reliable weekly availability matching the listed shift schedule.</li>\n");
      out.write("                        <li>Basic computer literacy and comfort with standard office tools.</li>\n");
      out.write("                        <li>Strong attention to detail and teamwork.</li>\n");
      out.write("                    </ul>\n");
      out.write("                </div>\n");
      out.write("            </section>\n");
      out.write("\n");
      out.write("            <aside class=\"card\" style=\"min-height: auto; justify-content: flex-start; gap: 16px;\">\n");
      out.write("                <h2 style=\"font-size: 1.05rem;\">Job at a glance</h2>\n");
      out.write("                <div style=\"display: flex; flex-direction: column; gap: 12px; font-size: 0.9rem;\">\n");
      out.write("                    <div style=\"display: flex; justify-content: space-between; border-bottom: 1px solid #eef2f7; padding-bottom: 10px;\">\n");
      out.write("                        <span style=\"color: var(--muted);\">Compensation</span>\n");
      out.write("                        <strong>");
      out.print( pay );
      out.write("</strong>\n");
      out.write("                    </div>\n");
      out.write("                    <div style=\"display: flex; justify-content: space-between; border-bottom: 1px solid #eef2f7; padding-bottom: 10px;\">\n");
      out.write("                        <span style=\"color: var(--muted);\">Work mode</span>\n");
      out.write("                        <strong>");
      out.print( location );
      out.write("</strong>\n");
      out.write("                    </div>\n");
      out.write("                    <div style=\"display: flex; justify-content: space-between; border-bottom: 1px solid #eef2f7; padding-bottom: 10px;\">\n");
      out.write("                        <span style=\"color: var(--muted);\">Job type</span>\n");
      out.write("                        <strong>");
      out.print( type );
      out.write("</strong>\n");
      out.write("                    </div>\n");
      out.write("                    <div style=\"display: flex; justify-content: space-between;\">\n");
      out.write("                        <span style=\"color: var(--muted);\">Apply by</span>\n");
      out.write("                        <strong>");
      out.print( deadline );
      out.write("</strong>\n");
      out.write("                    </div>\n");
      out.write("                </div>\n");
      out.write("                <a href=\"");
      out.print( ctx );
      out.write("/applyJob.jsp?id=");
      out.print( jobId );
      out.write("\" class=\"btn btn-primary\" style=\"width: 100%; margin-top: 6px;\">Apply now</a>\n");
      out.write("            </aside>\n");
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
