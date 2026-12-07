<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>Sản phẩm - BánhKẹo</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/products.css">

</head>
<body>
<div class="top-bar">
  <div class="inner">
    <a href="${pageContext.request.contextPath}/account">Tài khoản</a>
    <a href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
  </div>
</div>

<nav>
  <div class="nav-inner">
    <a class="logo" href="${pageContext.request.contextPath}/">Bánh Kẹo</a>

    <div class="search-wrap">
      <input class="search-input"
             type="text"
             id="searchBox"
             value="${q}"
             placeholder="Tìm sản phẩm bánh kẹo..."
             autocomplete="off"/>
      <button class="search-btn" type="button" onclick="doSearch()">🔍</button>
      <div id="suggestBox" class="suggest-box"></div>
    </div>

    <div class="nav-icons">
      <a class="nav-icon" href="${pageContext.request.contextPath}/cart">🛒 Giỏ hàng</a>
    </div>
  </div>
</nav>

<div class="breadcrumb">
  <a href="${pageContext.request.contextPath}/">Trang chủ</a> › Sản phẩm
</div>

<div class="wrap">
  <aside class="sidebar">
    <div class="sidebar-box">
      <h3>Danh mục</h3>

      <a class="cat-link ${empty selectedCid ? 'active' : ''}"
         href="${pageContext.request.contextPath}/products?q=${q}&min=${min}&max=${max}&sort=${sort}">
         Tất cả sản phẩm
      </a>

      <c:forEach var="c" items="${categories}">
        <a class="cat-link ${selectedCid == c.categoryID ? 'active' : ''}"
           href="${pageContext.request.contextPath}/products?cid=${c.categoryID}&q=${q}&min=${min}&max=${max}&sort=${sort}">
          ${c.categoryName}
        </a>
      </c:forEach>
    </div>

    <div class="sidebar-box">
      <h3>🔍 Lọc theo giá</h3>
      <form action="${pageContext.request.contextPath}/products" method="get">
        <input type="hidden" name="cid" value="${selectedCid}"/>
        <input type="hidden" name="q" value="${q}"/>
        <input type="hidden" name="sort" value="${sort}"/>

        <div class="price-row">
          <input class="filter-input" type="number" name="min" value="${min}" placeholder="Từ"/>
          <span>-</span>
          <input class="filter-input" type="number" name="max" value="${max}" placeholder="Đến"/>
        </div>

        <button class="btn-filter" type="submit">Áp dụng</button>
      </form>
    </div>
  </aside>

  <main>
    <c:if test="${not empty param.error}">
      <div class="msg-err">${param.error}</div>
    </c:if>

    <c:if test="${not empty q}">
      <div class="search-result-title">
        Kết quả tìm kiếm cho <strong>"${q}"</strong>
      </div>
    </c:if>

    <div class="main-header">
      <span>
        <b>${totalProducts}</b> sản phẩm được tìm thấy
      </span>

      <div class="sort-btns">
        <span style="font-size:13px;color:var(--muted);margin-right:6px;">Sắp xếp:</span>

        <a class="sort-btn ${empty sort || sort=='relevant' ? 'active' : ''}"
           href="${pageContext.request.contextPath}/products?cid=${selectedCid}&q=${q}&min=${min}&max=${max}&sort=relevant&page=1">
          Liên quan
        </a>

        <a class="sort-btn ${sort=='best_selling' ? 'active' : ''}"
           href="${pageContext.request.contextPath}/products?cid=${selectedCid}&q=${q}&min=${min}&max=${max}&sort=best_selling&page=1">
          Bán chạy
        </a>

        <a class="sort-btn ${sort=='newest' ? 'active' : ''}"
           href="${pageContext.request.contextPath}/products?cid=${selectedCid}&q=${q}&min=${min}&max=${max}&sort=newest&page=1">
          Mới nhất
        </a>

        <a class="sort-btn ${sort=='price_asc' ? 'active' : ''}"
           href="${pageContext.request.contextPath}/products?cid=${selectedCid}&q=${q}&min=${min}&max=${max}&sort=price_asc&page=1">
          Giá ↑
        </a>

        <a class="sort-btn ${sort=='price_desc' ? 'active' : ''}"
           href="${pageContext.request.contextPath}/products?cid=${selectedCid}&q=${q}&min=${min}&max=${max}&sort=price_desc&page=1">
          Giá ↓
        </a>
      </div>
    </div>

    <c:choose>
      <c:when test="${empty products}">
        <div class="empty-box">
          Không tìm thấy sản phẩm phù hợp.
        </div>
      </c:when>

      <c:otherwise>
        <div class="product-grid">
          <c:forEach var="p" items="${products}">
            <a class="product-card" href="${pageContext.request.contextPath}/product?id=${p.productID}">
              <div class="product-img">
                <c:if test="${p.soldCount >= 50}">
                  <div class="sale-badge">Bán chạy</div>
                </c:if>

                <img src="${pageContext.request.contextPath}/${p.image}"
                     alt="${p.productName}"
                     onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/no-image.png'"/>
              </div>

              <div class="product-info">
                <div class="product-name product-name-highlight" data-name="${p.productName}">
                  ${p.productName}
                </div>

                <div class="product-price">
                  <c:choose>
                    <c:when test="${p.minPrice gt 0}">
                      <fmt:formatNumber value="${p.minPrice}" type="number" groupingUsed="true"/>₫
                    </c:when>
                    <c:otherwise>
                      <fmt:formatNumber value="${p.price}" type="number" groupingUsed="true"/>₫
                    </c:otherwise>
                  </c:choose>
                </div>

                <div class="product-meta">
                  <span>
                    ⭐
                    <c:choose>
                      <c:when test="${p.avgRating gt 0}">
                        <fmt:formatNumber value="${p.avgRating}" minFractionDigits="1" maxFractionDigits="1"/>
                      </c:when>
                      <c:otherwise>0.0</c:otherwise>
                    </c:choose>
                  </span>

                  <span>
                    Đã bán
                    <c:choose>
                      <c:when test="${empty p.soldCount or p.soldCount le 0}">
                        0
                      </c:when>
                      <c:when test="${p.soldCount ge 1000}">
                        <fmt:formatNumber value="${p.soldCount / 1000.0}" minFractionDigits="0" maxFractionDigits="1"/>k
                      </c:when>
                      <c:otherwise>
                        <fmt:formatNumber value="${p.soldCount}" type="number" groupingUsed="true"/>
                      </c:otherwise>
                    </c:choose>
                  </span>
                </div>
              </div>
            </a>
          </c:forEach>
        </div>

        <c:if test="${totalPages > 1}">
          <div class="pagination">
            <c:if test="${currentPage > 1}">
              <a class="page-btn"
                 href="${pageContext.request.contextPath}/products?cid=${selectedCid}&q=${q}&min=${min}&max=${max}&sort=${sort}&page=${currentPage - 1}">
                ‹ Trước
              </a>
            </c:if>

            <c:forEach begin="1" end="${totalPages}" var="i">
              <a class="page-btn ${i == currentPage ? 'active' : ''}"
                 href="${pageContext.request.contextPath}/products?cid=${selectedCid}&q=${q}&min=${min}&max=${max}&sort=${sort}&page=${i}">
                ${i}
              </a>
            </c:forEach>

            <c:if test="${currentPage < totalPages}">
              <a class="page-btn"
                 href="${pageContext.request.contextPath}/products?cid=${selectedCid}&q=${q}&min=${min}&max=${max}&sort=${sort}&page=${currentPage + 1}">
                Sau ›
              </a>
            </c:if>
          </div>
        </c:if>
      </c:otherwise>
    </c:choose>
  </main>
</div>

<script>
  window.contextPath = '${pageContext.request.contextPath}';
  window.currentKeyword = '${q != null ? q : ""}';
</script>
<script src="${pageContext.request.contextPath}/js/products.js"></script>
</body>
</html>