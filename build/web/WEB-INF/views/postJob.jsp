<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp">
    <jsp:param name="title" value="Post a job"/>
    <jsp:param name="active" value="post"/>
</jsp:include>
<div class="eyebrow">Employer / Post a job</div>
<h1>Post a job</h1>
<p class="subtitle">Your vacancy will be shown to students after an admin approves it.</p>

<div class="card form-card">
    <form method="post" action="${ctx}/employer/postJob">
        <div class="field">
            <label>Job title</label>
            <input class="input" type="text" name="jobTitle" placeholder="e.g. Library Desk Assistant" maxlength="255" required>
        </div>
        <div class="form-row">
            <div class="field">
                <label>Job type</label>
                <select class="input" name="jobTypeId" required>
                    <option value="">Select job type</option>
                    <c:forEach var="t" items="${jobTypes}">
                        <option value="${t.jobTypeId}"><c:out value="${t.description}"/></option>
                    </c:forEach>
                </select>
            </div>
            <div class="field">
                <label>Salary / pay rate</label>
                <input class="input" type="text" name="salary" placeholder="e.g. RM 10.00 / hour" maxlength="50" required>
            </div>
        </div>
        <div class="field">
            <label>Location</label>
            <input class="input" type="text" name="location" placeholder="e.g. On campus, Shah Alam" maxlength="100" required>
        </div>
        <div class="field">
            <label>Job description</label>
            <textarea class="input" name="jobDesc" placeholder="Responsibilities, working hours and requirements..." maxlength="1000" required></textarea>
        </div>
        <button class="btn" type="submit">Submit for approval &rarr;</button>
        <a class="btn btn-light" href="${ctx}/dashboard">Cancel</a>
    </form>
</div>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>
