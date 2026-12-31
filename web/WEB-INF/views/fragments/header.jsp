<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  header.jsp - the top part shared by EVERY page.
  Each page includes it like this:
      <jsp:include page="/WEB-INF/views/fragments/header.jsp">
          <jsp:param name="title" value="Login"/>        (browser tab title)
          <jsp:param name="active" value="jobs"/>        (which menu link is highlighted)
      </jsp:include>
--%>
<c:set var="ctx" value="${pageContext.request.contextPath}" scope="request"/>
<c:set var="role" value="${sessionScope.role}"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniHustle - <c:out value="${param.title}"/></title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap">
    <link rel="stylesheet" href="${ctx}/css/style.css">
</head>
<body>

<c:choose>
    <%-- ===== EMPLOYER and ADMIN: top bar + sidebar ===== --%>
    <c:when test="${role == 'employer' || role == 'admin'}">
        <header class="topbar">
            <a class="logo" href="${ctx}/dashboard">
                <svg width="34" height="30" viewBox="0 0 34 30"><path d="M4 6v10a8 8 0 0 0 16 0V6" fill="none" stroke="#12203e" stroke-width="4" stroke-linecap="round"/><path d="M12 22L28 5M20 4h8v8" fill="none" stroke="#2250d6" stroke-width="4" stroke-linecap="round" stroke-linejoin="round"/></svg>
                unihustle
            </a>
            <div class="user-box">
                <span class="role-badge">${role == 'admin' ? 'Admin' : 'Employer'}</span>
                <a href="${ctx}/profile"><c:out value="${sessionScope.userName}"/></a>
                <a class="btn btn-light" href="${ctx}/logout">Sign out</a>
            </div>
        </header>
        <div class="shell">
            <aside class="sidebar">
                <c:if test="${role == 'employer'}">
                    <div class="side-title">EMPLOYER WORKSPACE</div>
                    <a class="side-link ${param.active == 'listings' ? 'active' : ''}" href="${ctx}/dashboard">Job listings</a>
                    <a class="side-link ${param.active == 'post' ? 'active' : ''}" href="${ctx}/employer/postJob">Post a job</a>
                </c:if>
                <c:if test="${role == 'admin'}">
                    <div class="side-title">ADMIN WORKSPACE</div>
                    <a class="side-link active" href="${ctx}/dashboard">Approval queue</a>
                </c:if>
            </aside>
            <main class="content">
    </c:when>

    <%-- ===== STUDENT and NOT-LOGGED-IN: top bar only ===== --%>
    <c:otherwise>
        <header class="topbar">
            <a class="logo" href="${ctx}/login">
                <svg width="34" height="30" viewBox="0 0 34 30"><path d="M4 6v10a8 8 0 0 0 16 0V6" fill="none" stroke="#12203e" stroke-width="4" stroke-linecap="round"/><path d="M12 22L28 5M20 4h8v8" fill="none" stroke="#2250d6" stroke-width="4" stroke-linecap="round" stroke-linejoin="round"/></svg>
                unihustle
            </a>
            <c:if test="${role == 'employee'}">
                <nav class="nav">
                    <a class="${param.active == 'dashboard' ? 'active' : ''}" href="${ctx}/dashboard">Dashboard</a>
                    <a class="${param.active == 'jobs' ? 'active' : ''}" href="${ctx}/employee/jobs">Find jobs</a>
                    <a class="${param.active == 'applications' ? 'active' : ''}" href="${ctx}/employee/applications">My applications</a>
                </nav>
            </c:if>
            <div class="user-box">
                <c:choose>
                    <c:when test="${role == 'employee'}">
                        <span class="role-badge">Student</span>
                        <a href="${ctx}/profile"><c:out value="${sessionScope.userName}"/></a>
                        <a class="btn btn-light" href="${ctx}/logout">Sign out</a>
                    </c:when>
                    <c:otherwise>
                        <a class="btn btn-light" href="${ctx}/login">Sign in</a>
                        <a class="btn" href="${ctx}/register">Create account</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </header>
        <main class="page">
    </c:otherwise>
</c:choose>

<%-- Messages: "message" (green) and "error" (red). They may live in the request or the session. --%>
<c:if test="${not empty message}">
    <div class="alert alert-ok"><c:out value="${message}"/></div>
    <c:remove var="message" scope="session"/>
</c:if>
<c:if test="${not empty error}">
    <div class="alert alert-error"><c:out value="${error}"/></div>
    <c:remove var="error" scope="session"/>
</c:if>
