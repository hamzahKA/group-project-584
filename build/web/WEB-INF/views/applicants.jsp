<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp">
    <jsp:param name="title" value="Applicants"/>
    <jsp:param name="active" value="listings"/>
</jsp:include>
<div class="page-head">
    <div>
        <div class="eyebrow">Employer / Applicants &middot; JV-${job.jobId}</div>
        <h1><c:out value="${job.jobTitle}"/></h1>
        <p class="subtitle"><c:out value="${job.location}"/> &middot; <c:out value="${job.salary}"/></p>
    </div>
    <a class="btn btn-light" href="${ctx}/dashboard">&larr; Back to listings</a>
</div>

<div class="table-card">
    <c:if test="${empty applicants}"><div class="empty">No student has applied for this vacancy yet.</div></c:if>
    <c:if test="${not empty applicants}">
    <table>
        <tr><th>Applicant</th><th>Email</th><th>Status</th><th>Action</th></tr>
        <c:forEach var="a" items="${applicants}">
            <tr>
                <td><strong><c:out value="${a.employeeName}"/></strong></td>
                <td><c:out value="${a.employeeEmail}"/></td>
                <td><span class="badge badge-${a.statusId}"><c:out value="${a.statusDesc}"/></span></td>
                <td>
                    <form class="inline" method="post" action="${ctx}/employer/applicants">
                        <input type="hidden" name="jobId" value="${job.jobId}">
                        <input type="hidden" name="applicationId" value="${a.applicationId}">
                        <button class="btn btn-green btn-small" type="submit" name="action" value="accept">Accept</button>
                        <button class="btn btn-red btn-small" type="submit" name="action" value="reject">Reject</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </table>
    </c:if>
</div>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>
