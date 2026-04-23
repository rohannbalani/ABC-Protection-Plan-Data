<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<% request.setAttribute("pageTitle","Register Device"); %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Register Device - ABC Protection Plan</title>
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
      <div class="card" style="max-width:580px;">
        <div class="card-header">
          <h2>Register a New Device</h2>
        </div>
        <p style="color:var(--text-muted);font-size:0.86rem;margin-bottom:18px;">
          Select your device from the catalog to activate the
          <strong>5-year ABC Protection Plan</strong> with up to 3 repair/replacement claims.
        </p>
        <c:if test="${not empty error}">
          <div class="alert alert-error">${error}</div>
        </c:if>
        <form action="${pageContext.request.contextPath}/customer/registerProduct"
              method="post" onsubmit="return validateRegisterProduct()">
          <div class="form-group">
            <label for="catalogId">Product *</label>
            <select id="catalogId" name="catalogId">
              <option value="">-- Select your device from catalog --</option>
              <c:forEach var="product" items="${productCatalog}">
                <option value="${product.catalogId}">
                  ${product.productName}
                  <c:if test="${not empty product.model}"> - ${product.model}</c:if>
                  <c:if test="${not empty product.category}"> (${product.category})</c:if>
                </option>
              </c:forEach>
            </select>
          </div>
          <div class="form-group">
            <label for="serialNo">Serial Number *</label>
            <input type="text" id="serialNo" name="serialNo"
                   value="${param.serialNo}" placeholder="e.g. SN-ABC-123456">
          </div>
          <div class="form-group">
            <label for="purchaseDate">Purchase Date *</label>
            <input type="date" id="purchaseDate" name="purchaseDate"
                   max="${today}" value="${param.purchaseDate}">
            <small>Protection plan covers 5 years from this date.</small>
          </div>
          <div style="display:flex;gap:12px;margin-top:6px;">
            <button type="submit" class="btn btn-primary">Register Device</button>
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
