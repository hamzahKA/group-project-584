<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp">
    <jsp:param name="title" value="Job listings"/>
    <jsp:param name="active" value="listings"/>
</jsp:include>
<div class="page-head">
    <div>
        <div class="eyebrow">Employer / Job listings</div>
        <h1>Job listings</h1>
        <p class="subtitle">Manage your vacancies and keep track of approval and applications.</p>
    </div>
    <a class="btn" href="${ctx}/employer/postJob">+ Post a job</a>
</div>

<div class="stats">
    <div class="card"><div class="stat-label">Listings</div><div class="stat-number"><fmt:formatNumber value="${totalCount}" pattern="00"/></div><div class="stat-note">Across all approval states</div></div>
    <div class="card"><div class="stat-label">Approved</div><div class="stat-number"><fmt:formatNumber value="${approvedCount}" pattern="00"/></div><div class="stat-note">Visible to students</div></div>
    <div class="card"><div class="stat-label">Pending review</div><div class="stat-number"><fmt:formatNumber value="${pendingCount}" pattern="00"/></div><div class="stat-note">Awaiting an admin decision</div></div>
</div>

<%-- Filter chips: they reload this page with ?filter=1/2/3 and the table below hides other rows --%>
<div class="chips">
    <a class="chip ${empty param.filter ? 'active' : ''}" href="${ctx}/dashboard">All listings</a>
    <a class="chip ${param.filter == 2 ? 'active' : ''}" href="${ctx}/dashboard?filter=2">Approved</a>
    <a class="chip ${param.filter == 1 ? 'active' : ''}" href="${ctx}/dashboard?filter=1">Pending review</a>
    <a class="chip ${param.filter == 3 ? 'active' : ''}" href="${ctx}/dashboard?filter=3">Rejected</a>
</div>

<div class="table-card">
    <c:if test="${empty jobs}"><div class="empty">You have not posted any vacancy yet.</div></c:if>
    <c:if test="${not empty jobs}">
    <table>
        <tr><th>Job title</th><th>Posted</th><th>Approval</th><th>Applications</th><th>Action</th></tr>
        <c:forEach var="j" items="${jobs}">
            <c:if test="${empty param.filter || param.filter == j.jobApproveId}">
            <tr>
                <td><strong><c:out value="${j.jobTitle}"/></strong><small>JV-${j.jobId} &middot; <c:out value="${j.jobTypeDesc}"/> &middot; <c:out value="${j.salary}"/></small></td>
                <td><fmt:formatDate value="${j.postDate}" pattern="MMM d, yyyy"/></td>
                <td><span class="badge badge-${j.jobApproveId}"><c:out value="${j.approveDesc}"/></span></td>
                <td>${j.applicantCount}</td>
                <td>
                    <a class="btn btn-light btn-small" href="${ctx}/employer/applicants?jobId=${j.jobId}">Applicants</a>
                    <a class="btn btn-light btn-small" href="${ctx}/employer/editJob?jobId=${j.jobId}">Edit</a>
                    <form class="inline" method="post" action="${ctx}/employer/deleteJob" onsubmit="return confirm('Delete this vacancy and its applications?');">
                        <input type="hidden" name="jobId" value="${j.jobId}">
                        <button class="btn btn-red btn-small" type="submit">Delete</button>
                    </form>
                </td>
            </tr>
            </c:if>
        </c:forEach>
    </table>
    </c:if>
</div>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>
