<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<% request.setAttribute("pageTitle","Claims"); %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Review Claims - ABC Admin</title>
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

      <div class="stats-grid" style="grid-template-columns:repeat(3,1fr);max-width:600px;">
        <div class="stat-card orange">
          <div class="stat-num">${pendingCount}</div>
          <div class="stat-label">Pending</div>
        </div>
        <div class="stat-card green">
          <div class="stat-num">${approvedCount}</div>
          <div class="stat-label">Approved</div>
        </div>
        <div class="stat-card red">
          <div class="stat-num">${rejectedCount}</div>
          <div class="stat-label">Rejected</div>
        </div>
      </div>

      <div class="card">
        <div class="card-header">
          <h2>All Claims</h2>
          <span style="color:var(--text-muted);font-size:0.85rem;">${claimList.size()} total</span>
        </div>

        <div class="table-wrap">
          <table id="claimsTable">
            <thead>
              <tr>
                <th>ID</th>
                <th onclick="sortTable('claimsTable',1)" style="cursor:pointer">Customer</th>
                <th onclick="sortTable('claimsTable',2)" style="cursor:pointer">Product</th>
                <th>Serial No</th>
                <th onclick="sortTable('claimsTable',4)" style="cursor:pointer">Claim Date</th>
                <th>Description</th>
                <th onclick="sortTable('claimsTable',6)" style="cursor:pointer">Submitted</th>
                <th onclick="sortTable('claimsTable',7)" style="cursor:pointer">Status</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="claim" items="${claimList}">
                <tr>
                  <td>#${claim.claimId}</td>
                  <td><strong>${claim.username}</strong></td>
                  <td>${claim.productName}</td>
                  <td style="color:var(--text-muted);font-size:0.82rem;">${claim.serialNo}</td>
                  <td><fmt:formatDate value="${claim.dateOfClaim}" pattern="MMM dd, yyyy"/></td>
                  <td style="max-width:180px;font-size:0.85rem;">${claim.description}</td>
                  <td style="font-size:0.85rem;white-space:nowrap;">
                    <fmt:formatDate value="${claim.submittedAt}" pattern="MMM dd, yyyy"/>
                  </td>
                  <td><span class="badge badge-${claim.status}">${claim.status}</span></td>
                  <td style="white-space:nowrap;">
                    <c:choose>
                      <c:when test="${claim.status eq 'pending'}">
                        <form action="${pageContext.request.contextPath}/admin/updateClaim"
                              method="post" style="display:inline;gap:4px;">
                          <input type="hidden" name="claimId" value="${claim.claimId}">
                          <button type="submit" name="status" value="approved"
                                  class="btn btn-success btn-xs"
                                  onclick="return confirm('Approve claim #${claim.claimId}?')">Approve</button>
                          <button type="submit" name="status" value="rejected"
                                  class="btn btn-danger btn-xs"
                                  onclick="return confirm('Reject claim #${claim.claimId}?')">Reject</button>
                        </form>
                      </c:when>
                      <c:otherwise>
                        <span style="color:var(--text-muted);font-size:0.82rem;">Resolved</span>
                      </c:otherwise>
                    </c:choose>
                  </td>
                </tr>
              </c:forEach>
              <c:if test="${empty claimList}">
                <tr><td colspan="9" style="text-align:center;color:var(--text-muted);padding:24px;">No claims found.</td></tr>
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
