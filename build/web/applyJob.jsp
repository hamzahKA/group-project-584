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

    if ("JOB-102".equals(jobId)) {
        title = "Social Media Intern";
        company = "Studio North";
        type = "Internship";
        location = "Remote";
        pay = "RM 1,000 / mo";
    } else if ("JOB-103".equals(jobId)) {
        title = "Events Crew Member";
        company = "EventPro Asia";
        type = "Temporary";
        location = "On site";
        pay = "RM 12.00 / hr";
    } else if ("JOB-104".equals(jobId)) {
        title = "Junior Web Support";
        company = "TechWave Solutions";
        type = "Part-time";
        location = "Hybrid";
        pay = "RM 15.00 / hr";
    }

    String submitted = request.getParameter("submitted");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniHustle - Apply for <%= title %></title>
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
                <a href="<%= ctx %>/myApplications.jsp">My applications</a>
            </nav>
            <div class="nav-actions">
                <a href="<%= ctx %>/login.jsp" class="btn btn-outline">Sign in</a>
                <a href="<%= ctx %>/register.jsp" class="btn btn-primary">Create account</a>
            </div>
        </div>
    </header>

    <main class="container" style="padding: 36px 24px 60px; flex: 1;">
        <div style="margin-bottom: 18px;">
            <a href="<%= ctx %>/jobDetails.jsp?id=<%= jobId %>" style="color: var(--brand); font-size: 0.9rem; font-weight: 600;">&larr; Back to job details</a>
        </div>

        <div style="margin-bottom: 24px;">
            <h1 style="font-size: 2rem; letter-spacing: -0.02em; margin-bottom: 4px;">Apply for a job</h1>
            <p style="color: var(--muted); font-size: 0.96rem;">Submit your details and availability for this listing.</p>
        </div>

        <% if ("1".equals(submitted)) { %>
            <div style="background: var(--ok-bg); color: var(--ok-ink); padding: 14px 16px; border-radius: 12px; margin-bottom: 22px; display: flex; justify-content: space-between; align-items: center; gap: 16px; flex-wrap: wrap;">
                <span>Application submitted for <strong><%= title %></strong> (<%= jobId %>).</span>
                <a href="<%= ctx %>/myApplications.jsp" class="btn btn-outline btn-sm">View my applications &rarr;</a>
            </div>
        <% } %>

        <div style="display: grid; grid-template-columns: 1.5fr 0.75fr; gap: 24px; align-items: start;">
            <form action="<%= ctx %>/applyJob.jsp" method="GET" class="card" style="min-height: auto; justify-content: flex-start;">
                <input type="hidden" name="id" value="<%= jobId %>">
                <input type="hidden" name="submitted" value="1">

                <h2 style="font-size: 1.15rem; margin-bottom: 16px;">Your details</h2>

                <div class="field">
                    <label for="applicantName">Full Name</label>
                    <input type="text" id="applicantName" name="applicantName" class="input" placeholder="e.g. Muhammad Akid" required>
                </div>

                <div class="field">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" class="input" placeholder="name@example.com" required>
                </div>

                <div class="field">
                    <label for="phone">Phone Number</label>
                    <input type="text" id="phone" name="phone" class="input" placeholder="e.g. 012-3456789" required>
                </div>

                <div class="field">
                    <label for="availability">Weekly Availability</label>
                    <input type="text" id="availability" name="availability" class="input" placeholder="e.g. Mon, Wed, Fri evenings (6 PM - 10 PM)" required>
                </div>

                <div class="field">
                    <label for="note">Short Note / Relevant Experience</label>
                    <textarea id="note" name="note" rows="4" placeholder="Briefly share why you are a good fit..."></textarea>
                </div>

                <div style="display: flex; gap: 12px; flex-wrap: wrap; margin-top: 6px;">
                    <button type="submit" class="btn btn-primary">Send application &rarr;</button>
                    <a href="<%= ctx %>/jobDetails.jsp?id=<%= jobId %>" class="btn btn-outline">Cancel</a>
                </div>
            </form>

            <aside class="card" style="min-height: auto; justify-content: flex-start; gap: 14px;">
                <span class="tag" style="width: fit-content;">Applying for</span>
                <div>
                    <h2 style="font-size: 1.15rem; margin-bottom: 4px;"><%= title %></h2>
                    <p style="color: var(--muted); font-size: 0.9rem;"><%= company %> &middot; <%= location %></p>
                </div>
                <div style="border-top: 1px solid #eef2f7; padding-top: 12px; display: flex; flex-direction: column; gap: 10px; font-size: 0.88rem;">
                    <div style="display: flex; justify-content: space-between;">
                        <span style="color: var(--muted);">Job ID</span>
                        <strong><%= jobId %></strong>
                    </div>
                    <div style="display: flex; justify-content: space-between;">
                        <span style="color: var(--muted);">Job type</span>
                        <strong><%= type %></strong>
                    </div>
                    <div style="display: flex; justify-content: space-between;">
                        <span style="color: var(--muted);">Compensation</span>
                        <strong><%= pay %></strong>
                    </div>
                </div>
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