<%@ page contentType="text/html; charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"/>
<title>Lỗi hệ thống</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/error.css">

</head>
<body>
<div class="card">
  <div class="icon">⚠️</div>
  <h2>Có lỗi xảy ra</h2>
  <p>Hệ thống gặp sự cố. Vui lòng thử lại sau.</p>
  <% if (exception != null) { %>
    <div class="err-detail">${pageContext.exception.message}</div>
  <% } %>
  <a href="${pageContext.request.contextPath}/products">← Về trang chủ</a>
</div>
</body>
</html>
