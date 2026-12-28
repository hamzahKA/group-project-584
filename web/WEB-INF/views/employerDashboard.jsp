<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp"><jsp:param name="title" value="Employer Dashboard"/></jsp:include>
<div class="welcome-card">
    <div>
        <h2>Welcome, <c:out value="${sessionScope.userName}"/>!</h2>
        <p>Manage your posted job vacancies and review student applications here.</p>
    </div>
    <a href="${ctx}/employer/postJob" class="btn-action">+ Post New Job Vacancy</a>
</div>
<div class="stats">
    <div class="stat"><div class="num">${approvedCount}</div><div class="lbl">Live vacancies</div></div>
    <div class="stat"><div class="num">${pendingCount}</div><div class="lbl">Awaiting approval</div></div>
    <div class="stat"><div class="num">${applicantTotal}</div><div class="lbl">Total applicants</div></div>
</div>
<div class="section-title">Your Posted Job Vacancies</div>
<div class="table-card">
<c:choose>
<c:when test="${empty jobs}"><div class="empty">You haven't posted any vacancy yet.</div></c:when>
<c:otherwise>
<table>
    <thead><tr><th>Job ID</th><th>Job Title</th><th>Type</th><th>Salary</th><th>Location</th><th>Status</th><th>Applicants</th><th>Action</th></tr></thead>
    <tbody>
    <c:forEach var="j" items="${jobs}">
        <tr>
            <td>JOB-${j.jobId}</td>
            <td><c:out value="${j.jobTitle}"/></td>
            <td><c:out value="${j.jobTypeDesc}"/></td>
            <td><c:out value="${j.salary}"/></td>
            <td><c:out value="${j.location}"/></td>
            <td><span class="badge badge-${j.jobApproveId == 1 ? 'pending' : (j.jobApproveId == 2 ? 'approved' : 'rejected')}">
                <c:choose><c:when test="${j.jobApproveId == 1}">Pending Admin Approval</c:when><c:otherwise><c:out value="${j.approveDesc}"/></c:otherwise></c:choose>
            </span></td>
            <td><a href="${ctx}/employer/applicants?jobId=${j.jobId}" class="btn-sm btn-grey">View (${j.applicantCount})</a></td>
            <td>
                <form method="post" action="${ctx}/employer/deleteJob" class="inline" onsubmit="return confirm('Delete job vacancy JOB-${j.jobId}? All its applications will be removed.');">
                    <input type="hidden" name="jobId" value="${j.jobId}">
                    <button type="submit" class="btn-sm btn-red">Delete</button>
                </form>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>
</c:otherwise>
</c:choose>
</div>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>
