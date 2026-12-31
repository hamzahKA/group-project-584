<%-- 
    Document   : employerDashboard
    Created on : Dec 31, 2026, 10:24:34 AM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String ctx = request.getContextPath();
    boolean created = "1".equals(request.getParameter("created"));
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniHustle - Employer dashboard</title>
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
                <a href="<%= ctx %>/employerDashboard.jsp" class="active">Dashboard</a>
                <a href="<%= ctx %>/postJob.jsp">Post a job</a>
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
            <a href="<%= ctx %>/employerDashboard.jsp" class="side-link active">Dashboard</a>
            <a href="<%= ctx %>/postJob.jsp" class="side-link">Post a job</a>
            <a href="<%= ctx %>/applicants.jsp" class="side-link">Applicants</a>
        </aside>

        <main>
            <div style="display: flex; justify-content: space-between; align-items: flex-start; gap: 16px; flex-wrap: wrap; margin-bottom: 22px;">
                <div>
                    <span class="eyebrow" style="margin-bottom: 6px;">Employer Workspace</span>
                    <h1 style="font-size: 1.85rem; letter-spacing: -0.02em;">Dashboard</h1>
                    <p style="color: var(--muted); font-size: 0.94rem;">Manage your job listings, review applicants, and track approvals.</p>
                </div>
                <a href="<%= ctx %>/postJob.jsp" class="btn btn-primary">+ Post a job</a>
            </div>

            <% if (created) { %>
                <div style="background: var(--ok-bg); color: var(--ok-ink); padding: 12px 16px; border-radius: 12px; margin-bottom: 20px; font-size: 0.9rem;">
                    Job listing submitted for admin approval.
                </div>
            <% } %>

            <!-- KPIs -->
            <div class="cards-3" style="margin-bottom: 24px;">
                <div class="card" style="min-height: auto; justify-content: flex-start;">
                    <span style="font-size: 0.78rem; color: var(--muted); font-weight: 600;">Active listings</span>
                    <strong id="kpiActive" style="font-size: 1.9rem; margin-top: 6px;">02</strong>
                </div>
                <div class="card" style="min-height: auto; justify-content: flex-start;">
                    <span style="font-size: 0.78rem; color: var(--muted); font-weight: 600;">Pending approval</span>
                    <strong id="kpiPending" style="font-size: 1.9rem; margin-top: 6px; color: var(--warn-ink);">01</strong>
                </div>
                <div class="card" style="min-height: auto; justify-content: flex-start;">
                    <span style="font-size: 0.78rem; color: var(--muted); font-weight: 600;">Total applicants</span>
                    <strong style="font-size: 1.9rem; margin-top: 6px; color: var(--brand);">14</strong>
                </div>
            </div>

            <!-- Listings Table -->
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Job Title</th>
                            <th>Job ID</th>
                            <th>Type &amp; Mode</th>
                            <th>Applicants</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody id="employerJobsBody">
                        <tr data-status="active">
                            <td><strong>Library Desk Assistant</strong></td>
                            <td>JOB-101</td>
                            <td>Part-time &middot; On site</td>
                            <td><a href="<%= ctx %>/applicants.jsp?jobId=JOB-101" style="color: var(--brand); font-weight: 700;">08 applicants</a></td>
                            <td><span class="tag badge-ok">Approved</span></td>
                            <td style="white-space: nowrap;">
                                <a href="<%= ctx %>/postJob.jsp?edit=JOB-101" class="btn btn-outline btn-sm">Edit</a>
                                <button type="button" class="btn btn-danger btn-sm" onclick="deleteJobRow(this, 'JOB-101')">Delete</button>
                            </td>
                        </tr>
                        <tr data-status="pending">
                            <td><strong>Evening Barista Helper</strong></td>
                            <td>JOB-105</td>
                            <td>Part-time &middot; On site</td>
                            <td><a href="<%= ctx %>/applicants.jsp?jobId=JOB-105" style="color: var(--brand); font-weight: 700;">00 applicants</a></td>
                            <td><span class="tag badge-warn">Pending</span></td>
                            <td style="white-space: nowrap;">
                                <a href="<%= ctx %>/postJob.jsp?edit=JOB-105" class="btn btn-outline btn-sm">Edit</a>
                                <button type="button" class="btn btn-danger btn-sm" onclick="deleteJobRow(this, 'JOB-105')">Delete</button>
                            </td>
                        </tr>
                        <tr data-status="active">
                            <td><strong>Campus Tutor (Java)</strong></td>
                            <td>JOB-106</td>
                            <td>Hybrid &middot; Part-time</td>
                            <td><a href="<%= ctx %>/applicants.jsp?jobId=JOB-106" style="color: var(--brand); font-weight: 700;">06 applicants</a></td>
                            <td><span class="tag badge-ok">Approved</span></td>
                            <td style="white-space: nowrap;">
                                <a href="<%= ctx %>/postJob.jsp?edit=JOB-106" class="btn btn-outline btn-sm">Edit</a>
                                <button type="button" class="btn btn-danger btn-sm" onclick="deleteJobRow(this, 'JOB-106')">Delete</button>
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
        function deleteJobRow(btn, jobId) {
            if (!confirm('Delete listing ' + jobId + '? This cannot be undone.')) {
                return;
            }
            const row = btn.closest('tr');
            const status = row.dataset.status;
            row.remove();

            const activeRows = document.querySelectorAll('#employerJobsBody tr[data-status="active"]').length;
            const pendingRows = document.querySelectorAll('#employerJobsBody tr[data-status="pending"]').length;

            document.getElementById('kpiActive').textContent = String(activeRows).padStart(2, '0');
            document.getElementById('kpiPending').textContent = String(pendingRows).padStart(2, '0');
        }
    </script>
</body>
</html>