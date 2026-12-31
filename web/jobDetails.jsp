<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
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
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniHustle - <%= title %></title>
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
                <a href="<%= ctx %>/jobs.jsp" class="active">Find jobs</a>
                <a href="<%= ctx %>/postJob.jsp">For employers</a>
            </nav>
            <div class="nav-actions">
                <a href="<%= ctx %>/login.jsp" class="btn btn-outline">Sign in</a>
                <a href="<%= ctx %>/register.jsp" class="btn btn-primary">Create account</a>
            </div>
        </div>
    </header>

    <main class="container" style="padding: 36px 24px 60px; flex: 1;">
        <div style="margin-bottom: 18px;">
            <a href="<%= ctx %>/jobs.jsp" style="color: var(--brand); font-size: 0.9rem; font-weight: 600;">&larr; Back to all jobs</a>
        </div>

        <div style="display: flex; justify-content: space-between; align-items: flex-start; gap: 20px; flex-wrap: wrap; margin-bottom: 24px;">
            <div>
                <span class="tag" style="margin-bottom: 10px;"><%= type %></span>
                <h1 style="font-size: 2rem; letter-spacing: -0.02em; margin-bottom: 4px;"><%= title %></h1>
                <p style="color: var(--muted); font-size: 0.96rem;"><%= company %> &middot; <%= location %> &middot; ID: <%= jobId %></p>
            </div>
            <a href="<%= ctx %>/applyJob.jsp?id=<%= jobId %>" class="btn btn-primary">Apply for this job &rarr;</a>
        </div>

        <div style="display: grid; grid-template-columns: 1.5fr 0.75fr; gap: 24px; align-items: start;">
            <section class="card" style="min-height: auto; justify-content: flex-start; gap: 20px;">
                <div>
                    <h2 style="font-size: 1.15rem; margin-bottom: 8px;">About the role</h2>
                    <p style="color: var(--muted); font-size: 0.95rem;"><%= summary %></p>
                </div>

                <div>
                    <h2 style="font-size: 1.15rem; margin-bottom: 8px;">What you'll do</h2>
                    <ul style="color: var(--muted); font-size: 0.94rem; padding-left: 20px; display: flex; flex-direction: column; gap: 6px;">
                        <li>Greet visitors and answer routine inquiries clearly and politely.</li>
                        <li>Maintain accurate daily logs and escalate issues to the shift supervisor.</li>
                        <li>Follow workplace safety, punctuality, and communication standards.</li>
                    </ul>
                </div>

                <div>
                    <h2 style="font-size: 1.15rem; margin-bottom: 8px;">What we're looking for</h2>
                    <ul style="color: var(--muted); font-size: 0.94rem; padding-left: 20px; display: flex; flex-direction: column; gap: 6px;">
                        <li>Reliable weekly availability matching the listed shift schedule.</li>
                        <li>Basic computer literacy and comfort with standard office tools.</li>
                        <li>Strong attention to detail and teamwork.</li>
                    </ul>
                </div>
            </section>

            <aside class="card" style="min-height: auto; justify-content: flex-start; gap: 16px;">
                <h2 style="font-size: 1.05rem;">Job at a glance</h2>
                <div style="display: flex; flex-direction: column; gap: 12px; font-size: 0.9rem;">
                    <div style="display: flex; justify-content: space-between; border-bottom: 1px solid #eef2f7; padding-bottom: 10px;">
                        <span style="color: var(--muted);">Compensation</span>
                        <strong><%= pay %></strong>
                    </div>
                    <div style="display: flex; justify-content: space-between; border-bottom: 1px solid #eef2f7; padding-bottom: 10px;">
                        <span style="color: var(--muted);">Work mode</span>
                        <strong><%= location %></strong>
                    </div>
                    <div style="display: flex; justify-content: space-between; border-bottom: 1px solid #eef2f7; padding-bottom: 10px;">
                        <span style="color: var(--muted);">Job type</span>
                        <strong><%= type %></strong>
                    </div>
                    <div style="display: flex; justify-content: space-between;">
                        <span style="color: var(--muted);">Apply by</span>
                        <strong><%= deadline %></strong>
                    </div>
                </div>
                <a href="<%= ctx %>/applyJob.jsp?id=<%= jobId %>" class="btn btn-primary" style="width: 100%; margin-top: 6px;">Apply now</a>
            </aside>
        </div>
    </main>

    <footer class="site-footer">
        <div class="container footer-inner">
            <span class="brand" style="font-size:1.05rem;">unihustle</span>
            <span>Flexible jobs, made simpler.</span>
            <span>&copy; 2026 UniHustle</span>
        </div>
    </footer>
</body>
</html>