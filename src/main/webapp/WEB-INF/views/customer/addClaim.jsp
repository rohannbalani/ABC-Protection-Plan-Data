<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% request.setAttribute("pageTitle","Submit Claim"); %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Submit Claim - ABC Protection Plan</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
  <script src="${pageContext.request.contextPath}/js/validation.js"></script>
</head>
<body class="has-sidebar">
<button class="theme-fab" id="themeFab" onclick="toggleTheme()" title="Toggle theme">&#127769;</button>
<div class="app-layout">

<div class="sidebar">
  <div class="sidebar-brand">ABC Protection Plan<small>Customer Portal</small></div>
  <nav class="sidebar-nav">
    <div class="nav-section">Overview</div>
    <a href="${pageContext.request.contextPath}/customer/dashboard"
       class="${pageTitle == 'Dashboard' ? 'active' : ''}">
      <span class="nav-icon">&#9632;</span> Dashboard
    </a>
    <div class="nav-section">Devices</div>
    <a href="${pageContext.request.contextPath}/customer/registerProduct"
       class="${pageTitle == 'Register Device' ? 'active' : ''}">
      <span class="nav-icon">&#43;</span> Register Device
    </a>
    <a href="${pageContext.request.contextPath}/customer/warranty"
       class="${pageTitle == 'Warranty Status' ? 'active' : ''}">
      <span class="nav-icon">&#9679;</span> Warranty Status
    </a>
    <div class="nav-section">Claims</div>
    <a href="${pageContext.request.contextPath}/customer/dashboard"
       class="${pageTitle == 'My Claims' ? 'active' : ''}">
      <span class="nav-icon">&#9679;</span> My Claims
    </a>
  </nav>
  <div class="sidebar-footer">
    <strong>${sessionScope.loggedUser.fullName}</strong><br>
    ${sessionScope.loggedUser.email}<br>
    <a href="${pageContext.request.contextPath}/logout" style="margin-top:6px;display:inline-block;">
      Sign Out
    </a>
  </div>
</div>

  <div class="app-content">

<div class="topbar">
  <div class="topbar-title">${pageTitle}</div>
  <div class="topbar-right">
    <span>${sessionScope.loggedUser.fullName}</span>
  </div>
</div>

    <div class="page-body">
      <div class="card" style="max-width:600px;">
        <div class="card-header">
          <h2>Submit a Repair / Replacement Claim</h2>
        </div>
        <div class="alert alert-info">
          <strong>Device:</strong> ${productName}
          &nbsp;&mdash;&nbsp;
          <strong>S/N:</strong> ${serialNo}
        </div>
        <c:if test="${not empty error}">
          <div class="alert alert-error">${error}</div>
        </c:if>
        <form action="${pageContext.request.contextPath}/customer/addClaim"
              method="post" onsubmit="return validateClaim()">
          <input type="hidden" name="regId" value="${regId}">
          <div class="form-group">
            <label for="dateOfClaim">Date of Incident *</label>
            <input type="date" id="dateOfClaim" name="dateOfClaim" max="${today}">
          </div>
          <div class="form-group">
            <label for="description">Detailed Description of Issue *</label>
            <textarea id="description" name="description"
              placeholder="Describe the issue in detail. Include how damage occurred, symptoms, and what repair/replacement you need. Minimum 10 characters."></textarea>
          </div>
          <div class="alert alert-info" style="font-size:0.84rem;">
            Your claim will be reviewed by ABC staff within 3-5 business days.
            You can track status from your dashboard.
          </div>
          <div style="display:flex;gap:12px;margin-top:10px;">
            <button type="submit" class="btn btn-success">Submit Claim</button>
            <a href="${pageContext.request.contextPath}/customer/dashboard"
               class="btn btn-outline">Cancel</a>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>
</body>
</html>
