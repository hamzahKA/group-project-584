<%-- 
    Document   : editJob
    Created on : Dec 31, 2026, 6:58:14 PM
    Author     : Hamzah KA
--%>

<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp">
    <jsp:param name="title" value="Edit job"/>
    <jsp:param name="active" value="listings"/>
</jsp:include>

<div class="eyebrow">Employer / Edit job &middot; JV-${job.jobId}</div>
<h1>Edit job</h1>
<p class="subtitle">Saving your changes sends this vacancy back to the admin for approval.</p>

<div class="card form-card">
    <form method="post" action="${ctx}/employer/editJob">
        <%-- the servlet needs to know WHICH vacancy we are editing --%>
        <input type="hidden" name="jobId" value="${job.jobId}">

        <div class="field">
            <label>Job title</label>
            <input class="input" type="text" name="jobTitle" maxlength="255" value="<c:out value='${job.jobTitle}'/>" required>
        </div>
        <div class="form-row">
            <div class="field">
                <label>Job type</label>
                <select class="input" name="jobTypeId" required>
                    <c:forEach var="t" items="${jobTypes}">
                        <option value="${t.jobTypeId}" ${job.jobTypeId == t.jobTypeId ? 'selected' : ''}><c:out value="${t.description}"/></option>
                    </c:forEach>
                </select>
            </div>
            <div class="field">
                <label>Salary / pay rate</label>
                <input class="input" type="text" name="salary" maxlength="50" value="<c:out value='${job.salary}'/>" required>
            </div>
        </div>
        <div class="field">
            <label>Location</label>
            <input class="input" type="text" name="location" maxlength="100" value="<c:out value='${job.location}'/>" required>
        </div>
        <div class="field">
            <label>Job description</label>
            <textarea class="input" name="jobDesc" maxlength="1000" required><c:out value="${job.jobDescription}"/></textarea>
        </div>
        <button class="btn" type="submit">Save changes &rarr;</button>
        <a class="btn btn-light" href="${ctx}/dashboard">Cancel</a>
    </form>
</div>

<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>