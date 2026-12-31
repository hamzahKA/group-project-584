<%-- 
    Document   : applicationDetails
    Created on : Dec 31, 2026, 10:22:32 AM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String ctx = request.getContextPath();
    String appId = request.getParameter("id");
    if (appId == null || appId.trim().isEmpty()) {
        appId = "APP-501";
    }

    String jobId = "JOB-101";
    String role = "Library Desk Assistant";
    String company = "Northbridge";
    String submittedDate = "Jan 06, 2026";
    String statusLabel = "Submitted";
    String badgeClass = "tag";
    String availability = "Mon, Wed, Fri evenings (6 PM - 10 PM)";
    String note = "Comfortable assisting visitors at the front desk and organizing shelves.";

    if ("APP-502".equals(appId)) {
        jobId = "JOB-102";
        role = "Social Media Intern";
        company = "Studio North";
        submittedDate = "Jan 04, 2026";
        statusLabel = "In review";
        badgeClass = "tag badge-warn";
        availability = "Flexible remote hours (20 hrs/week)";
        note = "Experienced drafting short-form posts and tracking weekly engagement.";
    } else if ("APP-503".equals(appId)) {
        jobId = "JOB-103";
        role = "Events Crew Member";
        company = "EventPro Asia";
        submittedDate = "Jan 02, 2026";
        statusLabel = "Shortlisted";
        badgeClass = "tag badge-ok";
        availability = "Weekends and public holidays";
        note = "Available for registration desk shifts and venue setup.";
    }

    boolean withdrawn = "1".equals(request.getParameter("withdrawn"));
    if (withdrawn) {
        statusLabel = "Withdrawn";
        badgeClass = "tag badge-bad";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniHustle - <%= appId %></title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>
    <header class="site-header">
        <div class="container nav-inner">
            <a href="<%= ctx %>/index.jsp" class="brand">
                <svg width="26" height="26" viewBox="0 0 28 28" fill="none" aria-hidden="true">
                    <rect width="28" height="28" rx="8" fill="#1d4ed8"/>
                    <path d="M8 17L13 11L16 14L20 9" stroke="#ffffff" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"/>
                    <circle cx="20" cy="9" r="2.5" fill="#f97316"/>
                </svg>
                <span>unihustle</span>
            </a>
            <nav class="nav-links">
                <a href="<%= ctx %>/jobs.jsp">Find jobs</a>
                <a href="<%= ctx %>/myApplications.jsp" class="active">My applications</a>
            </nav>
            <div class="nav-actions">
                <a href="<%= ctx %>/login.jsp" class="btn btn-outline btn-sm">Sign out</a>
            </div>
        </div>
    </header>

    <div class="container app-shell">
        <aside class="sidebar">
            <div class="sidebar-label">Employee Portal</div>
            <a href="<%= ctx %>/jobs.jsp" class="side-link">Find jobs</a>
            <a href="<%= ctx %>/myApplications.jsp" class="side-link active">My applications</a>
        </aside>

        <main>
            <div style="margin-bottom: 16px;">
                <a href="<%= ctx %>/myApplications.jsp" style="color: var(--brand); font-size: 0.9rem; font-weight: 600;">&larr; Back to my applications</a>
            </div>

            <div style="display: flex; justify-content: space-between; align-items: flex-start; gap: 16px; flex-wrap: wrap; margin-bottom: 22px;">
                <div>
                    <span class="<%= badgeClass %>" style="margin-bottom: 8px;"><%= statusLabel %></span>
                    <h1 style="font-size: 1.85rem; letter-spacing: -0.02em;"><%= role %></h1>
                    <p style="color: var(--muted); font-size: 0.94rem;"><%= company %> &middot; Application ID: <%= appId %></p>
                </div>
                <div style="display: flex; gap: 10px; flex-wrap: wrap;">
                    <a href="<%= ctx %>/jobDetails.jsp?id=<%= jobId %>" class="btn btn-outline btn-sm">View job listing</a>
                    <% if (!withdrawn) { %>
                        <form action="<%= ctx %>/applicationDetails.jsp" method="GET" onsubmit="return confirm('Withdraw application <%= appId %>?');" style="display:inline;">
                            <input type="hidden" name="id" value="<%= appId %>">
                            <input type="hidden" name="withdrawn" value="1">
                            <button type="submit" class="btn btn-danger btn-sm">Withdraw application</button>
                        </form>
                    <% } %>
                </div>
            </div>

            <div style="display: grid; grid-template-columns: 1.4fr 0.8fr; gap: 22px; align-items: start;">
                <section class="card" style="min-height: auto; justify-content: flex-start; gap: 18px;">
                    <div>
                        <h2 style="font-size: 1.1rem; margin-bottom: 6px;">Submitted availability</h2>
                        <p style="color: var(--muted); font-size: 0.94rem;"><%= availability %></p>
                    </div>
                    <div>
                        <h2 style="font-size: 1.1rem; margin-bottom: 6px;">Applicant note</h2>
                        <p style="color: var(--muted); font-size: 0.94rem;"><%= note %></p>
                    </div>
                </section>

                <aside class="card" style="min-height: auto; justify-content: flex-start; gap: 12px; font-size: 0.9rem;">
                    <h2 style="font-size: 1.05rem;">Summary</h2>
                    <div style="display: flex; justify-content: space-between; border-bottom: 1px solid #eef2f7; padding-bottom: 8px;">
                        <span style="color: var(--muted);">Application ID</span>
                        <strong><%= appId %></strong>
                    </div>
                    <div style="display: flex; justify-content: space-between; border-bottom: 1px solid #eef2f7; padding-bottom: 8px;">
                        <span style="color: var(--muted);">Submitted</span>
                        <strong><%= submittedDate %></strong>
                    </div>
                    <div style="display: flex; justify-content: space-between;">
                        <span style="color: var(--muted);">Current status</span>
                        <strong><%= statusLabel %></strong>
                    </div>
                </aside>
            </div>
        </main>
    </div>

    <footer class="site-footer">
        <div class="container footer-inner">
            <span class="brand" style="font-size:1.05rem;">unihustle</span>
            <span>Flexible jobs, made simpler.</span>
            <span>&copy; 2026 UniHustle</span>
        </div>
    </footer>
</body>
</html>