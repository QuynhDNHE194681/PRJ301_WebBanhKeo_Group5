<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>Giỏ hàng - BánhKẹo</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/cart.css">

</head>
<body>
<nav>
  <div class="nav-inner">
    <a class="logo" href="${pageContext.request.contextPath}/">Bánh Kẹo</a>
    <div class="nav-step">
      <a href="${pageContext.request.contextPath}/cart" style="color:#fff;text-decoration:none;">Giỏ hàng</a>
      <span style="margin:0 12px;color:rgba(255,255,255,.5);">&rsaquo;</span>
      <span>Thanh toán</span>
      <span style="margin:0 12px;color:rgba(255,255,255,.5);">&rsaquo;</span>
      <span>Đặt hàng thành công</span>
    </div>
  </div>
</nav>

<div class="breadcrumb">
  <a href="${pageContext.request.contextPath}/">Trang chủ</a> &rsaquo; Giỏ hàng
</div>

<div class="wrap">
  <c:choose>
  <c:when test="${empty cartItems}">
    <div class="empty">
      <div style="font-size:64px;margin-bottom:16px;">🛒</div>
      <h3 style="font-size:16px;margin-bottom:8px;color:var(--text);">Giỏ hàng của bạn đang trống</h3>
      <p style="font-size:14px;color:var(--muted);margin-bottom:20px;">Hãy mua sắm thêm để có nhiều ưu đãi hơn!</p>
      <a href="${pageContext.request.contextPath}/products"
         style="display:inline-block;background:var(--sp);color:#fff;padding:12px 32px;border-radius:2px;text-decoration:none;font-weight:500;">
        Mua ngay
      </a>
    </div>
  </c:when>
  <c:otherwise>

  <!-- HEADER ROW -->
  <div class="cart-header">
    <div class="col-chk"><input type="checkbox" id="selectAllTop"/></div>
    <div class="col-prod">Sản phẩm</div>
    <div class="col-price">Đơn giá</div>
    <div class="col-qty">Số lượng</div>
    <div class="col-total">Số tiền</div>
    <div class="col-del">Thao tác</div>
  </div>

  <form action="${pageContext.request.contextPath}/cart" method="post" id="cartForm">
    <div class="shop-header">
      <input type="checkbox" class="shopCheck" onclick="toggleShop(this)"/>
      🍬 <span>Tiệm Bánh Kẹo</span>
    </div>

    <c:forEach var="it" items="${cartItems}">
    <div class="cart-item">
      <div class="col-chk">
        <input type="checkbox" class="itemCheck"
               name="selectedItems" value="${it.productID}_${it.variantID}"
               ${it.selected ? 'checked' : ''}/>
      </div>
      <div class="col-prod" style="display:flex;align-items:center;">
        <img class="item-img"
             src="${pageContext.request.contextPath}${it.image}"
             onerror="this.src='data:image/svg+xml,<svg xmlns=\'http://www.w3.org/2000/svg\' width=\'80\' height=\'80\'><text y=\'50\' x=\'40\' text-anchor=\'middle\' font-size=\'40\'>🍬</text></svg>'"/>
        <div class="item-info">
          <div class="item-name">
            <a href="${pageContext.request.contextPath}/product?id=${it.productID}">${it.productName}</a>
          </div>
          <div class="item-flavor">Vị: ${it.flavor}</div>
        </div>
      </div>
      <div class="item-price">
        <fmt:formatNumber value="${it.unitPrice}" type="number" groupingUsed="true"/>₫
      </div>
      <div class="qty-box">
        <div class="qty-ctrl">
          <button type="button" class="qty-btn minus">−</button>
          <input type="number" class="qty-inp"
                 name="qty_${it.productID}_${it.variantID}"
                 value="${it.quantity}" min="1"/>
          <button type="button" class="qty-btn plus">+</button>
        </div>
      </div>
      <div class="item-total">
        <fmt:formatNumber value="${it.lineTotal}" type="number" groupingUsed="true"/>₫
      </div>
      <div class="col-del">
        <button type="submit" class="btn-del"
                name="remove" value="${it.productID}_${it.variantID}"
                onclick="return confirm('Xóa sản phẩm này?')">Xóa</button>
      </div>
    </div>
    </c:forEach>

    <!-- VOUCHER BAR -->
    <div class="voucher-bar">
      <span>🎫 BánhKẹo Voucher</span>
      <a href="${pageContext.request.contextPath}/checkout">Chọn hoặc nhập mã &rsaquo;</a>
    </div>

    <!-- BOTTOM BAR -->
    <div class="bottom-bar">
      <div class="bottom-inner">
        <div class="chk-all">
          <input type="checkbox" id="selectAll"/>
          <label for="selectAll" style="cursor:pointer;">Chọn tất cả (<span id="totalItems">${cartItems.size()}</span>)</label>
          <button type="button" style="background:none;border:none;color:var(--muted);font-size:13px;cursor:pointer;"
                  onclick="deleteSelected()">Xóa</button>
        </div>
        <div class="bottom-actions">
          <div class="total-info">
            <div class="total-label">Tổng thanh toán (<span id="selectedCount">0</span> sản phẩm):</div>
            <div class="total-val"><span id="totalDisplay">0</span>₫</div>
            <div class="saving" id="savingText"></div>
          </div>
          <button class="btn-checkout" type="button" id="checkoutBtn" disabled onclick="doCheckout()">
            Mua hàng
          </button>
        </div>
      </div>
    </div>

  </form>

  </c:otherwise>
  </c:choose>
</div>

<script>
    window.itemData = {};
    <c:forEach var="it" items="${cartItems}">
        window.itemData['${it.productID}_${it.variantID}'] = {
            price: Number('${it.unitPrice}'),
            qty: Number('${it.quantity}')
        };
    </c:forEach>
</script>
<script src="${pageContext.request.contextPath}/js/cart.js"></script>
</body>
</html>
