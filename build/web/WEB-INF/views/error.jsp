<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp"><jsp:param name="title" value="Error"/></jsp:include>
<div class="welcome-card">
    <div>
        <h2>Oops, something went wrong</h2>
        <p>The page you requested is unavailable, or you do not have permission to view it.</p>
    </div>
    <a href="${ctx}/dashboard" class="btn-action">Back to Dashboard</a>
</div>
<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>
