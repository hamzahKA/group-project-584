<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp">
    <jsp:param name="title" value="Find jobs"/>
    <jsp:param name="active" value="jobs"/>
</jsp:include>
<div class="eyebrow">Job board</div>
<h1>Find student jobs</h1>
<p class="subtitle">Explore part-time roles, internships, and short-term opportunities.</p>

<%-- Search box: sends keyword, location and type to BrowseJobsServlet --%>
<form class="card search-box" method="get" action="${ctx}/employee/jobs">
    <div class="field">
        <label>Keyword</label>
        <input class="input" type="text" name="keyword" placeholder="Search job title or employer" value="<c:out value='${keyword}'/>">
    </div>
    <div class="field">
        <label>Location</label>
        <input class="input" type="text" name="location" placeholder="All locations" value="<c:out value='${location}'/>">
    </div>
    <div class="field">
        <label>Job type</label>
        <select class="input" name="type">
            <option value="0">All types</option>
            <c:forEach var="t" items="${jobTypes}">
                <option value="${t.jobTypeId}" ${selectedType == t.jobTypeId ? 'selected' : ''}><c:out value="${t.description}"/></option>
            </c:forEach>
        </select>
    </div>
    <div class="field"><button class="btn" type="submit">Search jobs</button></div>
</form>

<div class="job-count">${jobs.size()} opportunities</div>

<c:if test="${empty jobs}"><div class="card empty">No approved vacancies match your search.</div></c:if>

<c:forEach var="j" items="${jobs}">
    <div class="job-row">
        <div>
            <div class="job-title"><c:out value="${j.jobTitle}"/></div>
            <div class="job-meta">
                <c:out value="${j.employerName}"/> &middot; <c:out value="${j.location}"/> &middot;
                <c:out value="${j.salary}"/> &middot; Posted <fmt:formatDate value="${j.postDate}" pattern="MMM d, yyyy"/>
            </div>
            <div class="job-desc"><c:out value="${j.jobDescription}"/></div>
        </div>
        <div class="job-actions">
            <span class="role-badge"><c:out value="${j.jobTypeDesc}"/></span>
            <c:choose>
                <%-- Already applied? show a disabled button --%>
                <c:when test="${appliedIds.contains(j.jobId)}">
                    <button class="btn" disabled>Applied</button>
                </c:when>
                <c:otherwise>
                    <form class="inline" method="post" action="${ctx}/employee/apply">
                        <input type="hidden" name="jobId" value="${j.jobId}">
                        <button class="btn btn-light" type="submit">Apply &rarr;</button>
                    </form>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</c:forEach>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>
