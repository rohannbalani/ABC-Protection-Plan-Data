<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<% request.setAttribute("pageTitle","Dashboard"); %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Dashboard - ABC Protection Plan</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
  <script src="${pageContext.request.contextPath}/js/validation.js"></script>
</head>
<body class="has-sidebar">
<button class="theme-fab" id="themeFab" onclick="toggleTheme()" title="Toggle theme">&#127769;</button>
<div class="app-layout">

<div class="sidebar">
  <div class="sidebar-brand">
    ABC Protection Plan
    <small>Customer Portal</small>
  </div>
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
    Welcome back, <strong>${sessionScope.loggedUser.fullName}</strong>
  </div>
</div>

    <div class="page-body">

      <%-- Alerts --%>
      <c:if test="${not empty param.error}">
        <div class="alert alert-error">${param.error}</div>
      </c:if>
      <c:if test="${not empty param.success}">
        <div class="alert alert-success">${param.success}</div>
      </c:if>

      <%-- Summary stat cards --%>
      <div class="stats-grid">
        <div class="stat-card blue">
          <div class="stat-num">${totalDevices}</div>
          <div class="stat-label">Registered Devices</div>
          <div class="stat-sub">
            <a href="${pageContext.request.contextPath}/customer/registerProduct">+ Add device</a>
          </div>
        </div>
        <div class="stat-card green">
          <div class="stat-num">${totalClaims}</div>
          <div class="stat-label">Total Claims Filed</div>
          <div class="stat-sub">${approvedClaims} approved</div>
        </div>
        <div class="stat-card orange">
          <div class="stat-num">${pendingClaims}</div>
          <div class="stat-label">Claims Pending Review</div>
        </div>
        <div class="stat-card purple">
          <div class="stat-num">${expiringDevices}</div>
          <div class="stat-label">Devices Expiring Soon</div>
          <div class="stat-sub">
            <a href="${pageContext.request.contextPath}/customer/warranty">View status</a>
          </div>
        </div>
      </div>

      <div style="display:grid;grid-template-columns:2fr 1fr;gap:20px;flex-wrap:wrap;">

        <%-- Registered Devices + Claims --%>
        <div>
          <div class="card">
            <div class="card-header">
              <h2>My Registered Devices</h2>
              <a href="${pageContext.request.contextPath}/customer/registerProduct"
                 class="btn btn-primary btn-sm">+ Register Device</a>
            </div>

            <c:choose>
              <c:when test="${empty productClaimsMap}">
                <div class="alert alert-info">
                  No devices registered yet.
                  <a href="${pageContext.request.contextPath}/customer/registerProduct">
                    Register your first device
                  </a>
                </div>
              </c:when>
              <c:otherwise>
                <c:forEach var="entry" items="${productClaimsMap}">
                  <div class="device-card">
                    <div style="display:flex;justify-content:space-between;align-items:flex-start;
                                flex-wrap:wrap;gap:8px;">
                      <div>
                        <h3>${entry.key.productName}</h3>
                        <p style="color:var(--text-muted);font-size:0.82rem;margin-top:3px;">
                          S/N: <strong>${entry.key.serialNo}</strong>
                          &nbsp;|&nbsp;
                          Purchased: <fmt:formatDate value="${entry.key.purchaseDate}" pattern="MMM dd, yyyy"/>
                          &nbsp;|&nbsp;
                          Since: <fmt:formatDate value="${entry.key.registeredAt}" pattern="MMM dd, yyyy"/>
                        </p>
                      </div>
                      <span class="badge badge-info">
                        ${entry.value.size()} / 3 claims
                      </span>
                    </div>

                    <div style="margin-top:12px;">
                      <c:choose>
                        <c:when test="${empty entry.value}">
                          <p style="color:var(--text-muted);font-size:0.84rem;font-style:italic;">
                            No claims submitted for this device.
                          </p>
                        </c:when>
                        <c:otherwise>
                          <div class="table-wrap">
                            <table>
                              <thead>
                                <tr>
                                  <th>Claim Date</th>
                                  <th>Description</th>
                                  <th>Status</th>
                                  <th>Submitted</th>
                                </tr>
                              </thead>
                              <tbody>
                                <c:forEach var="claim" items="${entry.value}">
                                  <tr>
                                    <td><fmt:formatDate value="${claim.dateOfClaim}" pattern="MMM dd, yyyy"/></td>
                                    <td style="max-width:200px;">${claim.description}</td>
                                    <td><span class="badge badge-${claim.status}">${claim.status}</span></td>
                                    <td><fmt:formatDate value="${claim.submittedAt}" pattern="MMM dd, yyyy"/></td>
                                  </tr>
                                </c:forEach>
                              </tbody>
                            </table>
                          </div>
                        </c:otherwise>
                      </c:choose>

                      <div style="margin-top:10px;">
                        <c:choose>
                          <c:when test="${entry.value.size() < 3}">
                            <a href="${pageContext.request.contextPath}/customer/addClaim?regId=${entry.key.regId}"
                               class="btn btn-success btn-sm">+ Submit Claim</a>
                          </c:when>
                          <c:otherwise>
                            <span class="badge badge-rejected">Claim Limit Reached (3/3)</span>
                          </c:otherwise>
                        </c:choose>
                        &nbsp;
                        <a href="${pageContext.request.contextPath}/customer/warranty"
                           class="btn btn-outline btn-sm">View Warranty</a>
                      </div>
                    </div>
                  </div>
                </c:forEach>
              </c:otherwise>
            </c:choose>
          </div>
        </div>

        <%-- Right column: Quick actions + Recent activity --%>
        <div>
          <div class="card">
            <div class="card-header"><h2>Quick Actions</h2></div>
            <div class="quick-actions">
              <a href="${pageContext.request.contextPath}/customer/registerProduct"
                 class="btn btn-primary btn-sm">Register a New Device</a>
              <a href="${pageContext.request.contextPath}/customer/warranty"
                 class="btn btn-outline btn-sm">Check Warranty Status</a>
            </div>
          </div>

          <div class="card">
            <div class="card-header"><h2>Account Info</h2></div>
            <table style="font-size:0.84rem;">
              <tr>
                <td style="color:var(--text-muted);padding:5px 10px 5px 0;">Name</td>
                <td><strong>${sessionScope.loggedUser.fullName}</strong></td>
              </tr>
              <tr>
                <td style="color:var(--text-muted);padding:5px 10px 5px 0;">Username</td>
                <td>${sessionScope.loggedUser.username}</td>
              </tr>
              <tr>
                <td style="color:var(--text-muted);padding:5px 10px 5px 0;">Email</td>
                <td>${sessionScope.loggedUser.email}</td>
              </tr>
              <tr>
                <td style="color:var(--text-muted);padding:5px 10px 5px 0;">Phone</td>
                <td>${sessionScope.loggedUser.cellphone}</td>
              </tr>
              <c:if test="${not empty sessionScope.loggedUser.address}">
              <tr>
                <td style="color:var(--text-muted);padding:5px 10px 5px 0;">Address</td>
                <td>${sessionScope.loggedUser.address}</td>
              </tr>
              </c:if>
            </table>
          </div>

          <div class="card">
            <div class="card-header"><h2>Recent Activity</h2></div>
            <ul class="activity-list">
              <c:choose>
                <c:when test="${empty recentActivity}">
                  <li>
                    <div class="activity-dot dot-device"></div>
                    <div>
                      <div class="activity-text">No activity yet.</div>
                    </div>
                  </li>
                </c:when>
                <c:otherwise>
                  <c:forEach var="act" items="${recentActivity}">
                    <li>
                      <div class="activity-dot dot-${act.status}"></div>
                      <div>
                        <div class="activity-text">
                          Claim for <strong>${act.productName}</strong>
                          &mdash; <span class="badge badge-${act.status}">${act.status}</span>
                        </div>
                        <div class="activity-time">
                          <fmt:formatDate value="${act.submittedAt}" pattern="MMM dd, yyyy"/>
                        </div>
                      </div>
                    </li>
                  </c:forEach>
                </c:otherwise>
              </c:choose>
            </ul>
          </div>
        </div>

      </div>
    </div>
  </div>
</div>
</body>
</html>
