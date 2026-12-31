<%-- 
    Document   : postJob
    Created on : Dec 31, 2026, 10:25:32 AM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String ctx = request.getContextPath();
    String editId = request.getParameter("edit");
    boolean isEdit = (editId != null && !editId.trim().isEmpty());

    String jobTitle = "";
    String jobType = "Part-time";
    String workMode = "On site";
    String payRate = "";
    String deadline = "";
    String description = "";

    if ("JOB-101".equals(editId)) {
        jobTitle = "Library Desk Assistant";
        jobType = "Part-time";
        workMode = "On site";
        payRate = "RM 10.00 / hr";
        deadline = "2026-01-15";
        description = "Support front-desk operations, assist visitors with borrowing and returning books, and keep reading areas tidy.";
    } else if ("JOB-105".equals(editId)) {
        jobTitle = "Evening Barista Helper";
        jobType = "Part-time";
        workMode = "On site";
        payRate = "RM 11.00 / hr";
        deadline = "2026-01-22";
        description = "Prep ingredients, restock cups and lids, and assist with closing shifts.";
    } else if ("JOB-106".equals(editId)) {
        jobTitle = "Campus Tutor (Java)";
        jobType = "Part-time";
        workMode = "Hybrid";
        payRate = "RM 18.00 / hr";
        deadline = "2026-01-30";
        description = "Help introductory programming learners debug OOP labs and review coursework concepts.";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniHustle - <%= isEdit ? "Edit job" : "Post a job" %></title>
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
                <a href="<%= ctx %>/employerDashboard.jsp">Dashboard</a>
                <a href="<%= ctx %>/postJob.jsp" class="active">Post a job</a>
                <a href="<%= ctx %>/applicants.jsp">Applicants</a>
            </nav>
            <div class="nav-actions">
                <a href="<%= ctx %>/login.jsp" class="btn btn-outline btn-sm">Sign out</a>
            </div>
        </div>
    </header>

    <div class="container app-shell">
        <aside class="sidebar">
            <div class="sidebar-label">Employer Portal</div>
            <a href="<%= ctx %>/employerDashboard.jsp" class="side-link">Dashboard</a>
            <a href="<%= ctx %>/postJob.jsp" class="side-link active">Post a job</a>
            <a href="<%= ctx %>/applicants.jsp" class="side-link">Applicants</a>
        </aside>

        <main>
            <div style="margin-bottom: 16px;">
                <a href="<%= ctx %>/employerDashboard.jsp" style="color: var(--brand); font-size: 0.9rem; font-weight: 600;">&larr; Back to dashboard</a>
            </div>

            <div style="margin-bottom: 22px;">
                <span class="eyebrow" style="margin-bottom: 6px;">Employer Workspace</span>
                <h1 style="font-size: 1.85rem; letter-spacing: -0.02em;"><%= isEdit ? "Edit job listing" : "Post a job" %></h1>
                <p style="color: var(--muted); font-size: 0.94rem;">
                    <%= isEdit ? "Update details for " + editId + " and resubmit for review." : "Fill in the role details. New listings are reviewed by an admin before going live." %>
                </p>
            </div>

            <form action="<%= ctx %>/employerDashboard.jsp" method="GET" class="card" style="min-height: auto; justify-content: flex-start; max-width: 780px;">
                <input type="hidden" name="created" value="1">
                <% if (isEdit) { %>
                    <input type="hidden" name="editId" value="<%= editId %>">
                <% } %>

                <div class="field">
                    <label for="jobTitle">Job Title</label>
                    <input type="text" id="jobTitle" name="jobTitle" class="input" value="<%= jobTitle %>" placeholder="e.g. Library Desk Assistant" required>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                    <div class="field">
                        <label for="jobType">Job Type</label>
                        <select id="jobType" name="jobType">
                            <option value="Part-time" <%= "Part-time".equals(jobType) ? "selected" : "" %>>Part-time</option>
                            <option value="Internship" <%= "Internship".equals(jobType) ? "selected" : "" %>>Internship</option>
                            <option value="Temporary" <%= "Temporary".equals(jobType) ? "selected" : "" %>>Temporary</option>
                        </select>
                    </div>

                    <div class="field">
                        <label for="workMode">Work Mode</label>
                        <select id="workMode" name="workMode">
                            <option value="On site" <%= "On site".equals(workMode) ? "selected" : "" %>>On site</option>
                            <option value="Remote" <%= "Remote".equals(workMode) ? "selected" : "" %>>Remote</option>
                            <option value="Hybrid" <%= "Hybrid".equals(workMode) ? "selected" : "" %>>Hybrid</option>
                        </select>
                    </div>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                    <div class="field">
                        <label for="payRate">Compensation</label>
                        <input type="text" id="payRate" name="payRate" class="input" value="<%= payRate %>" placeholder="e.g. RM 12.00 / hr" required>
                    </div>

                    <div class="field">
                        <label for="deadline">Application Deadline</label>
                        <input type="date" id="deadline" name="deadline" class="input" value="<%= deadline %>" required>
                    </div>
                </div>

                <div class="field">
                    <label for="description">Role Description &amp; Requirements</label>
                    <textarea id="description" name="description" rows="5" placeholder="Describe daily tasks, schedule expectations, and required skills..." required><%= description %></textarea>
                </div>

                <div style="display: flex; gap: 12px; flex-wrap: wrap; margin-top: 6px;">
                    <button type="submit" class="btn btn-primary"><%= isEdit ? "Save changes" : "Submit for approval" %> &rarr;</button>
                    <a href="<%= ctx %>/employerDashboard.jsp" class="btn btn-outline">Cancel</a>
                </div>
            </form>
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
