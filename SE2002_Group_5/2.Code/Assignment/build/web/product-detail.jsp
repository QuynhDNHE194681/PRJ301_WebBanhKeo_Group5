<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%@taglib prefix="fn" uri="jakarta.tags.functions"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>${p.productName} - BánhKẹo</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/product-detail.css">

</head>
<body>
<div class="top-bar">
  <div class="inner">
    <a href="${pageContext.request.contextPath}/account">Tài khoản</a>
    <a href="${pageContext.request.contextPath}/my-orders">Đơn hàng</a>
    <a href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
  </div>
</div>

<nav>
  <div class="nav-inner">
    <a class="logo" href="${pageContext.request.contextPath}/">Bánh Kẹo</a>
    <div class="search-wrap">
      <input class="search-input" type="text" id="searchBox" placeholder="Tìm kiếm sản phẩm..."/>
      <button class="search-btn" type="button" onclick="doSearch()">🔍</button>
    </div>
    <a class="nav-icon" href="${pageContext.request.contextPath}/cart">🛒 Giỏ hàng</a>
  </div>
</nav>

<div class="breadcrumb">
  <a href="${pageContext.request.contextPath}/">Trang chủ</a> &rsaquo;
  <a href="${pageContext.request.contextPath}/products">Sản phẩm</a> &rsaquo;
  ${p.productName}
</div>

