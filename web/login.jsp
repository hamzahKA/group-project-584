<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniHustle - Sign in</title>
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
                <a href="<%= ctx %>/postJob.jsp">For employers</a>
            </nav>
            <div class="nav-actions">
                <a href="<%= ctx %>/login.jsp" class="btn btn-outline">Sign in</a>
                <a href="<%= ctx %>/register.jsp" class="btn btn-primary">Create account</a>
            </div>
        </div>
    </header>

    <main class="auth-wrap">
        <div class="auth-card">
            <h1 style="font-size: 1.55rem; letter-spacing: -0.02em; margin-bottom: 6px;">Welcome back</h1>
            <p style="color: var(--muted); font-size: 0.92rem; margin-bottom: 20px;">
                Sign in with your account to manage jobs or applications.
            </p>

            <%
                String error = (String) request.getAttribute("error");
                if (error != null) {
            %>
                <div style="background: var(--bad-bg); color: var(--bad-ink); padding: 10px 12px; border-radius: 10px; font-size: 0.85rem; margin-bottom: 16px;">
                    <%= error %>
                </div>
            <% } %>

            <form action="<%= ctx %>/LoginServlet" method="POST">
                <input type="hidden" id="roleInput" name="role" value="employee">

                <div class="segmented" role="tablist" aria-label="Select role">
                    <button type="button" class="active" data-role="employee" onclick="selectRole('employee', this)">Employee</button>
                    <button type="button" data-role="employer" onclick="selectRole('employer', this)">Employer</button>
                    <button type="button" data-role="admin" onclick="selectRole('admin', this)">Admin</button>
                </div>

                <div class="field">
                    <label for="userId" id="userIdLabel">Employee ID or Email</label>
                    <input type="text" id="userId" name="userId" class="input" placeholder="e.g. EMP-101" required>
                </div>

                <div class="field">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" class="input" placeholder="Enter your password" required>
                </div>

                <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 6px;">Sign in &rarr;</button>
            </form>

            <p style="text-align: center; font-size: 0.86rem; color: var(--muted); margin-top: 18px;">
                New to UniHustle?
                <a href="<%= ctx %>/register.jsp" style="color: var(--brand); font-weight: 700;">Create an account</a>
            </p>
        </div>
    </main>

    <footer class="site-footer">
        <div class="container footer-inner">
            <span class="brand" style="font-size:1.05rem;">unihustle</span>
            <span>Flexible jobs, made simpler.</span>
            <span>&copy; 2026 UniHustle</span>
        </div>
    </footer>

    <script>
        function selectRole(role, btn) {
            document.getElementById('roleInput').value = role;
            document.querySelectorAll('.segmented button').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');

            const label = document.getElementById('userIdLabel');
            const input = document.getElementById('userId');

            if (role === 'admin') {
                label.textContent = 'Admin ID';
                input.placeholder = 'e.g. ADM-01';
            } else if (role === 'employer') {
                label.textContent = 'Employer ID or Company Email';
                input.placeholder = 'e.g. HR-204';
            } else {
                label.textContent = 'Employee ID or Email';
                input.placeholder = 'e.g. EMP-101';
            }
        }
    </script>
</body>
</html>