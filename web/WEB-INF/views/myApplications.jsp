<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp">
    <jsp:param name="title" value="My applications"/>
    <jsp:param name="active" value="applications"/>
</jsp:include>
<div class="eyebrow">Student</div>
<h1>My applications</h1>
<p class="subtitle">Track the status of every job you applied for.</p>

<div class="table-card">
    <c:if test="${empty applications}"><div class="empty">You have not applied for any job yet. <a href="${ctx}/employee/jobs">Find jobs</a></div></c:if>
    <c:if test="${not empty applications}">
    <table>
        <tr><th>Job</th><th>Pay</th><th>Location</th><th>Status</th></tr>
        <c:forEach var="a" items="${applications}">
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
