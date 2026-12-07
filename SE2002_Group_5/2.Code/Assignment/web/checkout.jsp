<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%@taglib prefix="fn" uri="jakarta.tags.functions"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>Thanh toán - BánhKẹo</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/checkout.css">

</head>
<body>
<nav>
  <a class="logo" href="${pageContext.request.contextPath}/">BánhKẹo</a>
  <div class="nav-step">Giỏ hàng &rsaquo; <span>Thanh toán</span> &rsaquo; Đặt hàng thành công</div>
</nav>

<form id="checkoutForm" action="${pageContext.request.contextPath}/checkout" method="post">
  <input type="hidden" name="checkoutToken" value="${checkoutToken}"/>
  <input type="hidden" name="action" id="actionField" value=""/>

  <div class="wrap">
    <div class="left">

      <c:if test="${not empty error}">
        <div class="msg-err">${error}</div>
      </c:if>

      <c:if test="${not empty message}">
        <div class="msg-ok">${message}</div>
      </c:if>

      <div class="card">
        <div class="card-title">&#128205; Địa chỉ nhận hàng</div>
        <c:choose>
          <c:when test="${empty addresses}">
            <div class="no-addr">Bạn chưa có địa chỉ. Vui lòng thêm địa chỉ trước khi đặt hàng.</div>
            <a class="addr-new" href="${pageContext.request.contextPath}/address-form?mode=add">+ Thêm địa chỉ mới</a>
          </c:when>
          <c:otherwise>
            <select class="addr-select" name="addressId" required>
              <c:forEach var="a" items="${addresses}">
                <option value="${a.addressID}" ${a.defaultAddr ? 'selected' : ''}>
                  ${a.fullName} — ${a.phone} | ${a.addressLine} ${a.defaultAddr ? '[Mặc định]' : ''}
                </option>
              </c:forEach>
            </select>
            <a class="addr-new" href="${pageContext.request.contextPath}/address-form?mode=add">+ Thêm địa chỉ mới</a>
          </c:otherwise>
        </c:choose>
      </div>

      <div class="card">
        <div class="card-title">&#128722; Sản phẩm</div>
        <c:choose>
          <c:when test="${empty items}">
            <div class="empty-box">
              Không có sản phẩm nào để thanh toán.
            </div>
          </c:when>
          <c:otherwise>
            <c:forEach var="it" items="${items}">
              <c:set var="imgPath" value="/images/no-image.png"/>

              <c:if test="${not empty it.imageUrl}">
                <c:choose>
                  <c:when test="${fn:startsWith(it.imageUrl, '/')}">
                    <c:set var="imgPath" value="${it.imageUrl}"/>
                  </c:when>
                  <c:otherwise>
                    <c:set var="imgPath" value="/${it.imageUrl}"/>
                  </c:otherwise>
                </c:choose>
              </c:if>

              <div class="prod-row">
                <div class="prod-thumb">
                  <img class="prod-img"
                       src="${pageContext.request.contextPath}${imgPath}"
                       alt="${it.productName}"
                       onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/no-image.png';"/>
                </div>

                <div style="flex:1">
                  <div class="prod-name">${it.productName}</div>

                  <div class="prod-flavor">
                    <c:choose>
                      <c:when test="${not empty it.flavor}">
                        Vị: ${it.flavor}
                      </c:when>
                      <c:otherwise>
                        Phân loại: Mặc định
                      </c:otherwise>
                    </c:choose>
                  </div>

                  <div class="prod-price">
                    <fmt:formatNumber value="${it.unitPrice}" type="number" groupingUsed="true"/> đ x ${it.quantity}
                  </div>
                </div>

                <div class="prod-total">
                  <fmt:formatNumber value="${it.lineTotal}" type="number" groupingUsed="true"/> đ
                </div>
              </div>
            </c:forEach>
          </c:otherwise>
        </c:choose>
      </div>

      <div class="card">
        <div class="card-title">&#128179; Phương thức thanh toán</div>
        <div class="pay-opts">
          <label class="pay-opt" tabindex="0">
            <input type="radio" name="paymentMethod" value="COD"
                   ${empty param.paymentMethod || param.paymentMethod == 'COD' ? 'checked' : ''}/>
            &#128230; Thanh toán khi nhận hàng (COD)
          </label>

          <label class="pay-opt" tabindex="0">
            <input type="radio" name="paymentMethod" value="BANK_TRANSFER"
                   ${param.paymentMethod == 'BANK_TRANSFER' ? 'checked' : ''}/>
            &#127981; Chuyển khoản ngân hàng
          </label>
        </div>

        <div class="pay-hint" id="payHint">
          Nếu chọn <b>Chuyển khoản</b>, sau khi đặt hàng hệ thống sẽ hiển thị QR với <b>số tiền</b> và <b>nội dung</b> tự động.
        </div>
      </div>

      <div class="card">
        <div class="card-title">&#127381; Voucher</div>
        <div class="voucher-row">
          <input type="text" id="voucherInput" name="voucherCode"
                 value="${selectedVoucherCode}" placeholder="Nhập mã voucher"/>
          <button class="btn-voucher" type="button" onclick="submitCheckoutAction('showVoucher')">Xem</button>
          <button class="btn-voucher" type="button" onclick="submitCheckoutAction('applyVoucher')">Áp dụng</button>
        </div>

        <c:if test="${not empty voucherList}">
          <div class="voucher-list">
            <c:forEach var="v" items="${voucherList}">
              <div class="voucher-item" onclick="selectVoucher('${v.code}')">
                <div>
                  <div class="v-code">${v.code}</div>
                  <div class="v-desc">
                    Đơn tối thiểu
                    <fmt:formatNumber value="${v.minOrderValue}" type="number" groupingUsed="true"/> đ
                  </div>
                </div>
                <div style="font-weight:800;color:var(--orange);">
                  Giảm
                  <fmt:formatNumber value="${v.discountAmount}" type="number" groupingUsed="true"/> đ
                </div>
              </div>
            </c:forEach>
          </div>
        </c:if>
      </div>
    </div>

    <div class="right">
      <div class="card">
        <div class="card-title">&#129534; Tổng đơn hàng</div>

        <div class="sum-row muted">
          <span>Tạm tính</span>
          <span><fmt:formatNumber value="${subtotal}" type="number" groupingUsed="true"/> đ</span>
        </div>

        <div class="sum-row muted">
          <span>Phí vận chuyển</span>
          <span><fmt:formatNumber value="${shippingFee}" type="number" groupingUsed="true"/> đ</span>
        </div>

        <c:if test="${discount > 0}">
          <div class="sum-row" style="color:#28a745;font-weight:700;">
            <span>Giảm giá (Voucher)</span>
            <span>-<fmt:formatNumber value="${discount}" type="number" groupingUsed="true"/> đ</span>
          </div>
        </c:if>

        <hr class="sum-divider"/>

        <div class="sum-total">
          <span>Tổng cộng</span>
          <span><fmt:formatNumber value="${total}" type="number" groupingUsed="true"/> đ</span>
        </div>

        <button id="placeOrderBtn" class="btn-order" type="button"
                onclick="submitCheckoutAction('placeOrder')"
                ${empty addresses || empty items ? 'disabled' : ''}>
          ĐẶT HÀNG
        </button>

        <div class="note-box" style="text-align:center;">
          Nhấn "Đặt hàng" là bạn đồng ý với các điều khoản của BánhKẹo.
        </div>
      </div>
    </div>
  </div>
</form>

<script src="${pageContext.request.contextPath}/js/checkout.js"></script>
</body>
</html>