<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp">
    <jsp:param name="title" value="Sign in"/>
    <jsp:param name="active" value=""/>
</jsp:include>
<div class="card auth-card">
    <div class="eyebrow">Welcome back</div>
    <h1>Sign in</h1>
    <p class="subtitle">Choose how you use UniHustle.</p>

    <form method="post" action="${ctx}/login">
        <%-- The 3 radio buttons look like tabs (see .tabs in style.css) --%>
        <div class="tabs">
            <input type="radio" name="role" id="r1" value="employee" ${empty selectedRole || selectedRole == 'employee' ? 'checked' : ''}><label for="r1">Student</label>
            <input type="radio" name="role" id="r2" value="employer" ${selectedRole == 'employer' ? 'checked' : ''}><label for="r2">Employer</label>
            <input type="radio" name="role" id="r3" value="admin" ${selectedRole == 'admin' ? 'checked' : ''}><label for="r3">Admin</label>
        </div>
        <div class="field">
            <label>Email</label>
            <input class="input" type="email" name="email" placeholder="Enter your email" value="<c:out value='${email}'/>" required>
        </div>
        <div class="field">
            <label>Password</label>
            <input class="input" type="password" name="password" placeholder="Enter your password" required>
        </div>
        <button class="btn" type="submit">Sign in &rarr;</button>
    </form>
    <div class="auth-link"><a href="${ctx}/register">New here? Create an account</a></div>
</div>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>
