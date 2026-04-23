<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<% request.setAttribute("pageTitle","Users"); %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Manage Users - ABC Admin</title>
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

      <div class="card">
        <div class="card-header">
          <h2>Customer Accounts</h2>
          <span style="color:var(--text-muted);font-size:0.85rem;">${userList.size()} record(s)</span>
        </div>

        <div class="search-bar">
          <form action="${pageContext.request.contextPath}/admin/users" method="get"
                style="display:flex;gap:10px;flex:1;flex-wrap:wrap;">
            <input type="text" name="search" value="${param.search}"
                   placeholder="Search name, username, or email..." style="flex:1;min-width:180px;">
            <button type="submit" class="btn btn-primary btn-sm">Search</button>
            <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-outline btn-sm">Clear</a>
          </form>
        </div>

        <c:if test="${not empty param.search}">
          <div class="alert alert-info">
            Showing results for: <strong>"${param.search}"</strong> - ${userList.size()} found
          </div>
        </c:if>

        <div class="table-wrap">
          <table id="usersTable">
            <thead>
              <tr>
                <th onclick="sortTable('usersTable',0)" style="cursor:pointer">#</th>
                <th onclick="sortTable('usersTable',1)" style="cursor:pointer">Username</th>
                <th onclick="sortTable('usersTable',2)" style="cursor:pointer">Full Name</th>
                <th onclick="sortTable('usersTable',3)" style="cursor:pointer">Email</th>
                <th>Cellphone</th>
                <th>Address</th>
                <th onclick="sortTable('usersTable',6)" style="cursor:pointer">Member Since</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="u" items="${userList}" varStatus="st">
                <tr>
                  <td>${st.count}</td>
                  <td><strong>${u.username}</strong></td>
                  <td>${u.fullName}</td>
                  <td>${u.email}</td>
                  <td>${u.cellphone}</td>
                  <td style="color:var(--text-muted);">${not empty u.address ? u.address : '-'}</td>
                  <td><fmt:formatDate value="${u.createdAt}" pattern="MMM dd, yyyy"/></td>
                </tr>
              </c:forEach>
              <c:if test="${empty userList}">
                <tr><td colspan="7" style="text-align:center;color:var(--text-muted);padding:24px;">
                  No customers found.
                </td></tr>
              </c:if>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </div>
</div>
</body>
</html>
