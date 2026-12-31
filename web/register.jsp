<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniHustle - Create account</title>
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
            <h1 style="font-size: 1.55rem; letter-spacing: -0.02em; margin-bottom: 6px;">Create your account</h1>
            <p style="color: var(--muted); font-size: 0.92rem; margin-bottom: 20px;">
                Choose your role to apply for jobs or post vacancies.
            </p>

            <%
                String error = (String) request.getAttribute("error");
                if (error != null) {
            %>
                <div style="background: var(--bad-bg); color: var(--bad-ink); padding: 10px 12px; border-radius: 10px; font-size: 0.85rem; margin-bottom: 16px;">
                    <%= error %>
                </div>
            <% } %>

            <form action="<%= ctx %>/RegisterServlet" method="POST" onsubmit="return validateRegister()">
                <input type="hidden" id="regRoleInput" name="role" value="employee">

                <div class="segmented" style="grid-template-columns: repeat(2, 1fr);" role="tablist" aria-label="Select account role">
                    <button type="button" class="active" data-role="employee" onclick="selectRegRole('employee', this)">Employee</button>
                    <button type="button" data-role="employer" onclick="selectRegRole('employer', this)">Employer</button>
                </div>

                <div class="field">
                    <label for="fullName" id="nameLabel">Full Name</label>
                    <input type="text" id="fullName" name="fullName" class="input" placeholder="e.g. Muhammad Akid" required>
                </div>

                <div class="field">
                    <label for="email" id="emailLabel">Email Address</label>
                    <input type="email" id="email" name="email" class="input" placeholder="name@example.com" required>
                </div>

                <div class="field">
                    <label for="phone">Phone Number</label>
                    <input type="text" id="phone" name="phone" class="input" placeholder="e.g. 012-3456789" required>
                </div>

                <div class="field">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" class="input" minlength="6" placeholder="At least 6 characters" required>
                </div>

                <div class="field">
                    <label for="confirmPassword">Confirm Password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" class="input" minlength="6" placeholder="Re-enter your password" required>
                </div>

                <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 6px;">Create account &rarr;</button>
            </form>

            <p style="text-align: center; font-size: 0.86rem; color: var(--muted); margin-top: 18px;">
                Already have an account?
                <a href="<%= ctx %>/login.jsp" style="color: var(--brand); font-weight: 700;">Sign in</a>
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
        function selectRegRole(role, btn) {
            document.getElementById('regRoleInput').value = role;
            document.querySelectorAll('.segmented button').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');

            const nameLabel = document.getElementById('nameLabel');
            const nameInput = document.getElementById('fullName');
            const emailLabel = document.getElementById('emailLabel');

            if (role === 'employer') {
                nameLabel.textContent = 'Company / Organization Name';
                nameInput.placeholder = 'e.g. Cafe BrewCorp';
                emailLabel.textContent = 'Company Email';
            } else {
                nameLabel.textContent = 'Full Name';
                nameInput.placeholder = 'e.g. Muhammad Akid';
                emailLabel.textContent = 'Email Address';
            }
        }

        function validateRegister() {
            const pw = document.getElementById('password').value;
            const confirmPw = document.getElementById('confirmPassword').value;
            if (pw !== confirmPw) {
                alert('Password and Confirm Password do not match.');
                return false;
            }
            return true;
        }
    </script>
</body>
</html>