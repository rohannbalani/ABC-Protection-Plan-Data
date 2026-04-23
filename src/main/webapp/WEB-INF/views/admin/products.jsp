<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% request.setAttribute("pageTitle","Products"); %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Product Catalog - ABC Admin</title>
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
      <c:if test="${not empty param.success}">
        <div class="alert alert-success">${param.success}</div>
      </c:if>
      <c:if test="${not empty param.error}">
        <div class="alert alert-error">${param.error}</div>
      </c:if>

      <div class="card">
        <div class="card-header">
          <h2>Product Catalog</h2>
          <a href="${pageContext.request.contextPath}/admin/addProduct" class="btn btn-primary btn-sm">
            + Add New Product
          </a>
        </div>

        <%-- Search + Filter bar --%>
        <div class="search-bar">
          <form action="${pageContext.request.contextPath}/admin/products" method="get"
                style="display:flex;gap:10px;flex:1;flex-wrap:wrap;align-items:center;">
            <input type="text" name="search" value="${param.search}"
                   placeholder="Search by name or model..." style="flex:1;min-width:160px;">
            <select name="category">
              <option value="">All Categories</option>
              <option value="TV"         ${param.category=='TV'?'selected':''}>TV</option>
              <option value="Camera"     ${param.category=='Camera'?'selected':''}>Camera</option>
              <option value="Cellphone"  ${param.category=='Cellphone'?'selected':''}>Cellphone</option>
              <option value="Tablet"     ${param.category=='Tablet'?'selected':''}>Tablet</option>
              <option value="Audio"      ${param.category=='Audio'?'selected':''}>Audio</option>
              <option value="Laptop"     ${param.category=='Laptop'?'selected':''}>Laptop</option>
              <option value="Gaming"     ${param.category=='Gaming'?'selected':''}>Gaming</option>
              <option value="Other"      ${param.category=='Other'?'selected':''}>Other</option>
            </select>
            <button type="submit" class="btn btn-primary btn-sm">Search</button>
            <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-outline btn-sm">Clear</a>
          </form>
        </div>

        <c:if test="${not empty param.search or not empty param.category}">
          <div class="alert alert-info">
            Showing filtered results: <strong>${catalogList.size()}</strong> product(s) found.
          </div>
        </c:if>

        <div class="table-wrap">
          <table id="productsTable">
            <thead>
              <tr>
                <th onclick="sortTable('productsTable',0)" style="cursor:pointer">#</th>
                <th onclick="sortTable('productsTable',1)" style="cursor:pointer">Product Name</th>
                <th onclick="sortTable('productsTable',2)" style="cursor:pointer">Model</th>
                <th onclick="sortTable('productsTable',3)" style="cursor:pointer">Category</th>
                <th>Description</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="p" items="${catalogList}" varStatus="st">
                <tr>
                  <td>${st.count}</td>
                  <td><strong>${p.productName}</strong></td>
                  <td style="color:var(--text-muted);">${not empty p.model ? p.model : '-'}</td>
                  <td>
                    <c:if test="${not empty p.category}">
                      <span class="badge badge-info">${p.category}</span>
                    </c:if>
                  </td>
                  <td style="color:var(--text-muted);font-size:0.85rem;">
                    ${not empty p.description ? p.description : '-'}
                  </td>
                </tr>
              </c:forEach>
              <c:if test="${empty catalogList}">
                <tr><td colspan="5" style="text-align:center;color:var(--text-muted);padding:24px;">
                  No products found. <a href="${pageContext.request.contextPath}/admin/addProduct">Add one now.</a>
                </td></tr>
              </c:if>
            </tbody>
          </table>
        </div>
        <p style="color:var(--text-muted);font-size:0.82rem;margin-top:10px;">
          Total: ${catalogList.size()} product(s) in catalog
        </p>
      </div>
    </div>
  </div>
</div>
</body>
</html>
