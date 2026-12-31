<%-- 
    Document   : adminUsers
    Created on : Dec 31, 2026, 3:44:21 PM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniHustle - Users</title>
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
                <a href="<%= ctx %>/adminJobs.jsp">Job moderation</a>
                <a href="<%= ctx %>/adminUsers.jsp" class="active">Users</a>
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
            <a href="<%= ctx %>/adminJobs.jsp" class="side-link">Job moderation</a>
            <a href="<%= ctx %>/adminUsers.jsp" class="side-link active">Users</a>
        </aside>

        <main>
            <div style="display: flex; justify-content: space-between; align-items: flex-start; gap: 16px; flex-wrap: wrap; margin-bottom: 22px;">
                <div>
                    <span class="eyebrow" style="margin-bottom: 6px;">Admin Console</span>
                    <h1 style="font-size: 1.85rem; letter-spacing: -0.02em;">Users</h1>
                    <p style="color: var(--muted); font-size: 0.94rem;">View registered employees, employers, and admins, and manage account status.</p>
                </div>
                <div style="display: flex; gap: 10px; flex-wrap: wrap;">
                    <input type="text" id="userSearch" class="input" placeholder="Search name or email..." oninput="filterUsers()" style="width: 220px; padding: 9px 12px;">
                    <select id="roleFilter" onchange="filterUsers()" style="padding: 9px 12px; border: 1px solid var(--line); border-radius: 10px; background: var(--surface);">
                        <option value="">All roles</option>
                        <option value="Employee">Employee</option>
                        <option value="Employer">Employer</option>
                        <option value="Admin">Admin</option>
                    </select>
                </div>
            </div>

            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>User</th>
                            <th>Role</th>
                            <th>Joined</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody id="usersBody">
                        <tr class="user-row" data-role="Employee" data-search="aina sofea aina.sofea@example.com">
                            <td>
                                <strong>Aina Sofea</strong><br>
                                <span style="color: var(--muted); font-size: 0.84rem;">aina.sofea@example.com</span>
                            </td>
                            <td><span class="tag">Employee</span></td>
                            <td>Dec 18, 2025</td>
                            <td><span class="tag badge-ok user-status">Active</span></td>
                            <td>
                                <button type="button" class="btn btn-danger btn-sm" onclick="toggleUser(this, 'Aina Sofea')">Suspend</button>
                            </td>
                        </tr>
                        <tr class="user-row" data-role="Employer" data-search="cafe brewcorp hr@cafebrewcorp.my">
                            <td>
                                <strong>Cafe BrewCorp</strong><br>
                                <span style="color: var(--muted); font-size: 0.84rem;">hr@cafebrewcorp.my</span>
                            </td>
                            <td><span class="tag">Employer</span></td>
                            <td>Jan 03, 2026</td>
                            <td><span class="tag badge-ok user-status">Active</span></td>
                            <td>
                                <button type="button" class="btn btn-danger btn-sm" onclick="toggleUser(this, 'Cafe BrewCorp')">Suspend</button>
                            </td>
                        </tr>
                        <tr class="user-row" data-role="Employee" data-search="daniel hakim daniel.h@example.com">
                            <td>
                                <strong>Daniel Hakim</strong><br>
                                <span style="color: var(--muted); font-size: 0.84rem;">daniel.h@example.com</span>
                            </td>
                            <td><span class="tag">Employee</span></td>
                            <td>Jan 04, 2026</td>
                            <td><span class="tag badge-bad user-status">Suspended</span></td>
                            <td>
                                <button type="button" class="btn btn-outline btn-sm" onclick="toggleUser(this, 'Daniel Hakim')">Activate</button>
                            </td>
                        </tr>
                        <tr class="user-row" data-role="Admin" data-search="portal admin admin@unihustle.my">
                            <td>
                                <strong>Portal Admin</strong><br>
                                <span style="color: var(--muted); font-size: 0.84rem;">admin@unihustle.my</span>
                            </td>
                            <td><span class="tag">Admin</span></td>
                            <td>Nov 01, 2025</td>
                            <td><span class="tag badge-ok user-status">Active</span></td>
                            <td>
                                <span style="color: var(--muted); font-size: 0.82rem;">Protected</span>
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
        function filterUsers() {
            const q = document.getElementById('userSearch').value.trim().toLowerCase();
            const role = document.getElementById('roleFilter').value;

            document.querySelectorAll('.user-row').forEach(row => {
                const matchQuery = !q || row.dataset.search.includes(q);
                const matchRole = !role || row.dataset.role === role;
                row.style.display = (matchQuery && matchRole) ? '' : 'none';
            });
        }

        function toggleUser(btn, name) {
            const row = btn.closest('tr');
            const badge = row.querySelector('.user-status');
            const isActive = badge.textContent.trim() === 'Active';

            if (isActive && !confirm('Suspend ' + name + '?')) {
                return;
            }

            if (isActive) {
                badge.textContent = 'Suspended';
                badge.className = 'tag badge-bad user-status';
                btn.textContent = 'Activate';
                btn.className = 'btn btn-outline btn-sm';
            } else {
                badge.textContent = 'Active';
                badge.className = 'tag badge-ok user-status';
                btn.textContent = 'Suspend';
                btn.className = 'btn btn-danger btn-sm';
            }
        }
    </script>
</body>
</html>
