<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Redirect all root requests to the login page
    response.sendRedirect(request.getContextPath() + "/login");
%>
