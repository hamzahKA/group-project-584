<%-- 
    Document   : adminDashboard
    Created on : Dec 31, 2026, 3:42:43 PM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniHustle - Admin dashboard</title>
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
                <a href="<%= ctx %>/adminDashboard.jsp" class="active">Dashboard</a>
                <a href="<%= ctx %>/adminJobs.jsp">Job moderation</a>
                <a href="<%= ctx %>/adminUsers.jsp">Users</a>
            </nav>
            <div class="nav-actions">
                <a href="<%= ctx %>/login.jsp" class="btn btn-outline btn-sm">Sign out</a>
            </div>
        </div>
    </header>

    <div class="container app-shell">
        <aside class="sidebar">
            <div class="sidebar-label">Admin Portal</div>
            <a href="<%= ctx %>/adminDashboard.jsp" class="side-link active">Dashboard</a>
            <a href="<%= ctx %>/adminJobs.jsp" class="side-link">Job moderation</a>
            <a href="<%= ctx %>/adminUsers.jsp" class="side-link">Users</a>
        </aside>

        <main>
            <div style="display: flex; justify-content: space-between; align-items: flex-start; gap: 16px; flex-wrap: wrap; margin-bottom: 22px;">
                <div>
                    <span class="eyebrow" style="margin-bottom: 6px;">Admin Console</span>
                    <h1 style="font-size: 1.85rem; letter-spacing: -0.02em;">Dashboard</h1>
                    <p style="color: var(--muted); font-size: 0.94rem;">Review pending employer listings, monitor platform activity, and manage accounts.</p>
                </div>
                <a href="<%= ctx %>/adminJobs.jsp" class="btn btn-outline">Full moderation queue &rarr;</a>
            </div>

            <!-- KPIs -->
            <div class="cards-3" style="margin-bottom: 24px;">
                <div class="card" style="min-height: auto; justify-content: flex-start;">
                    <span style="font-size: 0.78rem; color: var(--muted); font-weight: 600;">Pending jobs</span>
                    <strong id="kpiPendingJobs" style="font-size: 1.9rem; margin-top: 6px; color: var(--warn-ink);">02</strong>
                </div>
                <div class="card" style="min-height: auto; justify-content: flex-start;">
                    <span style="font-size: 0.78rem; color: var(--muted); font-weight: 600;">Published jobs</span>
                    <strong id="kpiApprovedJobs" style="font-size: 1.9rem; margin-top: 6px; color: var(--ok-ink);">12</strong>
                </div>
                <div class="card" style="min-height: auto; justify-content: flex-start;">
                    <span style="font-size: 0.78rem; color: var(--muted); font-weight: 600;">Active users</span>
                    <strong style="font-size: 1.9rem; margin-top: 6px; color: var(--brand);">48</strong>
                </div>
            </div>

            <!-- Pending Approvals -->
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Job Title</th>
                            <th>Employer</th>
                            <th>Submitted</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody id="adminQueueBody">
                        <tr data-state="pending">
                            <td>
                                <strong>Evening Barista Helper</strong><br>
                                <span style="color: var(--muted); font-size: 0.84rem;">JOB-105 &middot; Part-time &middot; On site</span>
                            </td>
                            <td>Cafe BrewCorp</td>
                            <td>Jan 07, 2026</td>
                            <td><span class="tag badge-warn status-badge">Pending</span></td>
                            <td style="white-space: nowrap;">
                                <button type="button" class="btn btn-primary btn-sm" onclick="moderateRow(this, 'Approved', 'tag badge-ok', 'approved')">Approve</button>
                                <button type="button" class="btn btn-danger btn-sm" onclick="moderateRow(this, 'Rejected', 'tag badge-bad', 'rejected')">Reject</button>
                            </td>
                        </tr>
                        <tr data-state="pending">
                            <td>
                                <strong>Weekend Inventory Clerk</strong><br>
                                <span style="color: var(--muted); font-size: 0.84rem;">JOB-107 &middot; Temporary &middot; On site</span>
                            </td>
                            <td>Metro Mart</td>
                            <td>Jan 07, 2026</td>
                            <td><span class="tag badge-warn status-badge">Pending</span></td>
                            <td style="white-space: nowrap;">
                                <button type="button" class="btn btn-primary btn-sm" onclick="moderateRow(this, 'Approved', 'tag badge-ok', 'approved')">Approve</button>
                                <button type="button" class="btn btn-danger btn-sm" onclick="moderateRow(this, 'Rejected', 'tag badge-bad', 'rejected')">Reject</button>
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
        let approvedCount = 12;

        function moderateRow(btn, label, badgeClass, nextState) {
            const row = btn.closest('tr');
            const prevState = row.dataset.state;
            const badge = row.querySelector('.status-badge');

            if (prevState !== 'approved' && nextState === 'approved') {
                approvedCount++;
            } else if (prevState === 'approved' && nextState !== 'approved') {
                approvedCount--;
            }

            row.dataset.state = nextState;
            badge.textContent = label;
            badge.className = badgeClass + ' status-badge';

            const pendingLeft = document.querySelectorAll('#adminQueueBody tr[data-state="pending"]').length;
            document.getElementById('kpiPendingJobs').textContent = String(pendingLeft).padStart(2, '0');
            document.getElementById('kpiApprovedJobs').textContent = String(approvedCount).padStart(2, '0');
        }
    </script>
</body>
</html>
