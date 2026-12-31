<%-- 
    Document   : profile
    Created on : Jan 1, 2027, 1:45:14 AM
    Author     : Hamzah KA
--%>

<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<jsp:include page="/WEB-INF/views/fragments/header.jsp">
    <jsp:param name="title" value="My profile"/>
    <jsp:param name="active" value="profile"/>
</jsp:include>

<div class="eyebrow">Account</div>
<h1>My profile</h1>
<p class="subtitle">View your details, change your picture and keep your account up to date.</p>

<div class="profile-grid">

    <%-- ===== LEFT: picture + upload ===== --%>
    <div class="card">
        <c:choose>
            <c:when test="${profile.hasPhoto}">
                <img class="avatar" src="${ctx}/photo" alt="Profile picture">
            </c:when>
            <c:otherwise>
                <%-- No picture yet: show the first letter of the name --%>
                <div class="avatar-empty"><c:out value="${fn:toUpperCase(fn:substring(profile.name, 0, 1))}"/></div>
            </c:otherwise>
        </c:choose>

        <div class="profile-name"><c:out value="${profile.name}"/></div>
        <div class="profile-role">
            <span class="role-badge">${profile.role == 'admin' ? 'Administrator' : (profile.role == 'employer' ? 'Employer' : 'Student')}</span>
        </div>

        <form method="post" action="${ctx}/photo" enctype="multipart/form-data">
            <div class="field">
                <label>Change picture (JPG, PNG or GIF, max 2 MB)</label>
                <input class="input" type="file" name="photo" accept="image/jpeg,image/png,image/gif" required>
            </div>
            <button class="btn" type="submit">Upload picture</button>
        </form>
    </div>

    <%-- ===== RIGHT: information + password ===== --%>
    <div>
        <div class="card" style="margin-bottom:24px">
            <div class="section-title" style="margin-top:0">Account information</div>
            <form method="post" action="${ctx}/profile">
                <input type="hidden" name="action" value="info">
                <div class="form-row">
                    <div class="field">
                        <label>User ID</label>
                        <input class="input" type="text" value="${profile.userId}" disabled>
                    </div>
                    <div class="field">
                        <label>Role</label>
                        <input class="input" type="text" value="${profile.role}" disabled>
                    </div>
                </div>
                <div class="field">
                    <label>Full name</label>
                    <input class="input" type="text" name="name" maxlength="120" value="<c:out value='${profile.name}'/>" required>
                </div>
                <div class="field">
                    <label>Email</label>
                    <input class="input" type="email" name="email" maxlength="255" value="<c:out value='${profile.email}'/>" required>
                </div>
                <button class="btn" type="submit">Save changes</button>
            </form>
        </div>

        <div class="card">
            <div class="section-title" style="margin-top:0">Change password</div>
            <form method="post" action="${ctx}/profile">
                <input type="hidden" name="action" value="password">
                <div class="field">
                    <label>Current password</label>
                    <input class="input" type="password" name="currentPassword" required>
                </div>
                <div class="form-row">
                    <div class="field">
                        <label>New password</label>
                        <input class="input" type="password" name="newPassword" placeholder="At least 6 characters" required>
                    </div>
                    <div class="field">
                        <label>Confirm new password</label>
                        <input class="input" type="password" name="confirmPassword" required>
                    </div>
                </div>
                <button class="btn" type="submit">Change password</button>
            </form>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/fragments/footer.jsp"/>