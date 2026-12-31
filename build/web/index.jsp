<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% String ctx = request.getContextPath(); %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniHustle - Home</title>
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

    <main>
        <section class="hero">
            <div class="container hero-grid">
                <div>
                    <span class="eyebrow">The Employee Job Board</span>
                    <h1>Good work.<br>Fits your schedule.</h1>
                    <p>Find part-time work, internships, and flexible gigs that fit around your schedule.</p>
                    <div class="hero-ctas">
                        <a href="<%= ctx %>/jobs.jsp" class="btn btn-primary">Explore jobs &rarr;</a>
                        <a href="<%= ctx %>/postJob.jsp" class="btn btn-outline">Post a job</a>
                    </div>
                </div>

                <aside class="featured-panel">
                    <div>
                        <div class="featured-top">
                            <span>The Opportunity Board</span>
                            <span>Featured</span>
                        </div>
                        <h2>Start close.<br>Go further.</h2>
                    </div>
                    <a href="<%= ctx %>/jobDetails.jsp?id=JOB-101" class="featured-card">
                        <div class="featured-card-head">
                            <span class="tag">ON SITE</span>
                            <span style="color:#1d4ed8;font-weight:700;">&#8599;</span>
                        </div>
                        <h3>Library Desk Assistant</h3>
                        <div class="meta">Northbridge &middot; Part-time</div>
                    </a>
                    <div class="featured-foot">
                        <span>Built for flexible work</span>
                        <span class="dot"></span>
                    </div>
                </aside>
            </div>
        </section>

        <section class="section">
            <div class="container">
                <div class="section-head">
                    <div>
                        <span class="eyebrow">Fresh on the board</span>
                        <h2>Latest opportunities</h2>
                    </div>
                    <a href="<%= ctx %>/jobs.jsp" class="btn btn-outline">View all jobs &rarr;</a>
                </div>
                <div class="cards-3">
                    <article class="card">
                        <div>
                            <div class="card-top">
                                <span class="tag">Part-time</span>
                                <span>&#8599;</span>
                            </div>
                            <h3>Library Desk Assistant</h3>
                            <div class="meta">Northbridge &middot; On site</div>
                        </div>
                        <div class="card-foot">
                            <span>Apply by Jan 15</span>
                            <a href="<%= ctx %>/jobDetails.jsp?id=JOB-101">View job</a>
                        </div>
                    </article>

                    <article class="card">
                        <div>
                            <div class="card-top">
                                <span class="tag">Internship</span>
                                <span>&#8599;</span>
                            </div>
                            <h3>Social Media Intern</h3>
                            <div class="meta">Studio North &middot; Remote</div>
                        </div>
                        <div class="card-foot">
                            <span>Apply by Jan 20</span>
                            <a href="<%= ctx %>/jobDetails.jsp?id=JOB-102">View job</a>
                        </div>
                    </article>

                    <article class="card">
                        <div>
                            <div class="card-top">
                                <span class="tag">Temporary</span>
                                <span>&#8599;</span>
                            </div>
                            <h3>Events Crew Member</h3>
                            <div class="meta">EventPro Asia &middot; On site</div>
                        </div>
                        <div class="card-foot">
                            <span>Apply by Jan 12</span>
                            <a href="<%= ctx %>/jobDetails.jsp?id=JOB-103">View job</a>
                        </div>
                    </article>
                </div>
            </div>
        </section>

        <section class="section">
            <div class="container">
                <div class="section-head">
                    <h2>Your next step in three moves</h2>
                    <span class="eyebrow" style="margin:0;">For employees</span>
                </div>
                <div class="cards-3">
                    <div class="card step-card">
                        <div class="step-num">01</div>
                        <h3>Find your fit</h3>
                        <p>Browse by job type and location.</p>
                    </div>
                    <div class="card step-card">
                        <div class="step-num">02</div>
                        <h3>Send an application</h3>
                        <p>Review the listing, then apply from your account.</p>
                    </div>
                    <div class="card step-card">
                        <div class="step-num">03</div>
                        <h3>Track your progress</h3>
                        <p>See status updates in My applications.</p>
                    </div>
                </div>
            </div>
        </section>

        <section class="employer-strip">
            <div class="container employer-inner">
                <div>
                    <h2>Hiring employees?</h2>
                    <p>Create a listing and submit it for approval.</p>
                </div>
                <a href="<%= ctx %>/postJob.jsp" class="btn btn-primary">Get started as an employer &rarr;</a>
            </div>
        </section>
    </main>

    <footer class="site-footer">
        <div class="container footer-inner">
            <span class="brand" style="font-size:1.05rem;">unihustle</span>
            <span>Flexible jobs, made simpler.</span>
            <span>&copy; 2026 UniHustle</span>
        </div>
    </footer>
</body>
</html>