<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% request.setAttribute("pageTitle","Analytics"); %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Analytics - ABC Admin</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
  <script src="${pageContext.request.contextPath}/js/validation.js"></script>
  <style>
    .progress-wrap { background:var(--border); border-radius:8px; height:20px; margin:6px 0; overflow:hidden; }
    .progress-bar  { height:100%; border-radius:8px; display:flex; align-items:center;
                     padding:0 8px; font-size:0.75rem; color:white; font-weight:600; }
    .bar-blue   { background: linear-gradient(90deg,#1a3c5e,#2d6a9f); }
    .bar-green  { background: linear-gradient(90deg,#28a745,#5cb85c); }
    .bar-red    { background: linear-gradient(90deg,#dc3545,#e57373); }
    .bar-orange { background: linear-gradient(90deg,#fd7e14,#ffa94d); }
    .rank-row { display:flex; align-items:center; gap:10px; margin-bottom:10px; }
    .rank-label { width:140px; font-size:0.85rem; color:var(--text); white-space:nowrap;
                  overflow:hidden; text-overflow:ellipsis; }
    .rank-bar-wrap { flex:1; background:var(--border); border-radius:6px; height:16px; overflow:hidden; }
    .rank-bar { height:100%; border-radius:6px; background:linear-gradient(90deg,var(--primary),var(--accent)); }
    .rank-count { font-size:0.82rem; font-weight:700; color:var(--text-muted); min-width:24px; text-align:right; }
    .donut-section { display:flex; justify-content:center; gap:18px; flex-wrap:wrap; margin-top:10px; }
    .donut-item { text-align:center; }
    .donut-item .donut-num { font-size:1.6rem; font-weight:800; }
    .donut-item .donut-lbl { font-size:0.75rem; color:var(--text-muted); text-transform:uppercase; letter-spacing:0.5px; }
  </style>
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

      <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
      </c:if>

      <%-- Summary row --%>
      <div class="stats-grid">
        <div class="stat-card blue">
          <div class="stat-num">${totalUsers}</div>
          <div class="stat-label">Total Customers</div>
        </div>
        <div class="stat-card green">
          <div class="stat-num">${totalDevices}</div>
          <div class="stat-label">Registered Devices</div>
        </div>
        <div class="stat-card orange">
          <div class="stat-num">${totalClaims}</div>
          <div class="stat-label">Total Claims</div>
        </div>
        <div class="stat-card red">
          <div class="stat-num">${devicesAtLimit}</div>
          <div class="stat-label">Devices at Claim Limit</div>
        </div>
      </div>

      <div class="chart-grid">

        <%-- Claim Status Breakdown --%>
        <div class="chart-box">
          <h3>Claim Status Breakdown</h3>
          <div class="donut-section">
            <div class="donut-item">
              <div class="donut-num" style="color:#fd7e14;">${pending}</div>
              <div class="donut-lbl">Pending</div>
            </div>
            <div class="donut-item">
              <div class="donut-num" style="color:#28a745;">${approved}</div>
              <div class="donut-lbl">Approved</div>
            </div>
            <div class="donut-item">
              <div class="donut-num" style="color:#dc3545;">${rejected}</div>
              <div class="donut-lbl">Rejected</div>
            </div>
          </div>
          <div style="margin-top:18px;">
            <div style="font-size:0.82rem;color:var(--text-muted);margin-bottom:4px;">Approval Rate</div>
            <div class="progress-wrap">
              <div class="progress-bar bar-green" style="width:${approvalRate}%;">${approvalRate}%</div>
            </div>
            <div style="font-size:0.82rem;color:var(--text-muted);margin-bottom:4px;margin-top:10px;">Rejection Rate</div>
            <div class="progress-wrap">
              <div class="progress-bar bar-red" style="width:${rejectionRate}%;">${rejectionRate}%</div>
            </div>
          </div>
        </div>

        <%-- Top 5 Most Claimed Devices --%>
        <div class="chart-box">
          <h3>Top Claimed Devices</h3>
          <c:if test="${empty topProducts}">
            <p style="color:var(--text-muted);font-size:0.88rem;">No claims data yet.</p>
          </c:if>
          <c:forEach var="entry" items="${topProducts}">
            <div class="rank-row">
              <div class="rank-label" title="${entry.key}">${entry.key}</div>
              <div class="rank-bar-wrap">
                <div class="rank-bar"
                  style="width:${topProducts[0].value > 0 ? (entry.value * 100 / topProducts[0].value) : 0}%;">
                </div>
              </div>
              <div class="rank-count">${entry.value}</div>
            </div>
          </c:forEach>
        </div>

        <%-- Top 5 Most Active Customers --%>
        <div class="chart-box">
          <h3>Most Active Customers</h3>
          <c:if test="${empty topCustomers}">
            <p style="color:var(--text-muted);font-size:0.88rem;">No claims data yet.</p>
          </c:if>
          <c:forEach var="entry" items="${topCustomers}">
            <div class="rank-row">
              <div class="rank-label" title="${entry.key}">${entry.key}</div>
              <div class="rank-bar-wrap">
                <div class="rank-bar" style="background:linear-gradient(90deg,#28a745,#5cb85c);
                  width:${topCustomers[0].value > 0 ? (entry.value * 100 / topCustomers[0].value) : 0}%;">
                </div>
              </div>
              <div class="rank-count">${entry.value}</div>
            </div>
          </c:forEach>
        </div>

        <%-- Quick Facts --%>
        <div class="chart-box">
          <h3>Quick Facts</h3>
          <table style="font-size:0.88rem;">
            <tr>
              <td style="padding:7px 0;color:var(--text-muted);">Avg claims per device</td>
              <td style="text-align:right;font-weight:700;">
                <c:choose>
                  <c:when test="${totalDevices > 0}">
                    <fmt:formatNumber xmlns:fmt="http://java.sun.com/jsp/jstl/fmt"
                      value="${totalClaims / totalDevices}" maxFractionDigits="2"/>
                  </c:when>
                  <c:otherwise>0</c:otherwise>
                </c:choose>
              </td>
            </tr>
            <tr>
              <td style="padding:7px 0;color:var(--text-muted);">Devices at claim limit (3/3)</td>
              <td style="text-align:right;font-weight:700;color:#dc3545;">${devicesAtLimit}</td>
            </tr>
            <tr>
              <td style="padding:7px 0;color:var(--text-muted);">Total pending review</td>
              <td style="text-align:right;font-weight:700;color:#fd7e14;">${pending}</td>
            </tr>
            <tr>
              <td style="padding:7px 0;color:var(--text-muted);">Overall approval rate</td>
              <td style="text-align:right;font-weight:700;color:#28a745;">${approvalRate}%</td>
            </tr>
            <tr>
              <td style="padding:7px 0;color:var(--text-muted);">Avg devices per customer</td>
              <td style="text-align:right;font-weight:700;">
                <c:choose>
                  <c:when test="${totalUsers > 0}">
                    <fmt:formatNumber xmlns:fmt="http://java.sun.com/jsp/jstl/fmt"
                      value="${totalDevices / totalUsers}" maxFractionDigits="2"/>
                  </c:when>
                  <c:otherwise>0</c:otherwise>
                </c:choose>
              </td>
            </tr>
          </table>
        </div>

      </div>
    </div>
  </div>
</div>
</body>
</html>
