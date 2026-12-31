<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- footer.jsp - closes the tags that header.jsp opened --%>
<c:choose>
    <c:when test="${sessionScope.role == 'employer' || sessionScope.role == 'admin'}">
            </main>
        </div>
    </c:when>
    <c:otherwise>
        </main>
        <footer class="footer">
            <strong style="color:#12203e">unihustle</strong>
            <span>Student jobs, made simpler.</span>
            <span>&copy; 2026 UniHustle</span>
        </footer>
    </c:otherwise>
</c:choose>
</body>
</html>
