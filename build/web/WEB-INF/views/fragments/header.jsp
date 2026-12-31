<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" scope="request"/>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UniHustle - <c:out value="${param.title}"/></title>
    <link rel="stylesheet" href="${ctx}/css/style.css">
</head>
<body>
<header class="navbar">
    <div class="navbar-brand">UNIHUSTLE |
        <c:choose>
            <c:when test="${sessionScope.role == 'admin'}">ADMIN PORTAL</c:when>
            <c:when test="${sessionScope.role == 'employer'}">EMPLOYER PORTAL</c:when>
            <c:when test="${sessionScope.role == 'employee'}">EMPLOYEE PORTAL</c:when>
            <c:otherwise>PORTAL</c:otherwise>
        </c:choose>
    </div>
    <div class="nav-links">
        <c:if test="${not empty sessionScope.role}">
            <span class="nav-user">Hi, <c:out value="${sessionScope.userName}"/></span>
            <a href="${ctx}/dashboard" class="nav-link">Dashboard</a>
            <c:if test="${sessionScope.role == 'employee'}">
                <a href="${ctx}/employee/jobs" class="nav-link">Browse Jobs</a>
                <a href="${ctx}/employee/applications" class="nav-link">My Applications</a>
            </c:if>
            <c:if test="${sessionScope.role == 'employer'}">
                <a href="${ctx}/employer/postJob" class="nav-link">Post Job</a>
            </c:if>
            <a href="${ctx}/logout" class="logout-btn">Logout</a>
        </c:if>
    </div>
</header>
<main class="main-container ${param.layout}">
<c:if test="${not empty sessionScope.flash}">
    <div class="alert alert-${sessionScope.flashType}"><c:out value="${sessionScope.flash}"/></div>
    <c:remove var="flash" scope="session"/>
    <c:remove var="flashType" scope="session"/>
</c:if>
