<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp">
    <jsp:param name="title" value="Approval queue"/>
    <jsp:param name="active" value="queue"/>
</jsp:include>
<div class="eyebrow">Admin / Moderation</div>
<h1>Job approval queue</h1>
<p class="subtitle">Review employer vacancies before they appear on the student job board.</p>

<div class="stats">
    <div class="card"><div class="stat-label">Pending review</div><div class="stat-number"><fmt:formatNumber value="${pendingCount}" pattern="00"/></div><div class="stat-note">Awaiting a decision</div></div>
    <div class="card"><div class="stat-label">Approved</div><div class="stat-number"><fmt:formatNumber value="${approvedCount}" pattern="00"/></div><div class="stat-note">Cleared for publication</div></div>
    <div class="card"><div class="stat-label">Rejected</div><div class="stat-number"><fmt:formatNumber value="${rejectedCount}" pattern="00"/></div><div class="stat-note">Not published</div></div>
</div>

<div class="chips">
    <a class="chip ${empty param.filter ? 'active' : ''}" href="${ctx}/dashboard">All vacancies</a>
    <a class="chip ${param.filter == 1 ? 'active' : ''}" href="${ctx}/dashboard?filter=1">Pending review</a>
    <a class="chip ${param.filter == 2 ? 'active' : ''}" href="${ctx}/dashboard?filter=2">Approved</a>
    <a class="chip ${param.filter == 3 ? 'active' : ''}" href="${ctx}/dashboard?filter=3">Rejected</a>
</div>

<div class="table-card">
    <c:if test="${empty jobs}"><div class="empty">No vacancies have been posted yet.</div></c:if>
    <c:if test="${not empty jobs}">
    <table>
        <tr><th>Vacancy / Employer</th><th>Job ID</th><th>Type</th><th>Approval</th><th>Action</th></tr>
        <c:forEach var="j" items="${jobs}">
            <c:if test="${empty param.filter || param.filter == j.jobApproveId}">
            <tr>
                <td><strong><c:out value="${j.jobTitle}"/></strong><small><c:out value="${j.employerName}"/> &middot; <c:out value="${j.location}"/></small></td>
                <td>JV-${j.jobId}</td>
                <td><c:out value="${j.jobTypeDesc}"/></td>
                <td><span class="badge badge-${j.jobApproveId}"><c:out value="${j.approveDesc}"/></span></td>
                <td>
                    <form class="inline" method="post" action="${ctx}/admin/jobs">
                        <input type="hidden" name="jobId" value="${j.jobId}">
                        <c:if test="${j.jobApproveId != 2}"><button class="btn btn-green btn-small" type="submit" name="action" value="approve">Approve</button></c:if>
                        <c:if test="${j.jobApproveId != 3}"><button class="btn btn-red btn-small" type="submit" name="action" value="reject">Reject</button></c:if>
                    </form>
                </td>
            </tr>
            </c:if>
        </c:forEach>
    </table>
    </c:if>
</div>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>
