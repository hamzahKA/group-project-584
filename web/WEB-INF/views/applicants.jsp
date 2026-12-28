<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp"><jsp:param name="title" value="Applicants"/></jsp:include>
<div class="page-header">
    <h2>Applicants &mdash; <c:out value="${job.jobTitle}"/> (JOB-${job.jobId})</h2>
    <a href="${ctx}/dashboard" class="btn-action">&larr; Back</a>
</div>
<div class="table-card">
<c:choose>
<c:when test="${empty applicants}"><div class="empty">No one has applied for this vacancy yet.</div></c:when>
<c:otherwise>
<table>
    <thead><tr><th>App #</th><th>Applicant</th><th>Email</th><th>Status</th><th>Action</th></tr></thead>
    <tbody>
    <c:forEach var="a" items="${applicants}">
        <tr>
            <td>${a.applicationId}</td>
            <td><c:out value="${a.employeeName}"/></td>
            <td><c:out value="${a.employeeEmail}"/></td>
            <td><span class="badge badge-${a.statusId == 1 ? 'pending' : (a.statusId == 2 ? 'approved' : 'rejected')}"><c:out value="${a.statusDesc}"/></span></td>
            <td>
                <form method="post" action="${ctx}/employer/applicants" class="inline">
                    <input type="hidden" name="jobId" value="${job.jobId}">
                    <input type="hidden" name="applicationId" value="${a.applicationId}">
                    <button type="submit" name="action" value="accept" class="btn-sm btn-green">Accept</button>
                    <button type="submit" name="action" value="reject" class="btn-sm btn-red">Reject</button>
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
