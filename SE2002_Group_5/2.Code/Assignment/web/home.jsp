<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User u = (User) session.getAttribute("user");

    if (u == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    int roleId = u.getRoleID();
    if (roleId == 1) {
        response.sendRedirect(request.getContextPath() + "/admin-control");
        return;
    }
    if (roleId == 3) {
        response.sendRedirect(request.getContextPath() + "/staff");
        return;
    }

    String fullName = (u.getFullName() != null) ? u.getFullName().trim() : "Bạn";
    String[] parts = fullName.split("\\s+");
    String firstName = parts[parts.length - 1];
    char av = firstName.isEmpty() ? 'U' : Character.toUpperCase(firstName.charAt(0));
%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>Trang chủ – Tiệm Bánh Kẹo</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/home.css">

</head>
<body>

<!-- TOP BAR -->
<div class="top-bar"><div class="inner">
  <a href="${pageContext.request.contextPath}/account">👤 Tài khoản</a>
  <a href="${pageContext.request.contextPath}/orders">📦 Đơn hàng</a>
  <a href="${pageContext.request.contextPath}/logout.jsp">Đăng xuất</a>
</div></div>

<!-- NAV -->
<nav>
  <div class="nav-inner">
    <a class="logo" href="${pageContext.request.contextPath}/home">
      Bánh Kẹo
      <span>Ngọt ngào mỗi ngày</span>
    </a>
    <div class="search-wrap">
      <input class="search-input" type="text" id="searchBox" placeholder="Tìm sản phẩm bánh kẹo..."/>
      <button class="search-btn" onclick="doSearch()">🔍</button>
    </div>
    <div class="nav-icons">
      <a class="nav-icon" href="${pageContext.request.contextPath}/cart">🛒 Giỏ hàng</a>
    </div>
  </div>
</nav>

<!-- HERO -->
<div class="hero">
  <div class="hero-inner">
    <div class="hero-text">
      <div class="hero-greeting">👋 Xin chào, <%= firstName %>!</div>
      <h1 class="hero-title">Thiên đường<br/><span>Bánh & Kẹo</span><br/>chính hãng</h1>
      <p class="hero-sub">Hàng trăm loại bánh kẹo nhập khẩu & nội địa. Giao hàng nhanh, giá tốt – ngọt ngào mỗi ngày!</p>
      <div class="hero-btns">
        <a class="btn-primary" href="${pageContext.request.contextPath}/products">🛍 Mua sắm ngay</a>
        <a class="btn-outline" href="${pageContext.request.contextPath}/orders">📦 Đơn hàng của tôi</a>
      </div>
    </div>
    <div class="hero-emojis">🍬<br/>🍫🧁<br/>🍪🍩🎂</div>
  </div>
</div>

<!-- STATS -->
<div class="stats-bar">
  <div class="stats-inner">
    <div class="stat-item"><div class="stat-num">500+</div><div class="stat-label">Sản phẩm</div></div>
    <div class="stat-item"><div class="stat-num">5.000+</div><div class="stat-label">Khách hàng</div></div>
    <div class="stat-item"><div class="stat-num">4.9 ⭐</div><div class="stat-label">Đánh giá TB</div></div>
    <div class="stat-item"><div class="stat-num">24h</div><div class="stat-label">Giao hàng toàn quốc</div></div>
  </div>
</div>

<!-- DANH MỤC -->
<div class="section">
  <div class="section-header">
    <div class="section-title">📂 Danh mục nổi bật</div>
    <a class="see-all" href="${pageContext.request.contextPath}/products">Xem tất cả →</a>
  </div>
  <div class="cat-grid">
    <c:choose>
      <c:when test="${not empty categories}">
        <c:forEach var="cat" items="${categories}">
          <a class="cat-card" href="${pageContext.request.contextPath}/products?cid=${cat.categoryID}">
            <div class="cat-icon">🍬</div>
            <div class="cat-name">${cat.categoryName}</div>
          </a>
        </c:forEach>
      </c:when>
      <c:otherwise>
        <a class="cat-card" href="${pageContext.request.contextPath}/products"><div class="cat-icon">🍫</div><div class="cat-name">Chocolate</div></a>
        <a class="cat-card" href="${pageContext.request.contextPath}/products"><div class="cat-icon">🍭</div><div class="cat-name">Kẹo ngọt</div></a>
        <a class="cat-card" href="${pageContext.request.contextPath}/products"><div class="cat-icon">🍪</div><div class="cat-name">Bánh quy</div></a>
        <a class="cat-card" href="${pageContext.request.contextPath}/products"><div class="cat-icon">🧁</div><div class="cat-name">Bánh kem</div></a>
        <a class="cat-card" href="${pageContext.request.contextPath}/products"><div class="cat-icon">🍬</div><div class="cat-name">Kẹo dẻo</div></a>
        <a class="cat-card" href="${pageContext.request.contextPath}/products"><div class="cat-icon">🍩</div><div class="cat-name">Donut</div></a>
      </c:otherwise>
    </c:choose>
  </div>
</div>

<!-- TOP 5 BÁN CHẠY -->
<div class="section" style="margin-top:32px;">
  <div class="section-header">
    <div class="section-title">🔥 Top 5 sản phẩm bán chạy</div>
    <a class="see-all" href="${pageContext.request.contextPath}/products?sort=best_selling">Xem tất cả →</a>
  </div>
  <div class="product-grid">
    <c:choose>
      <c:when test="${not empty topProducts}">
        <c:forEach var="p" items="${topProducts}">
          <a class="product-card" href="${pageContext.request.contextPath}/product?id=${p.productID}">
            <div class="product-img">
              <span class="badge badge-hot">Bán chạy</span>
              <img src="${pageContext.request.contextPath}/${p.image}"
                   alt="${p.productName}"
                   onerror="this.onerror=null;this.outerHTML='&lt;span style=&quot;font-size:60px&quot;&gt;🍬&lt;/span&gt;'"/>
            </div>
            <div class="product-info">
              <div class="product-name">${p.productName}</div>
              <div class="product-price">
                <fmt:formatNumber value="${p.price}" type="number" groupingUsed="true"/>₫
              </div>
              <div class="product-meta">
                <span>
                  ⭐
                  <c:choose>
                    <c:when test="${p.reviewCount > 0}">
                      <fmt:formatNumber value="${p.avgRating}" minFractionDigits="1" maxFractionDigits="1"/>
                    </c:when>
                    <c:otherwise>Chưa có</c:otherwise>
                  </c:choose>
                </span>
                <span>Đã bán ${p.soldCount}</span>
              </div>
            </div>
          </a>
        </c:forEach>
      </c:when>
      <c:otherwise>
        <div style="grid-column:1/-1;text-align:center;padding:40px;background:#fff;border-radius:4px;">
          <div style="font-size:48px;margin-bottom:12px;">🍬</div>
          <p style="color:var(--muted);">
            Chưa có sản phẩm bán chạy.
            <a href="${pageContext.request.contextPath}/products" style="color:var(--sp);">Xem tất cả</a>
          </p>
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</div>

<!-- BANNER KHUYẾN MÃI -->
<div class="banner-strip">
  <div class="banner-inner">
    <div class="banner-txt">
      <h3>🎉 Ưu đãi đặc biệt hôm nay!</h3>
      <p>Giảm ngay 15% cho đơn hàng đầu tiên – Nhập mã <strong>NGOTNGAO</strong> khi thanh toán.</p>
    </div>
    <a class="btn-banner" href="${pageContext.request.contextPath}/products">Mua ngay</a>
  </div>
</div>

<!-- ĐẶC ĐIỂM NỔI BẬT -->
<div class="features">
  <div class="features-grid">
    <div class="feature-card">
      <div class="feature-icon">🚚</div>
      <div class="feature-title">Giao hàng nhanh</div>
      <div class="feature-desc">Giao trong 24h toàn quốc, miễn phí vận chuyển đơn trên 300.000₫</div>
    </div>
    <div class="feature-card">
      <div class="feature-icon">✅</div>
      <div class="feature-title">Hàng chính hãng</div>
      <div class="feature-desc">100% sản phẩm có nguồn gốc rõ ràng, đảm bảo chất lượng</div>
    </div>
    <div class="feature-card">
      <div class="feature-icon">💳</div>
      <div class="feature-title">Thanh toán dễ dàng</div>
      <div class="feature-desc">Hỗ trợ COD, chuyển khoản, ví điện tử – linh hoạt & an toàn</div>
    </div>
    <div class="feature-card">
      <div class="feature-icon">🔄</div>
      <div class="feature-title">Đổi trả 7 ngày</div>
      <div class="feature-desc">Không hài lòng? Đổi trả miễn phí trong 7 ngày kể từ ngày nhận</div>
    </div>
  </div>
</div>

<!-- FOOTER -->
<footer>
  <div class="footer-inner">
    <div class="footer-brand">
      <div class="logo-f">🍬 Bánh Kẹo</div>
      <p>Tiệm bánh kẹo trực tuyến hàng đầu Việt Nam.<br/>Ngọt ngào mỗi ngày – Chất lượng mỗi giờ.</p>
    </div>
    <div class="footer-col">
      <h4>Mua sắm</h4>
      <a href="${pageContext.request.contextPath}/products">Tất cả sản phẩm</a>
      <a href="${pageContext.request.contextPath}/products">Bánh</a>
      <a href="${pageContext.request.contextPath}/products">Kẹo</a>
      <a href="${pageContext.request.contextPath}/cart">Giỏ hàng</a>
    </div>
    <div class="footer-col">
      <h4>Hỗ trợ</h4>
      <a href="${pageContext.request.contextPath}/orders">Đơn hàng của tôi</a>
      <a href="${pageContext.request.contextPath}/account">Tài khoản</a>
      <a href="${pageContext.request.contextPath}/address">Địa chỉ giao hàng</a>
    </div>
  </div>
  <div class="footer-bottom">&copy; 2025 Tiệm Bánh Kẹo Online – Ngọt ngào mỗi ngày 🍬</div>
</footer>

<script>
    window.contextPath = '${pageContext.request.contextPath}';
</script>
<script src="${pageContext.request.contextPath}/js/home.js"></script>
</body>
</html>