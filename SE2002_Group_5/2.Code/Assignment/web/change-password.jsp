<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>Đổi mật khẩu - BánhKẹo</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/change-password.css">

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
      <a class="menu-link" href="${pageContext.request.contextPath}/address">Địa chỉ</a>
      <a class="menu-link active" href="${pageContext.request.contextPath}/change-password">Đổi mật khẩu</a>
      <div class="menu-section">Đơn hàng</div>
      <a class="menu-link" href="${pageContext.request.contextPath}/orders">Đơn mua</a>
      <div class="menu-section">Khác</div>
      <a class="menu-link" href="${pageContext.request.contextPath}/logout.jsp">Đăng xuất</a>
    </div>
  </div>

  <div class="main">
    <div class="main-head">
      <h2>Đổi mật khẩu</h2>
      <p>Để bảo mật tài khoản, vui lòng không chia sẻ mật khẩu cho người khác</p>
    </div>
    <div class="main-body">
      <c:if test="${not empty sessionScope.errorPassword}">
        <div class="msg-err">${sessionScope.errorPassword}</div>
        <c:remove var="errorPassword" scope="session"/>
      </c:if>
      <c:if test="${not empty sessionScope.successPassword}">
        <div class="msg-ok">✓ ${sessionScope.successPassword}</div>
        <c:remove var="successPassword" scope="session"/>
      </c:if>

      <form method="post" action="${pageContext.request.contextPath}/change-password">
        <div class="field">
          <label>Mật khẩu hiện tại</label>
          <input type="password" name="oldPassword" placeholder="Nhập mật khẩu hiện tại" required/>
        </div>
        <div class="field">
          <label>Mật khẩu mới</label>
          <input type="password" name="newPassword" placeholder="Ít nhất 6 ký tự" required/>
          <div class="hint">Mật khẩu phải có ít nhất 6 ký tự</div>
        </div>
        <div class="field">
          <label>Xác nhận mật khẩu mới</label>
          <input type="password" name="confirmPassword" placeholder="Nhập lại mật khẩu mới" required/>
        </div>
        <button type="submit" class="btn-save">Xác nhận</button>
      </form>
    </div>
  </div>
</div>
</body>
</html>
