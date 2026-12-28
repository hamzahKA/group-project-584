<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp"><jsp:param name="title" value="My Applications"/></jsp:include>
<div class="page-header"><h2>My Applications</h2><a href="${ctx}/employee/jobs" class="btn-action">Browse Jobs</a></div>
<div class="table-card">
<c:choose>
<c:when test="${empty applications}"><div class="empty">You haven't applied for any job yet.</div></c:when>
<c:otherwise>
<table>
    <thead><tr><th>App #</th><th>Job</th><th>Employer</th><th>Pay</th><th>Location</th><th>Status</th></tr></thead>
    <tbody>
    <c:forEach var="a" items="${applications}">
        <tr>
            <td>${a.applicationId}</td>
            <td><c:out value="${a.jobTitle}"/></td>
            <td><c:out value="${a.employerName}"/></td>
            <td><c:out value="${a.salary}"/></td>
            <td><c:out value="${a.location}"/></td>
            <td><span class="badge badge-${a.statusId == 1 ? 'pending' : (a.statusId == 2 ? 'approved' : 'rejected')}"><c:out value="${a.statusDesc}"/></span></td>
        </tr>
    </c:forEach>
    </tbody>
</table>
</c:otherwise>
</c:choose>
</div>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>
