<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>Địa chỉ của tôi - BánhKẹo</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/address.css">

</head>
<body>
<nav>
  <div class="nav-inner">
    <a class="logo" href="${pageContext.request.contextPath}/">Bánh Kẹo</a>
  </div>
</nav>

<div class="wrap">
  <div class="sidebar">
    <div class="menu-box">
      <div class="menu-section">Quản lý tài khoản</div>
      <a class="menu-link" href="${pageContext.request.contextPath}/account">Hồ sơ của tôi</a>
      <a class="menu-link active" href="${pageContext.request.contextPath}/address">Địa chỉ</a>
      <a class="menu-link" href="${pageContext.request.contextPath}/change-password">Đổi mật khẩu</a>
      <div class="menu-section">Đơn hàng</div>
      <a class="menu-link" href="${pageContext.request.contextPath}/orders">Đơn mua</a>
      <div class="menu-section">Khác</div>
      <a class="menu-link" href="${pageContext.request.contextPath}/logout.jsp">Đăng xuất</a>
    </div>
  </div>

  <div class="main">
    <div class="main-head">
      <h2>Địa chỉ của tôi</h2>
      <a class="btn-add" href="${pageContext.request.contextPath}/address-form?mode=add">+ Thêm địa chỉ mới</a>
    </div>
    <div class="main-body">
      <c:if test="${not empty sessionScope.errorAddress}">
        <div class="msg-err">${sessionScope.errorAddress}</div>
        <c:remove var="errorAddress" scope="session"/>
      </c:if>
      <c:if test="${not empty sessionScope.successAddress}">
        <div class="msg-ok">✓ ${sessionScope.successAddress}</div>
        <c:remove var="successAddress" scope="session"/>
      </c:if>

      <c:if test="${empty addresses}">
        <div class="empty">
          <div style="font-size:44px;margin-bottom:12px;">📍</div>
          <p>Bạn chưa có địa chỉ nào. Hãy thêm địa chỉ mới!</p>
        </div>
      </c:if>

      <c:forEach var="a" items="${addresses}">
        <div class="addr-item">
          <div class="addr-info">
            <div class="addr-name">
              ${a.fullName}
              <c:if test="${a.defaultAddr}">
                <span class="badge-default">Mặc định</span>
              </c:if>
            </div>
            <div class="addr-phone">${a.phone}</div>
            <div class="addr-line">${a.addressLine}</div>
          </div>
          <div class="addr-actions">
            <div class="action-links">
              <a href="${pageContext.request.contextPath}/address-form?mode=edit&id=${a.addressID}">Cập nhật</a>
              <span class="sep">|</span>
              <form method="post" action="${pageContext.request.contextPath}/address" style="display:inline"
                    onsubmit="return confirm('Xóa địa chỉ này?')">
                <input type="hidden" name="action" value="delete"/>
                <input type="hidden" name="id" value="${a.addressID}"/>
                <button type="submit">Xóa</button>
              </form>
            </div>
            <c:choose>
              <c:when test="${a.defaultAddr}">
                <button class="btn-default" disabled>Địa chỉ mặc định</button>
              </c:when>
              <c:otherwise>
                <form method="post" action="${pageContext.request.contextPath}/address">
                  <input type="hidden" name="action" value="setDefault"/>
                  <input type="hidden" name="id" value="${a.addressID}"/>
                  <button class="btn-default" type="submit">Thiết lập mặc định</button>
                </form>
              </c:otherwise>
            </c:choose>
          </div>
        </div>
      </c:forEach>
    </div>
  </div>
</div>
</body>
</html>
