<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% request.setAttribute("pageTitle","Dashboard"); %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Dashboard - ABC Admin</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
  <script src="${pageContext.request.contextPath}/js/validation.js"></script>
</head>
<body class="has-sidebar">
<button class="theme-fab" id="themeFab" onclick="toggleTheme()" title="Toggle theme">&#x1F319;</button>
<div class="app-layout">

<%-- Admin Sidebar - included in every admin page --%>
<div class="sidebar">
  <div class="sidebar-brand">
    ABC Protection Plan
    <small>Admin Panel</small>
  </div>
  <nav class="sidebar-nav">
    <div class="nav-section">Main</div>
    <a href="${pageContext.request.contextPath}/admin/dashboard"
       class="${pageTitle == 'Dashboard' ? 'active' : ''}">
      <span class="nav-icon">&#x1F4CA;</span> Dashboard</a>
    <div class="nav-section">Management</div>
    <a href="${pageContext.request.contextPath}/admin/users"
       class="${pageTitle == 'Users' ? 'active' : ''}">
      <span class="nav-icon">&#x1F465;</span> Manage Users</a>
    <a href="${pageContext.request.contextPath}/admin/products"
       class="${pageTitle == 'Products' ? 'active' : ''}">
      <span class="nav-icon">&#x1F4E6;</span> Product Catalog</a>
    <a href="${pageContext.request.contextPath}/admin/claims"
       class="${pageTitle == 'Claims' ? 'active' : ''}">
      <span class="nav-icon">&#x1F4CB;</span> Review Claims</a>
    <div class="nav-section">Reports</div>
    <a href="${pageContext.request.contextPath}/admin/reports"
       class="${pageTitle == 'Reports' ? 'active' : ''}">
      <span class="nav-icon">&#x1F4C4;</span> Full Report</a>
    <a href="${pageContext.request.contextPath}/admin/analytics"
       class="${pageTitle == 'Analytics' ? 'active' : ''}">
      <span class="nav-icon">&#x1F4C8;</span> Analytics</a>
  </nav>
  <div class="sidebar-footer">
    Logged in as <strong>${sessionScope.loggedUser.username}</strong><br>
    <a href="${pageContext.request.contextPath}/logout">Sign Out</a>
  </div>
</div>

  <div class="app-content">

<%-- Admin Top Bar --%>
<div class="topbar">
  <div class="topbar-title">${pageTitle}</div>
  <div class="topbar-right">
    <span style="font-size:0.85rem;color:var(--text-muted);">${sessionScope.loggedUser.username}</span>
  </div>
</div>

    <div class="page-body">

      <c:if test="${not empty param.error}">
        <div class="alert alert-error">${param.error}</div>
      </c:if>

      <div class="stats-grid">
        <div class="stat-card blue">
          <div class="stat-num">${totalUsers}</div>
          <div class="stat-label">Registered Customers</div>
        </div>
        <div class="stat-card green">
          <div class="stat-num">${totalProducts}</div>
          <div class="stat-label">Registered Devices</div>
        </div>
        <div class="stat-card orange">
          <div class="stat-num">${pendingClaims}</div>
          <div class="stat-label">Pending Claims</div>
        </div>
        <div class="stat-card red">
          <div class="stat-num">${totalClaims}</div>
          <div class="stat-label">Total Claims Filed</div>
        </div>
      </div>

      <div style="display:grid;grid-template-columns:1fr 1fr;gap:20px;flex-wrap:wrap;">
        <div class="card">
          <div class="card-header">
            <h2>Quick Actions</h2>
          </div>
          <div style="display:flex;flex-direction:column;gap:10px;">
            <a href="${pageContext.request.contextPath}/admin/addProduct" class="btn btn-primary">Add New Product to Catalog</a>
            <a href="${pageContext.request.contextPath}/admin/claims"     class="btn btn-outline">Review Pending Claims</a>
            <a href="${pageContext.request.contextPath}/admin/reports"    class="btn btn-outline">View Full Report</a>
            <a href="${pageContext.request.contextPath}/admin/analytics"  class="btn btn-outline">View Analytics</a>
          </div>
        </div>
        <div class="card">
          <div class="card-header">
            <h2>Quick Customer Search</h2>
          </div>
          <form action="${pageContext.request.contextPath}/admin/users" method="get">
            <div class="form-group">
              <label>Search by name, username, or email</label>
              <input type="text" name="search" placeholder="e.g. john or john@email.com">
            </div>
            <button type="submit" class="btn btn-primary">Search</button>
          </form>
        </div>
      </div>

    </div>
  </div>
</div>
</body>
</html>
