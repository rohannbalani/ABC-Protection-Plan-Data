<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Login - ABC Protection Plan</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
  <script src="${pageContext.request.contextPath}/js/validation.js"></script>
</head>
<body>
<button class="theme-fab" id="themeFab" onclick="toggleTheme()" title="Toggle dark/light mode">&#127769;</button>
<div class="auth-wrapper">
  <div class="auth-box">
    <h1>ABC Protection Plan</h1>
    <p class="auth-subtitle">Sign in to manage your protection plan</p>

    <c:if test="${not empty error}">
      <div class="alert alert-error">${error}</div>
    </c:if>
    <c:if test="${not empty success}">
      <div class="alert alert-success">${success}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/login" method="post"
          onsubmit="return validateLogin()">
      <div class="form-group">
        <label for="username">Username</label>
        <input type="text" id="username" name="username"
               placeholder="Enter your username" autocomplete="username">
      </div>
      <div class="form-group">
        <label for="password">Password</label>
        <input type="password" id="password" name="password"
               placeholder="Enter your password" autocomplete="current-password">
      </div>
      <button type="submit" class="btn btn-primary" style="width:100%;margin-top:8px;justify-content:center;">
        Sign In
      </button>
    </form>

    <p style="text-align:center;margin-top:18px;color:var(--text-muted);font-size:0.86rem;">
      No account? <a href="${pageContext.request.contextPath}/register">Register here</a>
    </p>
    <p style="text-align:center;margin-top:10px;color:var(--text-muted);font-size:0.8rem;">
      Default admin: <strong>admin</strong> / <strong>Admin@123</strong>
    </p>
  </div>
</div>
</body>
</html>
