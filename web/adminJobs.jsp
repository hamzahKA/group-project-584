<%-- 
    Document   : adminJobs
    Created on : Dec 31, 2026, 3:43:39 PM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniHustle - Job moderation</title>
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
                <a href="<%= ctx %>/adminDashboard.jsp">Dashboard</a>
                <a href="<%= ctx %>/adminJobs.jsp" class="active">Job moderation</a>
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
            <a href="<%= ctx %>/adminDashboard.jsp" class="side-link">Dashboard</a>
            <a href="<%= ctx %>/adminJobs.jsp" class="side-link active">Job moderation</a>
            <a href="<%= ctx %>/adminUsers.jsp" class="side-link">Users</a>
        </aside>

        <main>
            <div style="display: flex; justify-content: space-between; align-items: flex-start; gap: 16px; flex-wrap: wrap; margin-bottom: 22px;">
                <div>
                    <span class="eyebrow" style="margin-bottom: 6px;">Admin Console</span>
                    <h1 style="font-size: 1.85rem; letter-spacing: -0.02em;">Job moderation</h1>
                    <p style="color: var(--muted); font-size: 0.94rem;">Approve, reject, or remove employer job postings across the platform.</p>
                </div>
                <div style="display: flex; gap: 8px; flex-wrap: wrap;" id="modTabs">
                    <button type="button" class="btn btn-primary btn-sm" onclick="filterMod('all', this)">All</button>
                    <button type="button" class="btn btn-outline btn-sm" onclick="filterMod('pending', this)">Pending</button>
                    <button type="button" class="btn btn-outline btn-sm" onclick="filterMod('approved', this)">Approved</button>
                    <button type="button" class="btn btn-outline btn-sm" onclick="filterMod('rejected', this)">Rejected</button>
                </div>
            </div>

            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Job &amp; ID</th>
                            <th>Employer</th>
                            <th>Pay &amp; Mode</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody id="modJobsBody">
                        <tr class="mod-row" data-status="pending">
                            <td>
                                <strong>Evening Barista Helper</strong><br>
                                <span style="color: var(--muted); font-size: 0.84rem;">JOB-105 &middot; Part-time</span>
                            </td>
                            <td>Cafe BrewCorp</td>
                            <td style="font-size: 0.88rem;">RM 11.00 / hr &middot; On site</td>
                            <td><span class="tag badge-warn status-badge">Pending</span></td>
                            <td style="white-space: nowrap;">
                                <button type="button" class="btn btn-primary btn-sm" onclick="setModStatus(this, 'Approved', 'tag badge-ok', 'approved')">Approve</button>
                                <button type="button" class="btn btn-outline btn-sm" onclick="setModStatus(this, 'Rejected', 'tag badge-bad', 'rejected')">Reject</button>
                                <button type="button" class="btn btn-danger btn-sm" onclick="deleteModRow(this, 'JOB-105')">Delete</button>
                            </td>
                        </tr>
                        <tr class="mod-row" data-status="pending">
                            <td>
                                <strong>Weekend Inventory Clerk</strong><br>
                                <span style="color: var(--muted); font-size: 0.84rem;">JOB-107 &middot; Temporary</span>
                            </td>
                            <td>Metro Mart</td>
                            <td style="font-size: 0.88rem;">RM 12.50 / hr &middot; On site</td>
                            <td><span class="tag badge-warn status-badge">Pending</span></td>
                            <td style="white-space: nowrap;">
                                <button type="button" class="btn btn-primary btn-sm" onclick="setModStatus(this, 'Approved', 'tag badge-ok', 'approved')">Approve</button>
                                <button type="button" class="btn btn-outline btn-sm" onclick="setModStatus(this, 'Rejected', 'tag badge-bad', 'rejected')">Reject</button>
                                <button type="button" class="btn btn-danger btn-sm" onclick="deleteModRow(this, 'JOB-107')">Delete</button>
                            </td>
                        </tr>
                        <tr class="mod-row" data-status="approved">
                            <td>
                                <strong>Library Desk Assistant</strong><br>
                                <span style="color: var(--muted); font-size: 0.84rem;">JOB-101 &middot; Part-time</span>
                            </td>
                            <td>Northbridge</td>
                            <td style="font-size: 0.88rem;">RM 10.00 / hr &middot; On site</td>
                            <td><span class="tag badge-ok status-badge">Approved</span></td>
                            <td style="white-space: nowrap;">
                                <button type="button" class="btn btn-outline btn-sm" onclick="setModStatus(this, 'Rejected', 'tag badge-bad', 'rejected')">Reject</button>
                                <button type="button" class="btn btn-danger btn-sm" onclick="deleteModRow(this, 'JOB-101')">Delete</button>
                            </td>
                        </tr>
                        <tr class="mod-row" data-status="rejected">
                            <td>
                                <strong>Unverified Flyer Runner</strong><br>
                                <span style="color: var(--muted); font-size: 0.84rem;">JOB-108 &middot; Temporary</span>
                            </td>
                            <td>QuickPromo</td>
                            <td style="font-size: 0.88rem;">RM 8.00 / hr &middot; On site</td>
                            <td><span class="tag badge-bad status-badge">Rejected</span></td>
                            <td style="white-space: nowrap;">
                                <button type="button" class="btn btn-primary btn-sm" onclick="setModStatus(this, 'Approved', 'tag badge-ok', 'approved')">Approve</button>
                                <button type="button" class="btn btn-danger btn-sm" onclick="deleteModRow(this, 'JOB-108')">Delete</button>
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
        let currentTab = 'all';

        function applyFilter() {
            document.querySelectorAll('.mod-row').forEach(row => {
                row.style.display = (currentTab === 'all' || row.dataset.status === currentTab) ? '' : 'none';
            });
        }

        function filterMod(status, btn) {
            currentTab = status;
            document.querySelectorAll('#modTabs button').forEach(b => {
                b.classList.remove('btn-primary');
                b.classList.add('btn-outline');
            });
            btn.classList.remove('btn-outline');
            btn.classList.add('btn-primary');
            applyFilter();
        }

        function setModStatus(btn, label, badgeClass, status) {
            const row = btn.closest('tr');
            row.dataset.status = status;
            const badge = row.querySelector('.status-badge');
            badge.textContent = label;
            badge.className = badgeClass + ' status-badge';
            applyFilter();
        }

        function deleteModRow(btn, jobId) {
            if (!confirm('Permanently delete ' + jobId + '?')) {
                return;
            }
            btn.closest('tr').remove();
        }
    </script>
</body>
</html>
