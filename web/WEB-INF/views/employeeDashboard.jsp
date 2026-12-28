<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp"><jsp:param name="title" value="Employee Dashboard"/></jsp:include>
<div class="welcome-card">
    <div>
        <h2>Welcome, <c:out value="${sessionScope.userName}"/>!</h2>
        <p>Browse job vacancies and track your applications here.</p>
    </div>
    <a href="${ctx}/employee/jobs" class="btn-action">Browse Available Jobs</a>
</div>
<div class="stats">
    <div class="stat"><div class="num">${pendingCount}</div><div class="lbl">Pending</div></div>
    <div class="stat"><div class="num">${acceptedCount}</div><div class="lbl">Accepted</div></div>
    <div class="stat"><div class="num">${rejectedCount}</div><div class="lbl">Rejected</div></div>
</div>
<div class="section-title">My Recent Applications</div>
<div class="table-card">
<c:choose>
<c:when test="${empty applications}"><div class="empty">You haven't applied for any job yet.</div></c:when>
<c:otherwise>
<table>
    <thead><tr><th>Job</th><th>Employer</th><th>Pay</th><th>Location</th><th>Status</th></tr></thead>
    <tbody>
    <c:forEach var="a" items="${applications}" end="4">
        <tr>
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
<p style="margin-top:12px"><a href="${ctx}/employee/applications" class="nav-link" style="color:#546e7a">View all applications &rarr;</a></p>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>
