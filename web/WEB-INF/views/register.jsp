<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp">
    <jsp:param name="title" value="Register"/><jsp:param name="layout" value="center"/>
</jsp:include>
<c:if test="${not empty error}"><div class="alert alert-error"><c:out value="${error}"/></div></c:if>
<div class="register-card">
    <div class="card-header"><div class="corner-square"></div><div class="corner-square"></div></div>
    <div class="avatar-wrapper"><div class="avatar-circle">
        <svg viewBox="0 0 24 24"><path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/></svg>
    </div></div>
    <div class="form-body">
        <div class="form-title">Create UniHustle Account</div>
        <form method="post" action="${ctx}/register">
            <div class="form-group">
                <select name="role" class="form-control" required>
                    <option value="" disabled ${empty selectedRole ? 'selected' : ''}>Select Role to Register</option>
                    <option value="employer" ${selectedRole == 'employer' ? 'selected' : ''}>Employer</option>
                    <option value="employee" ${selectedRole == 'employee' ? 'selected' : ''}>Employee (Student)</option>
                </select>
            </div>
            <div class="form-group"><input type="text" name="name" class="form-control" placeholder="Full Name" maxlength="120" value="<c:out value='${name}'/>" required></div>
            <div class="form-group"><input type="email" name="email" class="form-control" placeholder="Email" maxlength="255" value="<c:out value='${email}'/>" required></div>
            <div class="form-group"><input type="password" name="password" class="form-control" placeholder="Choose Password (min 6 chars)" minlength="6" required></div>
            <div class="form-group"><input type="password" name="confirm" class="form-control" placeholder="Confirm Password" required></div>
            <button type="submit" class="btn-register">REGISTER</button>
        </form>
        <a href="${ctx}/login" class="auth-link">Already have an account? Login here</a>
    </div>
</div>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>
