<%-- 
    Document   : applicants
    Created on : Dec 31, 2026, 10:30:59 AM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String ctx = request.getContextPath();
    String selectedJobId = request.getParameter("jobId");
    if (selectedJobId == null) {
        selectedJobId = "";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniHustle - Applicants</title>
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
                <a href="<%= ctx %>/postJob.jsp">Post a job</a>
                <a href="<%= ctx %>/applicants.jsp" class="active">Applicants</a>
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
            <a href="<%= ctx %>/postJob.jsp" class="side-link">Post a job</a>
            <a href="<%= ctx %>/applicants.jsp" class="side-link active">Applicants</a>
        </aside>

        <main>
            <div style="display: flex; justify-content: space-between; align-items: flex-start; gap: 16px; flex-wrap: wrap; margin-bottom: 22px;">
                <div>
                    <span class="eyebrow" style="margin-bottom: 6px;">Employer Workspace</span>
                    <h1 style="font-size: 1.85rem; letter-spacing: -0.02em;">Applicants</h1>
                    <p style="color: var(--muted); font-size: 0.94rem;">Review submitted applications, check availability, and update hiring statuses.</p>
                </div>
                <div style="min-width: 220px;">
                    <label for="jobFilter" style="display:block; font-size:0.78rem; color:var(--muted); font-weight:600; margin-bottom:4px;">Filter by listing</label>
                    <select id="jobFilter" onchange="filterByJob()" style="width:100%; padding:9px 12px; border:1px solid var(--line); border-radius:10px; background:var(--surface);">
                        <option value="" <%= selectedJobId.isEmpty() ? "selected" : "" %>>All listings</option>
                        <option value="JOB-101" <%= "JOB-101".equals(selectedJobId) ? "selected" : "" %>>JOB-101 &middot; Library Desk Assistant</option>
                        <option value="JOB-106" <%= "JOB-106".equals(selectedJobId) ? "selected" : "" %>>JOB-106 &middot; Campus Tutor (Java)</option>
                    </select>
                </div>
            </div>

            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Applicant</th>
                            <th>Job</th>
                            <th>Availability</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody id="applicantsBody">
                        <tr class="app-item" data-job="JOB-101">
                            <td>
                                <strong>Aina Sofea</strong><br>
                                <span style="color:var(--muted); font-size:0.84rem;">aina.sofea@example.com &middot; 012-3456789</span>
                            </td>
                            <td>Library Desk Assistant <span style="color:var(--muted); font-size:0.82rem;">(JOB-101)</span></td>
                            <td style="font-size:0.86rem;">Mon, Wed, Fri evenings</td>
                            <td><span class="tag status-badge">Submitted</span></td>
                            <td style="white-space:nowrap;">
                                <button type="button" class="btn btn-outline btn-sm" onclick="setStatus(this, 'Shortlisted', 'tag badge-warn')">Shortlist</button>
                                <button type="button" class="btn btn-primary btn-sm" onclick="setStatus(this, 'Accepted', 'tag badge-ok')">Accept</button>
                                <button type="button" class="btn btn-danger btn-sm" onclick="setStatus(this, 'Rejected', 'tag badge-bad')">Reject</button>
                            </td>
                        </tr>
                        <tr class="app-item" data-job="JOB-101">
                            <td>
                                <strong>Daniel Hakim</strong><br>
                                <span style="color:var(--muted); font-size:0.84rem;">daniel.h@example.com &middot; 019-8765432</span>
                            </td>
                            <td>Library Desk Assistant <span style="color:var(--muted); font-size:0.82rem;">(JOB-101)</span></td>
                            <td style="font-size:0.86rem;">Weekends &amp; Tue/Thu nights</td>
                            <td><span class="tag badge-warn status-badge">Shortlisted</span></td>
                            <td style="white-space:nowrap;">
                                <button type="button" class="btn btn-outline btn-sm" onclick="setStatus(this, 'Shortlisted', 'tag badge-warn')">Shortlist</button>
                                <button type="button" class="btn btn-primary btn-sm" onclick="setStatus(this, 'Accepted', 'tag badge-ok')">Accept</button>
                                <button type="button" class="btn btn-danger btn-sm" onclick="setStatus(this, 'Rejected', 'tag badge-bad')">Reject</button>
                            </td>
                        </tr>
                        <tr class="app-item" data-job="JOB-106">
                            <td>
                                <strong>Farah Nabila</strong><br>
                                <span style="color:var(--muted); font-size:0.84rem;">farah.n@example.com &middot; 013-2223344</span>
                            </td>
                            <td>Campus Tutor (Java) <span style="color:var(--muted); font-size:0.82rem;">(JOB-106)</span></td>
                            <td style="font-size:0.86rem;">Hybrid &middot; 12 hrs/week</td>
                            <td><span class="tag badge-ok status-badge">Accepted</span></td>
                            <td style="white-space:nowrap;">
                                <button type="button" class="btn btn-outline btn-sm" onclick="setStatus(this, 'Shortlisted', 'tag badge-warn')">Shortlist</button>
                                <button type="button" class="btn btn-primary btn-sm" onclick="setStatus(this, 'Accepted', 'tag badge-ok')">Accept</button>
                                <button type="button" class="btn btn-danger btn-sm" onclick="setStatus(this, 'Rejected', 'tag badge-bad')">Reject</button>
                            </td>
                        </tr>
                    </tbody>
                </table>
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

    <script>
        function filterByJob() {
            const job = document.getElementById('jobFilter').value;
            document.querySelectorAll('.app-item').forEach(row => {
                row.style.display = (!job || row.dataset.job === job) ? '' : 'none';
            });
        }

        function setStatus(btn, label, badgeClass) {
            const row = btn.closest('tr');
            const badge = row.querySelector('.status-badge');
            badge.textContent = label;
            badge.className = badgeClass + ' status-badge';
        }

        filterByJob();
    </script>
</body>
</html>
