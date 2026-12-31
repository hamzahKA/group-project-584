<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp">
    <jsp:param name="title" value="Create account"/>
    <jsp:param name="active" value=""/>
</jsp:include>
<div class="card auth-card">
    <div class="eyebrow">Your UniHustle account</div>
    <h1>Create your account</h1>
    <p class="subtitle">Choose how you'll use UniHustle.</p>

    <form method="post" action="${ctx}/register">
        <div class="tabs">
            <input type="radio" name="role" id="r1" value="employee" ${empty selectedRole || selectedRole == 'employee' ? 'checked' : ''}><label for="r1">Student</label>
            <input type="radio" name="role" id="r2" value="employer" ${selectedRole == 'employer' ? 'checked' : ''}><label for="r2">Employer</label>
        </div>
        <div class="field">
            <label>Full name or organization name</label>
            <input class="input" type="text" name="name" placeholder="Enter your name" maxlength="120" value="<c:out value='${name}'/>" required>
        </div>
        <div class="field">
            <label>Email</label>
            <input class="input" type="email" name="email" placeholder="Enter your email" maxlength="255" value="<c:out value='${email}'/>" required>
        </div>
        <div class="field">
            <label>Password</label>
            <input class="input" type="password" name="password" placeholder="Create a password (at least 6 characters)" required>
        </div>
        <button class="btn" type="submit">Create account &rarr;</button>
    </form>
    <div class="auth-link"><a href="${ctx}/login">Already registered? Sign in</a></div>
</div>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>
