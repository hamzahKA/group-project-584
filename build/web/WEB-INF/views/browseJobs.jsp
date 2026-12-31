<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp"><jsp:param name="title" value="Browse Jobs"/></jsp:include>
<div class="page-header"><h2>Available Job Vacancies</h2></div>
<form method="get" action="${ctx}/employee/jobs" class="filter-bar">
    <input type="text" name="q" class="form-control" placeholder="Search title, location or keyword..." value="<c:out value='${q}'/>">
    <select name="type" class="form-control">
        <option value="0">All job types</option>
        <c:forEach var="t" items="${jobTypes}">
            <option value="${t.jobTypeId}" ${typeId == t.jobTypeId ? 'selected' : ''}><c:out value="${t.description}"/></option>
        </c:forEach>
    </select>
    <button type="submit" class="btn-action">Search</button>
</form>
<c:if test="${empty jobs}"><div class="table-card"><div class="empty">No approved vacancies match your search.</div></div></c:if>
<div class="job-grid">
<c:forEach var="j" items="${jobs}">
    <div class="job-card">
        <div class="job-body">
            <div class="job-id">ID: JOB-${j.jobId} &middot; <c:out value="${j.jobTypeDesc}"/></div>
            <div class="job-title"><c:out value="${j.jobTitle}"/></div>
            <div class="job-meta">
                <strong>Pay:</strong> <c:out value="${j.salary}"/><br>
                <strong>Location:</strong> <c:out value="${j.location}"/><br>
                <strong>Employer:</strong> <c:out value="${j.employerName}"/><br>
                <strong>Posted:</strong> <fmt:formatDate value="${j.postDate}" pattern="dd MMM yyyy"/>
            </div>
            <div class="job-desc"><c:out value="${j.jobDescription}"/></div>
        </div>
        <div class="job-footer">
            <c:choose>
                <c:when test="${appliedIds.contains(j.jobId)}"><button class="btn-apply" disabled>Applied</button></c:when>
                <c:otherwise>
                    <form method="post" action="${ctx}/employee/apply" class="inline">
                        <input type="hidden" name="jobId" value="${j.jobId}">
                        <button type="submit" class="btn-apply">Apply Now</button>
                    </form>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</c:forEach>
</div>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>
