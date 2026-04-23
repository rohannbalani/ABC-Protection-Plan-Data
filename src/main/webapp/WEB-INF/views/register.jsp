<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Register - ABC Protection Plan</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
  <script src="${pageContext.request.contextPath}/js/validation.js"></script>
</head>
<body>
<button class="theme-fab" id="themeFab" onclick="toggleTheme()" title="Toggle dark/light mode">&#127769;</button>
<div class="auth-wrapper">
  <div class="auth-box" style="width:500px;">
    <h1>Create Account</h1>
    <p class="auth-subtitle">Join the ABC 5-Year Protection Plan</p>

    <c:if test="${not empty error}">
      <div class="alert alert-error">${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/register" method="post"
          onsubmit="return validateRegister()">
      <div class="form-row">
        <div class="form-group">
          <label for="username">Username *</label>
          <input type="text" id="username" name="username"
                 value="${param.username}" placeholder="Min 3 characters">
        </div>
        <div class="form-group">
          <label for="password">Password *</label>
          <input type="password" id="password" name="password" placeholder="Min 6 characters">
        </div>
      </div>
      <div class="form-group">
        <label for="fullName">Full Name *</label>
        <input type="text" id="fullName" name="fullName"
               value="${param.fullName}" placeholder="Your full name">
      </div>
      <div class="form-row">
        <div class="form-group">
          <label for="email">Email Address *</label>
          <input type="email" id="email" name="email"
                 value="${param.email}" placeholder="you@example.com">
        </div>
        <div class="form-group">
          <label for="cellphone">Cellphone *</label>
          <input type="text" id="cellphone" name="cellphone"
                 value="${param.cellphone}" placeholder="10-15 digits">
        </div>
      </div>
      <div class="form-group">
        <label for="address">Address</label>
        <input type="text" id="address" name="address"
               value="${param.address}" placeholder="Street, City, Province">
      </div>
      <button type="submit" class="btn btn-primary"
              style="width:100%;margin-top:8px;justify-content:center;">
        Create Account
      </button>
    </form>

    <p style="text-align:center;margin-top:16px;color:var(--text-muted);font-size:0.86rem;">
      Already registered? <a href="${pageContext.request.contextPath}/login">Sign in</a>
    </p>
  </div>
</div>
</body>
</html>
