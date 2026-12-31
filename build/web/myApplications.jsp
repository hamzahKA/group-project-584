<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniHustle - My applications</title>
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
            <div style="display: flex; justify-content: space-between; align-items: flex-start; gap: 16px; flex-wrap: wrap; margin-bottom: 22px;">
                <div>
                    <span class="eyebrow" style="margin-bottom: 6px;">Employee Tracker</span>
                    <h1 style="font-size: 1.85rem; letter-spacing: -0.02em;">My applications</h1>
                    <p style="color: var(--muted); font-size: 0.94rem;">Track status updates for roles you have applied to.</p>
                </div>
                <a href="<%= ctx %>/jobs.jsp" class="btn btn-primary">Browse more jobs &rarr;</a>
            </div>

            <!-- Stats -->
            <div class="cards-3" style="margin-bottom: 22px;">
                <div class="card" style="min-height: auto; justify-content: flex-start;">
                    <span style="font-size: 0.78rem; color: var(--muted); font-weight: 600;">Total submitted</span>
                    <strong style="font-size: 1.9rem; margin-top: 6px;">03</strong>
                </div>
                <div class="card" style="min-height: auto; justify-content: flex-start;">
                    <span style="font-size: 0.78rem; color: var(--muted); font-weight: 600;">In review</span>
                    <strong style="font-size: 1.9rem; margin-top: 6px; color: var(--warn-ink);">01</strong>
                </div>
                <div class="card" style="min-height: auto; justify-content: flex-start;">
                    <span style="font-size: 0.78rem; color: var(--muted); font-weight: 600;">Shortlisted / Accepted</span>
                    <strong style="font-size: 1.9rem; margin-top: 6px; color: var(--ok-ink);">01</strong>
                </div>
            </div>

            <!-- Filter Tabs -->
            <div style="display: flex; gap: 8px; flex-wrap: wrap; margin-bottom: 14px;" id="statusTabs">
                <button type="button" class="btn btn-primary btn-sm" onclick="filterApps('all', this)">All (3)</button>
                <button type="button" class="btn btn-outline btn-sm" onclick="filterApps('submitted', this)">Submitted</button>
                <button type="button" class="btn btn-outline btn-sm" onclick="filterApps('review', this)">In review</button>
                <button type="button" class="btn btn-outline btn-sm" onclick="filterApps('accepted', this)">Accepted</button>
            </div>

            <!-- Applications Table -->
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Role &amp; Organization</th>
                            <th>App ID</th>
                            <th>Submitted</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody id="appsBody">
                        <tr class="app-row" data-status="submitted">
                            <td>
                                <strong>Library Desk Assistant</strong><br>
                                <span style="color: var(--muted); font-size: 0.84rem;">Northbridge &middot; Part-time</span>
                            </td>
                            <td>APP-501</td>
                            <td>Jan 06, 2026</td>
                            <td><span class="tag">Submitted</span></td>
                            <td><a href="<%= ctx %>/applicationDetails.jsp?id=APP-501" class="btn btn-outline btn-sm">View details</a></td>
                        </tr>
                        <tr class="app-row" data-status="review">
                            <td>
                                <strong>Social Media Intern</strong><br>
                                <span style="color: var(--muted); font-size: 0.84rem;">Studio North &middot; Internship</span>
                            </td>
                            <td>APP-502</td>
                            <td>Jan 04, 2026</td>
                            <td><span class="tag badge-warn">In review</span></td>
                            <td><a href="<%= ctx %>/applicationDetails.jsp?id=APP-502" class="btn btn-outline btn-sm">View details</a></td>
                        </tr>
                        <tr class="app-row" data-status="accepted">
                            <td>
                                <strong>Events Crew Member</strong><br>
                                <span style="color: var(--muted); font-size: 0.84rem;">EventPro Asia &middot; Temporary</span>
                            </td>
                            <td>APP-503</td>
                            <td>Jan 02, 2026</td>
                            <td><span class="tag badge-ok">Shortlisted</span></td>
                            <td><a href="<%= ctx %>/applicationDetails.jsp?id=APP-503" class="btn btn-outline btn-sm">View details</a></td>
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
        function filterApps(status, btn) {
            document.querySelectorAll('#statusTabs button').forEach(b => {
                b.classList.remove('btn-primary');
                b.classList.add('btn-outline');
            });
            btn.classList.remove('btn-outline');
            btn.classList.add('btn-primary');

            document.querySelectorAll('.app-row').forEach(row => {
                row.style.display = (status === 'all' || row.dataset.status === status) ? '' : 'none';
            });
        }
    </script>
</body>
</html>