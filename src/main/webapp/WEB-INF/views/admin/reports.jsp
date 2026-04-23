<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<% request.setAttribute("pageTitle","Reports"); %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Full Report - ABC Admin</title>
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
      <div class="card" style="margin-bottom:16px;padding:14px 20px;">
        <div style="display:flex;gap:20px;flex-wrap:wrap;align-items:center;">
          <div>
            <span style="font-size:0.82rem;color:var(--text-muted);text-transform:uppercase;letter-spacing:0.5px;">Total Customers</span>
            <div style="font-size:1.4rem;font-weight:700;color:var(--primary);">${reportData.size()}</div>
          </div>
          <div>
            <span style="font-size:0.82rem;color:var(--text-muted);text-transform:uppercase;letter-spacing:0.5px;">Total Devices</span>
            <div style="font-size:1.4rem;font-weight:700;color:var(--primary);">${totalDevices}</div>
          </div>
          <div>
            <span style="font-size:0.82rem;color:var(--text-muted);text-transform:uppercase;letter-spacing:0.5px;">Total Claims</span>
            <div style="font-size:1.4rem;font-weight:700;color:var(--primary);">${totalClaimsReport}</div>
          </div>
          <div style="margin-left:auto;">
            <span style="font-size:0.78rem;color:var(--text-muted);">
              Generated: <fmt:formatDate value="<%= new java.util.Date() %>" pattern="MMM dd, yyyy HH:mm"/>
            </span>
          </div>
        </div>
      </div>

      <c:if test="${empty reportData}">
        <div class="alert alert-info">No data available yet.</div>
      </c:if>

      <c:forEach var="userEntry" items="${reportData}">
        <div class="report-user">
          <div class="report-user-header">
            <h3>${userEntry.key.fullName}
              <span style="font-weight:400;opacity:0.8;font-size:0.85rem;">
                (@${userEntry.key.username})
              </span>
            </h3>
            <p>
              Email: ${userEntry.key.email}
              &nbsp;|&nbsp;
              Phone: ${userEntry.key.cellphone}
              &nbsp;|&nbsp;
              <c:if test="${not empty userEntry.key.address}">
                Address: ${userEntry.key.address}
                &nbsp;|&nbsp;
              </c:if>
              Member since: <fmt:formatDate value="${userEntry.key.createdAt}" pattern="MMM dd, yyyy"/>
              &nbsp;|&nbsp;
              Devices: ${userEntry.value.size()}
            </p>
          </div>

          <c:choose>
            <c:when test="${empty userEntry.value}">
              <div class="report-no-data">No registered devices for this customer.</div>
            </c:when>
            <c:otherwise>
              <c:forEach var="prodEntry" items="${userEntry.value}">
                <div class="report-device">
                  <div class="report-device-header">
                    ${prodEntry.key.productName}
                    &nbsp;&mdash;&nbsp;
                    <code style="background:var(--surface2);padding:2px 7px;border-radius:4px;font-size:0.8rem;">
                      S/N: ${prodEntry.key.serialNo}
                    </code>
                    &nbsp;|&nbsp;
                    <span style="font-weight:400;color:var(--text-muted);">
                      Purchased: <fmt:formatDate value="${prodEntry.key.purchaseDate}" pattern="MMM dd, yyyy"/>
                      &nbsp;|&nbsp;
                      Registered: <fmt:formatDate value="${prodEntry.key.registeredAt}" pattern="MMM dd, yyyy"/>
                      &nbsp;|&nbsp;
                      Claims filed: <strong>${prodEntry.value.size()} / 3</strong>
                    </span>
                  </div>

                  <c:choose>
                    <c:when test="${empty prodEntry.value}">
                      <div style="padding:10px 14px;color:var(--text-muted);font-size:0.85rem;font-style:italic;">
                        No claims submitted for this device.
                      </div>
                    </c:when>
                    <c:otherwise>
                      <div class="table-wrap" style="margin:0;">
                        <table style="font-size:0.84rem;">
                          <thead>
                            <tr>
                              <th>Claim #</th>
                              <th>Claim Date</th>
                              <th>Submitted On</th>
                              <th>Description</th>
                              <th>Status</th>
                              <th>Last Updated</th>
                            </tr>
                          </thead>
                          <tbody>
                            <c:forEach var="claim" items="${prodEntry.value}">
                              <tr>
                                <td>#${claim.claimId}</td>
                                <td><fmt:formatDate value="${claim.dateOfClaim}" pattern="MMM dd, yyyy"/></td>
                                <td><fmt:formatDate value="${claim.submittedAt}" pattern="MMM dd, yyyy HH:mm"/></td>
                                <td style="max-width:240px;">${claim.description}</td>
                                <td><span class="badge badge-${claim.status}">${claim.status}</span></td>
                                <td style="color:var(--text-muted);">
                                  <fmt:formatDate value="${claim.updatedAt}" pattern="MMM dd, yyyy HH:mm"/>
                                </td>
                              </tr>
                            </c:forEach>
                          </tbody>
                        </table>
                      </div>
                    </c:otherwise>
                  </c:choose>
                </div>
              </c:forEach>
            </c:otherwise>
          </c:choose>
        </div>
      </c:forEach>
    </div>
  </div>
</div>
</body>
</html>
