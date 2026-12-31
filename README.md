# UniHustle – University Part-Time Job System (CSC584)
MVC + DAO | Java EE 7 (Servlet 3.1 + JSP/JSTL) | Apache Derby (Java DB) | GlassFish 4.1.1 | NetBeans 8.2

## 1. Create the database (inside NetBeans only)
1. Services tab > Databases > **Java DB** > right-click > *Start Server*
2. Right-click Java DB > *Create Database...*  → Name `unihustleDB`, User `app`, Password `app`
3. Right-click the new connection (`jdbc:derby://localhost:1527/unihustleDB`) > *Connect*
4. Open `sql/schema.sql` > in the editor toolbar choose that connection > **Run SQL** (ctrl+shift+E)

## 2. Create the NetBeans project
1. File > New Project > Java Web > **Web Application** → name `UniHustle`, Server **GlassFish 4.1.1**, Java EE 7, no framework
2. Copy `src/java/com/**` into the project's *Source Packages*
3. Copy everything inside `web/` into *Web Pages* (overwrite the default index; keep `WEB-INF/web.xml` + `glassfish-web.xml`)
4. Right-click *Libraries* > Add Library... → **Java DB Driver** and **JSTL 1.2.2**
5. Make sure the Derby server is running, then **Run** the project → http://localhost:8080/UniHustle/

## 3. Default login
| Role | Email | Password |
|---|---|---|
| Administrator | admin@unihustle.com | admin123 (auto-created on first start) |
| Employer / Employee | register from the Register page | your choice (min 6 chars) |

## 4. Architecture (MVC + DAO)
| Layer | Package / folder | Files |
|---|---|---|
| Model (JavaBeans) | `com.unihustle.model` | Admin, Employee, Employer, JobType, JobApprove, Status, JobVacancy, JobApplication |
| DAO | `com.unihustle.dao` | AdminDAO, EmployeeDAO, EmployerDAO, JobTypeDAO, JobVacancyDAO, JobApplicationDAO |
| Controller (Servlets) | `com.unihustle.controller` | Login, Logout, Register, Dashboard, BrowseJobs, Apply, MyApplications, PostJob, DeleteJob, Applicants, AdminJob |
| View (JSP) | `web/WEB-INF/views` | login, register, 3 dashboards, browseJobs, myApplications, postJob, applicants, error + `fragments/header.jsp` & `footer.jsp` |
| Filter | `com.unihustle.filter` | AuthFilter (login + role check) |
| Listener | `com.unihustle.listener` | AppInitListener (creates default admin) |
| Util | `com.unihustle.util` | DBConnection, PasswordUtil |

## 5. URL map
| URL | Role | Purpose |
|---|---|---|
| /login, /register, /logout | public | authentication |
| /dashboard | any | role dashboard (student / employer / admin) |
| /employee/jobs, /employee/apply, /employee/applications | student | job board, apply, track status |
| /employer/postJob, /employer/deleteJob, /employer/applicants | employer | post, delete, accept/reject applicants |
| /admin/jobs | admin | approve / reject vacancies |

## 6. Request flow (example: student searches jobs)
browser -> AuthFilter -> BrowseJobsServlet -> JobVacancyDAO (SQL) -> request.setAttribute("jobs") -> browseJobs.jsp
