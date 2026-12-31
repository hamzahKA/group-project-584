<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp"><jsp:param name="title" value="Post Job"/></jsp:include>
<c:if test="${not empty error}"><div class="alert alert-error"><c:out value="${error}"/></div></c:if>
<div class="form-card">
    <div class="card-header"><div class="corner-square"></div><span>Post New Job Vacancy</span><div class="corner-square"></div></div>
    <div class="form-body">
        <form method="post" action="${ctx}/employer/postJob">
            <div class="form-group">
                <label for="jobTitle">Job Title</label>
                <input type="text" id="jobTitle" name="jobTitle" class="form-control" maxlength="255" placeholder="e.g., Part-Time Barista" value="<c:out value='${f_title}'/>" required>
            </div>
            <div class="form-group">
                <label for="jobTypeId">Job Type</label>
                <select id="jobTypeId" name="jobTypeId" class="form-control" required>
                    <option value="" disabled ${empty f_type ? 'selected' : ''}>Select job type</option>
                    <c:forEach var="t" items="${jobTypes}">
                        <option value="${t.jobTypeId}" ${f_type == t.jobTypeId ? 'selected' : ''}><c:out value="${t.description}"/></option>
                    </c:forEach>
                </select>
            </div>
            <div class="form-group">
                <label for="salary">Salary / Pay Rate (RM)</label>
                <input type="text" id="salary" name="salary" class="form-control" maxlength="50" placeholder="e.g., RM 10.00 / hour" value="<c:out value='${f_salary}'/>" required>
            </div>
            <div class="form-group">
                <label for="location">Location</label>
                <input type="text" id="location" name="location" class="form-control" maxlength="100" placeholder="e.g., Shah Alam, Selangor" value="<c:out value='${f_location}'/>" required>
            </div>
            <div class="form-group">
                <label for="jobDesc">Job Description</label>
                <textarea id="jobDesc" name="jobDesc" class="form-control" maxlength="1000" placeholder="Describe responsibilities, working hours, and requirements..." required><c:out value="${f_desc}"/></textarea>
                <div class="hint">Vacancy ID is generated automatically. New vacancies need admin approval before students can see them.</div>
            </div>
            <button type="submit" class="btn-register">PUBLISH VACANCY</button>
        </form>
    </div>
</div>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>
