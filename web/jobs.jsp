<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniHustle - Find jobs</title>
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
                <a href="<%= ctx %>/postJob.jsp">For employers</a>
            </nav>
            <div class="nav-actions">
                <a href="<%= ctx %>/login.jsp" class="btn btn-outline">Sign in</a>
                <a href="<%= ctx %>/register.jsp" class="btn btn-primary">Create account</a>
            </div>
        </div>
    </header>

    <main class="container" style="padding: 40px 24px 60px; flex: 1;">
        <div style="margin-bottom: 24px;">
            <span class="eyebrow" style="margin-bottom: 8px;">Opportunity Board</span>
            <h1 style="font-size: 2rem; letter-spacing: -0.02em; margin-bottom: 6px;">Find jobs</h1>
            <p style="color: var(--muted); font-size: 0.96rem;">Browse part-time work, internships, and flexible roles that fit your schedule.</p>
        </div>

        <!-- Search & Filter Bar -->
        <form onsubmit="filterJobs(event)" style="background: var(--surface); border: 1px solid var(--line); border-radius: 16px; padding: 18px; display: grid; grid-template-columns: 1.5fr 1fr 1fr auto; gap: 12px; align-items: end; margin-bottom: 28px;">
            <div class="field" style="margin-bottom: 0;">
                <label for="searchKeyword">Keyword</label>
                <input type="text" id="searchKeyword" class="input" placeholder="Search job title or company...">
            </div>
            <div class="field" style="margin-bottom: 0;">
                <label for="filterLocation">Location</label>
                <select id="filterLocation">
                    <option value="">All locations</option>
                    <option value="on site">On site</option>
                    <option value="remote">Remote</option>
                    <option value="hybrid">Hybrid</option>
                </select>
            </div>
            <div class="field" style="margin-bottom: 0;">
                <label for="filterType">Job type</label>
                <select id="filterType">
                    <option value="">All types</option>
                    <option value="part-time">Part-time</option>
                    <option value="internship">Internship</option>
                    <option value="temporary">Temporary</option>
                </select>
            </div>
            <button type="submit" class="btn btn-primary" style="height: 44px; padding: 0 22px;">Search</button>
        </form>

        <!-- Results Header -->
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 14px;">
            <h2 style="font-size: 1.05rem; color: var(--muted); font-weight: 600;">
                Showing <span id="jobCount">4</span> opportunities
            </h2>
            <button type="button" onclick="resetFilters()" class="btn btn-outline btn-sm">Clear filters</button>
        </div>

        <!-- Job Listings -->
        <div id="jobsList" style="display: flex; flex-direction: column; gap: 14px;">
            <article class="card job-item" data-title="library desk assistant northbridge" data-location="on site" data-type="part-time" style="min-height: auto; flex-direction: row; align-items: center; justify-content: space-between; gap: 20px; flex-wrap: wrap;">
                <div>
                    <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 6px;">
                        <h3 style="margin-bottom: 0;">Library Desk Assistant</h3>
                        <span class="tag">Part-time</span>
                    </div>
                    <div class="meta" style="margin-bottom: 0;">Northbridge &middot; On site &middot; Apply by Jan 15</div>
                </div>
                <div style="display: flex; align-items: center; gap: 16px;">
                    <span style="font-weight: 700; font-size: 0.95rem;">RM 10.00 / hr</span>
                    <a href="<%= ctx %>/jobDetails.jsp?id=JOB-101" class="btn btn-outline btn-sm">View job &rarr;</a>
                </div>
            </article>

            <article class="card job-item" data-title="social media intern studio north" data-location="remote" data-type="internship" style="min-height: auto; flex-direction: row; align-items: center; justify-content: space-between; gap: 20px; flex-wrap: wrap;">
                <div>
                    <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 6px;">
                        <h3 style="margin-bottom: 0;">Social Media Intern</h3>
                        <span class="tag">Internship</span>
                    </div>
                    <div class="meta" style="margin-bottom: 0;">Studio North &middot; Remote &middot; Apply by Jan 20</div>
                </div>
                <div style="display: flex; align-items: center; gap: 16px;">
                    <span style="font-weight: 700; font-size: 0.95rem;">RM 1,000 / mo</span>
                    <a href="<%= ctx %>/jobDetails.jsp?id=JOB-102" class="btn btn-outline btn-sm">View job &rarr;</a>
                </div>
            </article>

            <article class="card job-item" data-title="events crew member eventpro asia" data-location="on site" data-type="temporary" style="min-height: auto; flex-direction: row; align-items: center; justify-content: space-between; gap: 20px; flex-wrap: wrap;">
                <div>
                    <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 6px;">
                        <h3 style="margin-bottom: 0;">Events Crew Member</h3>
                        <span class="tag">Temporary</span>
                    </div>
                    <div class="meta" style="margin-bottom: 0;">EventPro Asia &middot; On site &middot; Apply by Jan 12</div>
                </div>
                <div style="display: flex; align-items: center; gap: 16px;">
                    <span style="font-weight: 700; font-size: 0.95rem;">RM 12.00 / hr</span>
                    <a href="<%= ctx %>/jobDetails.jsp?id=JOB-103" class="btn btn-outline btn-sm">View job &rarr;</a>
                </div>
            </article>

            <article class="card job-item" data-title="junior web support techwave solutions" data-location="hybrid" data-type="part-time" style="min-height: auto; flex-direction: row; align-items: center; justify-content: space-between; gap: 20px; flex-wrap: wrap;">
                <div>
                    <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 6px;">
                        <h3 style="margin-bottom: 0;">Junior Web Support</h3>
                        <span class="tag">Part-time</span>
                    </div>
                    <div class="meta" style="margin-bottom: 0;">TechWave Solutions &middot; Hybrid &middot; Apply by Jan 28</div>
                </div>
                <div style="display: flex; align-items: center; gap: 16px;">
                    <span style="font-weight: 700; font-size: 0.95rem;">RM 15.00 / hr</span>
                    <a href="<%= ctx %>/jobDetails.jsp?id=JOB-104" class="btn btn-outline btn-sm">View job &rarr;</a>
                </div>
            </article>
        </div>

        <div id="noResults" style="display: none; text-align: center; padding: 48px 20px; background: var(--surface); border: 1px solid var(--line); border-radius: 16px; color: var(--muted);">
            No matching jobs found. Try clearing your filters.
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
        function filterJobs(e) {
            if (e) e.preventDefault();
            const keyword = document.getElementById('searchKeyword').value.trim().toLowerCase();
            const location = document.getElementById('filterLocation').value.toLowerCase();
            const type = document.getElementById('filterType').value.toLowerCase();

            const items = document.querySelectorAll('.job-item');
            let visible = 0;

            items.forEach(item => {
                const matchTitle = !keyword || item.dataset.title.includes(keyword);
                const matchLoc = !location || item.dataset.location === location;
                const matchType = !type || item.dataset.type === type;

                if (matchTitle && matchLoc && matchType) {
                    item.style.display = 'flex';
                    visible++;
                } else {
                    item.style.display = 'none';
                }
            });

            document.getElementById('jobCount').textContent = visible;
            document.getElementById('noResults').style.display = visible === 0 ? 'block' : 'none';
        }

        function resetFilters() {
            document.getElementById('searchKeyword').value = '';
            document.getElementById('filterLocation').value = '';
            document.getElementById('filterType').value = '';
            filterJobs();
        }
    </script>
</body>
</html>