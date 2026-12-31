<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp">
    <jsp:param name="title" value="Error"/>
    <jsp:param name="active" value=""/>
</jsp:include>
<div class="card auth-card">
    <div class="eyebrow">Something went wrong</div>
    <h1>Page not available</h1>
    <p class="subtitle">The page does not exist, or you are not allowed to open it.</p>
    <a class="btn" href="${ctx}/dashboard">Back to dashboard</a>
</div>
<%-- TEMPORARY for debugging: delete this block before submitting --%>
<c:set var="ex" value="${requestScope['javax.servlet.error.exception']}"/>
<c:if test="${not empty ex}">
    <pre style="background:#fff;padding:16px;border:1px solid #dfe5ee;overflow:auto;white-space:pre-wrap"><c:out value="${ex}"/></pre>
</c:if>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>