<div class="wrap">

  <c:if test="${not empty sessionScope.error}">
    <div class="msg-error">${sessionScope.error}</div>
    <c:remove var="error" scope="session"/>
  </c:if>

  <c:if test="${not empty sessionScope.successMessage}">
    <div class="msg-success">${sessionScope.successMessage}</div>
    <c:remove var="successMessage" scope="session"/>
  </c:if>

  <c:if test="${not empty sessionScope.errorMessage}">
    <div class="msg-error">${sessionScope.errorMessage}</div>
    <c:remove var="errorMessage" scope="session"/>
  </c:if>

  <div class="product-box">
    <div>
      <div class="main-img-wrap">
        <img id="mainImg"
             src="${pageContext.request.contextPath}/${p.image}"
             alt="${p.productName}"
             onerror="this.src='${pageContext.request.contextPath}/images/no-image.png'"/>
      </div>

      <div class="thumb-list" id="thumbList">
        <div class="thumb-item active"
             onclick="changeMainImage('${pageContext.request.contextPath}/${p.image}', this)">
          <img src="${pageContext.request.contextPath}/${p.image}"
               alt="${p.productName}"
               onerror="this.src='${pageContext.request.contextPath}/images/no-image.png'"/>
        </div>

        <c:forEach var="img" items="${allImages}">
          <c:if test="${not empty img and fn:trim(img) ne '' and fn:trim(img) ne fn:trim(p.image)}">
            <div class="thumb-item"
                 data-img="${pageContext.request.contextPath}/${fn:trim(img)}"
                 data-variant-id="${imageVariantMap[img]}"
                 onclick="selectByThumbnail(this)">
              <img src="${pageContext.request.contextPath}/${fn:trim(img)}"
                   alt="${p.productName}"
                   onerror="this.parentElement.style.display='none'"/>
            </div>
          </c:if>
        </c:forEach>
      </div>
    </div>

    <div>
      <h1 class="product-name">${p.productName}</h1>

      <div class="rating-row">
        <span class="rating-score">
          <c:choose>
            <c:when test="${reviewCount > 0}">${avgRating}</c:when>
            <c:otherwise>0</c:otherwise>
          </c:choose>
        </span>
        <span>⭐⭐⭐⭐⭐</span>
        <span>|</span>
        <span>${reviewCount} đánh giá</span>
      </div>

      <div class="price-box">
        <span class="price-main" id="priceText">
          <c:choose>
            <c:when test="${p.minPrice > 0 && p.maxPrice > 0 && p.minPrice != p.maxPrice}">
              <fmt:formatNumber value="${p.minPrice}" type="number" groupingUsed="true"/>₫
              -
              <fmt:formatNumber value="${p.maxPrice}" type="number" groupingUsed="true"/>₫
            </c:when>
            <c:otherwise>
              <fmt:formatNumber value="${p.price}" type="number" groupingUsed="true"/>₫
            </c:otherwise>
          </c:choose>
        </span>
        <span class="price-original"></span>
        <span class="discount-badge" id="discBadge" style="display:none"></span>
      </div>

      <form method="post" action="${pageContext.request.contextPath}/product" id="pdForm">
        <input type="hidden" name="id" value="${p.productID}"/>
        <input type="hidden" name="variantId" id="variantId" value=""/>

        <c:if test="${not empty variants}">
          <div class="section-label">
            Chọn vị:
            <b id="flavorText" style="color:var(--sp);">— Chưa chọn —</b>
          </div>

          <div class="alert-box" id="alertBox">
            ⚠ Vui lòng chọn vị trước khi thêm vào giỏ hàng!
          </div>

          <div class="variants" id="variantList">
            <c:forEach var="v" items="${variants}">
              <div class="variant-btn"
                   id="vbtn_${v.variantID}"
                   onclick="choose(
                     ${v.variantID},
                     '${v.price}',
                     '${v.flavor}',
                     '${pageContext.request.contextPath}/${variantMainImages[v.variantID]}',
                     ${v.stock}
                   )">
                ${v.flavor}
                <span class="variant-price">
                  <fmt:formatNumber value="${v.price}" type="number" groupingUsed="true"/>₫
                </span>
              </div>
            </c:forEach>
          </div>
        </c:if>

        <div class="qty-row">
          <span class="qty-label">Số lượng</span>
          <div class="qty-ctrl">
            <button type="button" class="qty-btn" onclick="changeQty(-1)">−</button>
            <input class="qty-inp" type="number" name="qty" id="qtyInput" value="1" min="1"/>
            <button type="button" class="qty-btn" onclick="changeQty(1)">+</button>
          </div>
          <span class="qty-stock" id="stockText">
            <c:choose>
              <c:when test="${not empty variants}">
                Vui lòng chọn vị
              </c:when>
              <c:otherwise>
                Còn hàng
              </c:otherwise>
            </c:choose>
          </span>
        </div>

        <div class="action-row">
          <button class="btn-add-cart" type="submit" name="action" value="add">
            🛒 Thêm vào giỏ hàng
          </button>
          <button class="btn-buy-now" type="submit" name="action" value="buyNow">
            Mua ngay
          </button>
        </div>
      </form>

      <div class="policy-row">
        <div class="policy-item">🛡️ <span>Hàng chính hãng 100%, đổi trả trong 7 ngày</span></div>
        <div class="policy-item">🚚 <span>Giao hàng toàn quốc, nhận hàng trong 24h</span></div>
        <div class="policy-item">🎁 <span>Áp dụng voucher giảm giá khi thanh toán</span></div>
        <div class="policy-item">💬 <span>Hỗ trợ khách hàng 7/7</span></div>
      </div>
    </div>
  </div>

  <div class="desc-box">
    <h3>Mô tả sản phẩm</h3>
    <p style="font-size:14px;color:var(--muted);line-height:1.7;">
      <c:choose>
        <c:when test="${not empty p.description}">
          ${p.description}
        </c:when>
        <c:otherwise>
          ${p.productName} là sản phẩm chất lượng cao từ thương hiệu uy tín.
          Hương vị thơm ngon, được làm từ nguyên liệu tự nhiên, phù hợp làm quà tặng,
          ăn vặt hoặc dùng trong các dịp đặc biệt.
        </c:otherwise>
      </c:choose>
    </p>
  </div>

  <div class="desc-box">
    <h3>Đánh giá sản phẩm</h3>
    <div class="review-summary">
      <span class="review-score">
        <c:choose>
          <c:when test="${reviewCount > 0}">${avgRating}</c:when>
          <c:otherwise>0</c:otherwise>
        </c:choose>
      </span> / 5 ⭐
      (<span>${reviewCount}</span> đánh giá)
    </div>

    <c:choose>
      <c:when test="${empty reviews}">
        <p style="font-size:14px;color:var(--muted);">Chưa có đánh giá nào cho sản phẩm này.</p>
      </c:when>
      <c:otherwise>
        <c:forEach var="r" items="${reviews}">
          <div class="review-item">
            <div class="review-name">
              <c:choose>
                <c:when test="${not empty r.fullName}">${r.fullName}</c:when>
                <c:otherwise>${r.userName}</c:otherwise>
              </c:choose>
            </div>
            <div class="review-stars">${r.rating} ⭐</div>
            <div class="review-comment">${r.comment}</div>
            <div class="review-time">${r.createTime}</div>
          </div>
        </c:forEach>
      </c:otherwise>
    </c:choose>
  </div>

  <c:if test="${not empty sessionScope.user}">
    <div class="desc-box">
      <h3>Viết đánh giá</h3>

      <c:if test="${param.reviewSuccess == '1'}">
        <div class="msg-success">Đánh giá thành công.</div>
      </c:if>
      <c:if test="${param.reviewExists == '1'}">
        <div class="msg-error">Bạn đã đánh giá sản phẩm này rồi.</div>
      </c:if>
      <c:if test="${param.reviewError == '1'}">
        <div class="msg-error">Số sao không hợp lệ.</div>
      </c:if>
      <c:if test="${param.notPurchased == '1'}">
        <div class="msg-error">Bạn phải mua sản phẩm này mới được đánh giá.</div>
      </c:if>

      <c:choose>
        <c:when test="${canReview and not hasReviewed}">
          <form class="review-form" action="${pageContext.request.contextPath}/add-review" method="post">
            <input type="hidden" name="productID" value="${p.productID}"/>
            <div style="margin-bottom:12px;">
              <label for="rating" style="display:block;margin-bottom:6px;">Số sao</label>
              <select name="rating" id="rating" required>
                <option value="">Chọn số sao</option>
                <option value="5">5 sao</option>
                <option value="4">4 sao</option>
                <option value="3">3 sao</option>
                <option value="2">2 sao</option>
                <option value="1">1 sao</option>
              </select>
            </div>
            <div style="margin-bottom:12px;">
              <label for="comment" style="display:block;margin-bottom:6px;">Nhận xét</label>
              <textarea name="comment" id="comment" rows="4" placeholder="Nhập đánh giá của bạn"></textarea>
            </div>
            <button class="review-btn" type="submit">Gửi đánh giá</button>
          </form>
        </c:when>
        <c:when test="${hasReviewed}">
          <p style="font-size:14px;color:var(--muted);">Bạn đã đánh giá sản phẩm này rồi.</p>
        </c:when>
        <c:otherwise>
          <p style="font-size:14px;color:var(--muted);">Bạn cần mua sản phẩm này trước khi đánh giá.</p>
        </c:otherwise>
      </c:choose>
    </div>
  </c:if>
</div>

<script>
  window.contextPath = '${pageContext.request.contextPath}';
</script>
<script src="${pageContext.request.contextPath}/js/product-detail.js"></script>
</body>
</html>