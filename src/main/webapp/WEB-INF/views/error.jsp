<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Error - ABC Protection Plan</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
  <script src="${pageContext.request.contextPath}/js/validation.js"></script>
</head>
<body>
<button class="theme-fab" id="themeFab" onclick="toggleTheme()" title="Toggle dark/light mode">&#127769;</button>
<div class="auth-wrapper">
  <div class="auth-box" style="width:440px;text-align:center;">
    <h1 style="color:#dc3545;">Something Went Wrong</h1>
    <p class="auth-subtitle">An error occurred. Please try again.</p>
    <div style="display:flex;gap:12px;justify-content:center;margin-top:20px;">
      <a href="${pageContext.request.contextPath}/login" class="btn btn-primary">Back to Login</a>
      <a href="javascript:history.back()" class="btn btn-outline">Go Back</a>
    </div>
  </div>
</div>
</body>
</html>
