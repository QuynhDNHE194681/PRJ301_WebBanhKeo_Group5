<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fn" uri="jakarta.tags.functions"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>Hồ sơ của tôi - BánhKẹo</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/account.css">

</head>
<body>
<nav>
  <div class="nav-inner">
    <a class="logo" href="${pageContext.request.contextPath}/">Bánh Kẹo</a>
    <div class="nav-r">
      <a href="${pageContext.request.contextPath}/products">Mua sắm</a>
      <a href="${pageContext.request.contextPath}/cart">Giỏ hàng</a>
    </div>
  </div>
</nav>

<div class="wrap">
  <!-- SIDEBAR -->
  <div class="sidebar">
    <div class="user-box">
      <div class="avatar-lg">
        <c:choose>
          <c:when test="${not empty user.fullName}">${fn:toUpperCase(fn:substring(user.fullName,0,1))}</c:when>
          <c:otherwise>U</c:otherwise>
        </c:choose>
      </div>
      <div>
        <div class="user-name">${user.fullName}</div>
        <div class="user-edit">${user.email}</div>
      </div>
    </div>
    <div class="menu-box">
      <div class="menu-section">Quản lý tài khoản</div>
      <a class="menu-link active" href="${pageContext.request.contextPath}/account">Hồ sơ của tôi</a>
      <a class="menu-link" href="${pageContext.request.contextPath}/address">Địa chỉ</a>
      <a class="menu-link" href="${pageContext.request.contextPath}/change-password">Đổi mật khẩu</a>
      <div class="menu-section">Đơn hàng</div>
      <a class="menu-link" href="${pageContext.request.contextPath}/orders">Đơn mua</a>
      <div class="menu-section">Khác</div>
      <a class="menu-link" href="${pageContext.request.contextPath}/logout.jsp">Đăng xuất</a>
    </div>
  </div>

  <!-- MAIN -->
  <div class="main">
    <div class="main-head">
      <h2>Hồ sơ của tôi</h2>
      <p>Quản lý thông tin hồ sơ để bảo mật tài khoản</p>
    </div>
    <div class="main-body">
      <c:if test="${not empty sessionScope.errorProfile}">
        <div class="msg-err">${sessionScope.errorProfile}</div>
        <c:remove var="errorProfile" scope="session"/>
      </c:if>
      <c:if test="${not empty sessionScope.successProfile}">
        <div class="msg-ok">✓ ${sessionScope.successProfile}</div>
        <c:remove var="successProfile" scope="session"/>
      </c:if>

      <form method="post" action="${pageContext.request.contextPath}/account-update">
        <div class="form-grid">
          <div class="field-group">
            <label>Họ và tên</label>
            <input type="text" name="fullName" value="${user.fullName}" placeholder="Nhập họ tên"/>
          </div>
          <div class="field-group">
            <label>Tên đăng nhập</label>
            <input type="text" name="username" value="${user.userName}" readonly title="Không thể thay đổi"/>
          </div>
          <div class="field-group">
            <label>Email</label>
            <input type="email" name="email" value="${user.email}" readonly title="Không thể thay đổi"/>
          </div>
          <div class="field-group">
            <label>Số điện thoại</label>
            <input type="text" name="phone" value="${user.phone}" placeholder="09xxxxxxxx"/>
          </div>
        </div>
        <button type="submit" class="btn-save">Lưu thay đổi</button>
      </form>
    </div>
  </div>
</div>
</body>
</html>
