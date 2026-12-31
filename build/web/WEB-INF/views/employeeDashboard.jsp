<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp">
    <jsp:param name="title" value="Dashboard"/>
    <jsp:param name="active" value="dashboard"/>
</jsp:include>
<div class="page-head">
    <div>
        <div class="eyebrow">Student dashboard</div>
        <h1>Welcome, <c:out value="${sessionScope.userName}"/></h1>
        <p class="subtitle">Find a job and track your applications here.</p>
    </div>
    <a class="btn" href="${ctx}/employee/jobs">Find jobs &rarr;</a>
</div>

<div class="stats">
    <div class="card"><div class="stat-label">Pending</div><div class="stat-number"><fmt:formatNumber value="${pendingCount}" pattern="00"/></div><div class="stat-note">Waiting for the employer</div></div>
    <div class="card"><div class="stat-label">Accepted</div><div class="stat-number"><fmt:formatNumber value="${acceptedCount}" pattern="00"/></div><div class="stat-note">Employer said yes</div></div>
    <div class="card"><div class="stat-label">Rejected</div><div class="stat-number"><fmt:formatNumber value="${rejectedCount}" pattern="00"/></div><div class="stat-note">Not selected</div></div>
</div>

<div class="section-title">Recent applications</div>
<div class="table-card">
    <c:if test="${empty applications}"><div class="empty">You have not applied for any job yet.</div></c:if>
    <c:if test="${not empty applications}">
    <table>
        <tr><th>Job</th><th>Pay</th><th>Location</th><th>Status</th></tr>
        <c:forEach var="a" items="${applications}" end="4">
            <tr>
                <td><strong><c:out value="${a.jobTitle}"/></strong><small><c:out value="${a.employerName}"/></small></td>
                <td><c:out value="${a.salary}"/></td>
                <td><c:out value="${a.location}"/></td>
                <td><span class="badge badge-${a.statusId}"><c:out value="${a.statusDesc}"/></span></td>
            </tr>
        </c:forEach>
    </table>
    </c:if>
</div>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>
