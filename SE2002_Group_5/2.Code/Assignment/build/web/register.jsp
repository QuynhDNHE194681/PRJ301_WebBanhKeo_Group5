<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>Đăng ký - BánhKẹo</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/register.css">

</head>
<body>

<header>
  <a class="logo-h" href="${pageContext.request.contextPath}/">Bánh Kẹo</a>
  <div class="header-right">
    Đã có tài khoản?
    <a href="${pageContext.request.contextPath}/login">Đăng nhập</a>
  </div>
</header>

<div class="body-area">
  <div class="card">
    <h1>Đăng ký</h1>

    <c:if test="${not empty error}">
      <div class="msg-err">${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/register" method="post" autocomplete="on">
      <div class="form-group">
        <label>Họ và tên</label>
        <input type="text" name="fullName" placeholder="Nguyễn Văn A" required/>
      </div>
      <div class="row">
        <div class="form-group">
          <label>Tên đăng nhập</label>
          <input type="text" name="userName" placeholder="banhkeo123" required/>
        </div>
        <div class="form-group">
          <label>Email</label>
          <input type="email" name="email" placeholder="email@gmail.com" required/>
        </div>
      </div>
      <div class="form-group">
        <label>Mật khẩu</label>
        <input type="password" name="password" placeholder="Ít nhất 6 ký tự" required/>
      </div>
      <div class="form-group">
        <label>Xác nhận mật khẩu</label>
        <input type="password" name="confirm" placeholder="Nhập lại mật khẩu" required/>
      </div>

      <button class="btn-submit" type="submit">ĐĂNG KÝ</button>
    </form>

    <div class="terms">
      Bằng việc đăng ký, bạn đã đồng ý với
      <a href="#">Điều khoản dịch vụ</a> &amp; <a href="#">Chính sách bảo mật</a> của BánhKẹo.
    </div>

    <div class="login-link">
      Đã có tài khoản?
      <a href="${pageContext.request.contextPath}/login">Đăng nhập</a>
    </div>
  </div>
</div>

<footer>
  
  
  <div style="margin-top:8px;">© 2025 BánhKẹo. Tất cả các quyền được bảo lưu.</div>
</footer>
</body>
</html>
