<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<% request.setAttribute("pageTitle","Warranty Status"); %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Warranty Status - ABC Protection Plan</title>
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
      <div class="card">
        <div class="card-header">
          <h2>Protection Plan and Warranty Status</h2>
        </div>
        <p style="color:var(--text-muted);font-size:0.86rem;margin-bottom:20px;">
          Each registered device is covered for <strong>5 years</strong> from purchase,
          with up to <strong>3 claims</strong> per device.
        </p>
        <c:if test="${not empty error}"><div class="alert alert-error">${error}</div></c:if>
        <c:choose>
          <c:when test="${empty warrantyList}">
            <div class="alert alert-info">
              No registered devices.
              <a href="${pageContext.request.contextPath}/customer/registerProduct">Register one now.</a>
            </div>
          </c:when>
          <c:otherwise>
            <div class="warranty-grid">
              <c:forEach var="w" items="${warrantyList}">
                <div class="device-card">
                  <h3>${w.productName}</h3>
                  <p style="font-size:0.8rem;color:var(--text-muted);margin-bottom:10px;">
                    S/N: ${w.serialNo}
                  </p>
                  <table style="font-size:0.84rem;margin-bottom:10px;width:100%;">
                    <tr>
                      <td style="color:var(--text-muted);padding:4px 10px 4px 0;width:50%;">
                        Purchase Date
                      </td>
                      <td><fmt:formatDate value="${w.purchaseDate}" pattern="MMM dd, yyyy"/></td>
                    </tr>
                    <tr>
                      <td style="color:var(--text-muted);padding:4px 10px 4px 0;">Expiry Date</td>
                      <td><fmt:formatDate value="${w.expiryDate}" pattern="MMM dd, yyyy"/></td>
                    </tr>
                    <tr>
                      <td style="color:var(--text-muted);padding:4px 10px 4px 0;">Days Remaining</td>
                      <td>
                        <c:choose>
                          <c:when test="${w.daysRemaining <= 0}">
                            <span style="color:#dc3545;font-weight:700;">Expired</span>
                          </c:when>
                          <c:otherwise>
                            <strong>${w.daysRemaining}</strong> days
                          </c:otherwise>
                        </c:choose>
                      </td>
                    </tr>
                    <tr>
                      <td style="color:var(--text-muted);padding:4px 10px 4px 0;">Claims Used</td>
                      <td>${w.claimCount} / 3</td>
                    </tr>
                  </table>

                  <p style="font-size:0.78rem;color:var(--text-muted);">
                    Plan usage: ${w.percentUsed}%
                  </p>
                  <div class="warranty-bar-wrap">
                    <div class="warranty-bar
                      <c:choose>
                        <c:when test="${w.percentUsed >= 90}">bar-red</c:when>
                        <c:when test="${w.percentUsed >= 70}">bar-yellow</c:when>
                        <c:otherwise>bar-green</c:otherwise>
                      </c:choose>"
                      style="width:${w.percentUsed}%;"></div>
                  </div>

                  <div style="margin-top:12px;display:flex;gap:7px;flex-wrap:wrap;">
                    <c:choose>
                      <c:when test="${w.daysRemaining <= 0}">
                        <span class="badge badge-rejected">Expired</span>
                      </c:when>
                      <c:when test="${w.daysRemaining <= 180}">
                        <span class="badge badge-pending">Expiring Soon</span>
                      </c:when>
                      <c:otherwise>
                        <span class="badge badge-approved">Active</span>
                      </c:otherwise>
                    </c:choose>
                    <c:if test="${w.claimCount >= 3}">
                      <span class="badge badge-rejected">Claims Exhausted</span>
                    </c:if>
                    <c:if test="${w.claimCount < 3 and w.daysRemaining > 0}">
                      <span class="badge badge-info">${3 - w.claimCount} claim(s) left</span>
                    </c:if>
                  </div>
                </div>
              </c:forEach>
            </div>
          </c:otherwise>
        </c:choose>
      </div>
    </div>
  </div>
</div>
</body>
</html>
