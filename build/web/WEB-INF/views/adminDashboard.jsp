<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp"><jsp:param name="title" value="Admin Dashboard"/></jsp:include>
<div class="welcome-card">
    <div>
        <h2>Welcome, <c:out value="${sessionScope.userName}"/>!</h2>
        <p>Review and manage all job vacancies posted by employers.</p>
    </div>
</div>
<div class="stats">
    <div class="stat"><div class="num">${pendingCount}</div><div class="lbl">Pending</div></div>
    <div class="stat"><div class="num">${approvedCount}</div><div class="lbl">Approved</div></div>
    <div class="stat"><div class="num">${rejectedCount}</div><div class="lbl">Rejected</div></div>
</div>
<div class="section-title">All Job Vacancies</div>
<div class="table-card">
<c:choose>
<c:when test="${empty jobs}"><div class="empty">No vacancies have been posted yet.</div></c:when>
<c:otherwise>
<table>
    <thead><tr><th>Job ID</th><th>Title</th><th>Employer</th><th>Type</th><th>Salary</th><th>Location</th><th>Posted</th><th>Status</th><th>Action</th></tr></thead>
    <tbody>
    <c:forEach var="j" items="${jobs}">
        <tr>
            <td>JOB-${j.jobId}</td>
            <td><c:out value="${j.jobTitle}"/></td>
            <td><c:out value="${j.employerName}"/></td>
            <td><c:out value="${j.jobTypeDesc}"/></td>
            <td><c:out value="${j.salary}"/></td>
            <td><c:out value="${j.location}"/></td>
            <td><fmt:formatDate value="${j.postDate}" pattern="dd MMM yyyy"/></td>
            <td><span class="badge badge-${j.jobApproveId == 1 ? 'pending' : (j.jobApproveId == 2 ? 'approved' : 'rejected')}"><c:out value="${j.approveDesc}"/></span></td>
            <td style="white-space:nowrap">
                <form method="post" action="${ctx}/admin/jobs" class="inline">
                    <input type="hidden" name="jobId" value="${j.jobId}">
                    <c:if test="${j.jobApproveId != 2}"><button type="submit" name="action" value="approve" class="btn-sm btn-green">Approve</button></c:if>
                    <c:if test="${j.jobApproveId != 3}"><button type="submit" name="action" value="reject" class="btn-sm btn-grey">Reject</button></c:if>
                    <button type="submit" name="action" value="delete" class="btn-sm btn-red" onclick="return confirm('Delete JOB-${j.jobId} permanently?');">Delete</button>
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
