<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% request.setAttribute("pageTitle","Products"); %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Add Product - ABC Admin</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
  <script src="${pageContext.request.contextPath}/js/validation.js"></script>
</head>
<body class="has-sidebar">
<button class="theme-fab" id="themeFab" onclick="toggleTheme()" title="Toggle theme">&#x1F319;</button>
<div class="app-layout">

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

<div class="topbar">
  <div class="topbar-title">${pageTitle}</div>
  <div class="topbar-right">
    <span style="font-size:0.85rem;color:var(--text-muted);">${sessionScope.loggedUser.username}</span>
  </div>
</div>

    <div class="page-body">
      <div class="card" style="max-width:560px;">
        <div class="card-header">
          <h2>Add New Product to Catalog</h2>
        </div>
        <p style="color:var(--text-muted);font-size:0.88rem;margin-bottom:18px;">
          Products added here will appear in the customer device registration dropdown.
        </p>

        <c:if test="${not empty error}"><div class="alert alert-error">${error}</div></c:if>

        <form action="${pageContext.request.contextPath}/admin/addProduct"
              method="post" onsubmit="return validateAddProduct()">
          <div class="form-row">
            <div class="form-group">
              <label for="productName">Product Name *</label>
              <input type="text" id="productName" name="productName"
                     value="${param.productName}" placeholder="e.g. Samsung QLED TV">
            </div>
            <div class="form-group">
              <label for="model">Model</label>
              <input type="text" id="model" name="model"
                     value="${param.model}" placeholder="e.g. QN65Q80C">
            </div>
          </div>
          <div class="form-group">
            <label for="category">Category</label>
            <select id="category" name="category">
              <option value="">-- Select Category --</option>
              <option ${param.category=='TV'?'selected':''}>TV</option>
              <option ${param.category=='Camera'?'selected':''}>Camera</option>
              <option ${param.category=='Cellphone'?'selected':''}>Cellphone</option>
              <option ${param.category=='Tablet'?'selected':''}>Tablet</option>
              <option ${param.category=='Audio'?'selected':''}>Audio</option>
              <option ${param.category=='Laptop'?'selected':''}>Laptop</option>
              <option ${param.category=='Gaming'?'selected':''}>Gaming</option>
              <option ${param.category=='Other'?'selected':''}>Other</option>
            </select>
          </div>
          <div class="form-group">
            <label for="description">Description</label>
            <textarea id="description" name="description"
                      placeholder="Optional product details...">${param.description}</textarea>
          </div>
          <div style="display:flex;gap:12px;">
            <button type="submit" class="btn btn-primary">Add to Catalog</button>
            <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-outline">Cancel</a>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>
</body>
</html>
