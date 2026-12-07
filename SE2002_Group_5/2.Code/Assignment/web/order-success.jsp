<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>Đặt hàng thành công - BánhKẹo</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/order-success.css">

</head>
<body>
<nav>
  <div class="nav-inner">
    <a class="logo" href="${pageContext.request.contextPath}/">Bánh Kẹo</a>
    <div class="nav-step">
      <span class="done">Giỏ hàng</span> &rsaquo;
      <span class="done">Thanh toán</span> &rsaquo;
      <span class="done">✓ Đặt hàng thành công</span>
    </div>
  </div>
</nav>

<div class="wrap">
  <div class="success-banner">
    <div class="success-icon">🎉</div>
    <div class="success-title">Đặt hàng thành công!</div>
    <div class="success-sub">Cảm ơn bạn đã mua hàng tại BánhKẹo. Đơn hàng của bạn đang được xử lý.</div>
    <div class="order-code">
      Mã đơn hàng: <span style="color:var(--sp);">#${not empty order.orderCode ? order.orderCode : order.orderID}</span>
    </div>
    <div class="order-meta">
      Trạng thái: <b>${order.status}</b> &nbsp;•&nbsp;
      Thanh toán: <b>${not empty pay ? pay.method : 'COD'}</b>
      <c:if test="${not empty pay}"> (${pay.status})</c:if>
    </div>
  </div>

  <!-- ====== NEW: Card QR chuyển khoản ====== -->
  <c:if test="${not empty pay && pay.method == 'BANK_TRANSFER'}">
    <div class="card">
      <div class="card-head">🏦 Thanh toán chuyển khoản (QR)</div>
      <div class="card-body">
        <div class="pill">Vui lòng chuyển khoản đúng nội dung để hệ thống đối soát</div>

        <div class="qr-grid">
          <div>
            <img class="qr-img" src="${qrUrl}" alt="QR chuyển khoản"
                 onerror="this.style.display='none'"/>
          </div>

          <div class="qr-note">
            <div class="info-row">
              <span class="info-label">Số tiền:</span>
              <span class="info-val text-sp">
                <fmt:formatNumber value="${order.totalAmount}" type="number" groupingUsed="true"/>₫
              </span>
            </div>

            <div class="info-row">
              <span class="info-label">Nội dung CK:</span>
              <span class="info-val">${orderCodeText}</span>
            </div>

            <div class="copy-row">
              <span class="copy-val" id="ckContent">${orderCodeText}</span>
              <button class="copy-btn" type="button" onclick="copyText('ckContent')">Copy nội dung</button>
            </div>

            <div class="small-muted">
              - Sau khi chuyển khoản, trạng thái thanh toán sẽ chuyển sang <b>Paid</b> khi shop/ hệ thống đối soát.<br/>
              - Nếu bạn chuyển khoản xong mà lâu chưa cập nhật, hãy liên hệ shop và cung cấp <b>mã đơn</b>.
            </div>
          </div>
        </div>
      </div>
    </div>
  </c:if>
  <!-- ====== /NEW ====== -->

  <c:if test="${not empty ship}">
    <div class="card">
      <div class="card-head">📍 Địa chỉ giao hàng</div>
      <div class="card-body">
        <div class="info-row"><span class="info-label">Người nhận:</span><span class="info-val">${ship.receiverName}</span></div>
        <div class="info-row"><span class="info-label">Điện thoại:</span><span class="info-val">${ship.receiverPhone}</span></div>
        <div class="info-row"><span class="info-label">Địa chỉ:</span><span class="info-val">${ship.addressText}</span></div>
        <div class="info-row"><span class="info-label">Vận chuyển:</span><span class="info-val" style="color:var(--green);">${ship.status}</span></div>
      </div>
    </div>
  </c:if>

  <c:if test="${not empty items}">
    <div class="card">
      <div class="card-head">🛒 Sản phẩm</div>
      <table>
        <thead><tr>
          <th style="padding-left:18px;">Sản phẩm</th>
          <th class="text-right">Số lượng</th>
          <th class="text-right">Đơn giá</th>
          <th class="text-right" style="padding-right:18px;">Thành tiền</th>
        </tr></thead>
        <tbody>
        <c:forEach var="it" items="${items}">
          <tr>
            <td style="padding-left:18px;">
              <div class="prod-cell">
                <img src="${pageContext.request.contextPath}${it.image}" onerror="this.style.display='none'"/>
                <div>
                  <div style="font-weight:500;">${it.productName}</div>
                  <div style="font-size:12px;color:var(--muted);">Vị: ${it.flavor}</div>
                </div>
              </div>
            </td>
            <td class="text-right">×${it.quantity}</td>
            <td class="text-right"><fmt:formatNumber value="${it.unitPrice}" type="number" groupingUsed="true"/>₫</td>
            <td class="text-right text-sp" style="padding-right:18px;">
              <fmt:formatNumber value="${it.lineTotal}" type="number" groupingUsed="true"/>₫
            </td>
          </tr>
        </c:forEach>
        </tbody>
      </table>
      <div class="sum-wrap">
        <div class="sum-box">
          <div class="sum-row"><span>Phí vận chuyển</span><span><fmt:formatNumber value="${order.shippingFee}" type="number" groupingUsed="true"/>₫</span></div>
          <div class="sum-total"><span>Tổng thanh toán</span><span><fmt:formatNumber value="${order.totalAmount}" type="number" groupingUsed="true"/>₫</span></div>
        </div>
      </div>
    </div>
  </c:if>

  <div class="actions">
    <a class="btn btn-outline" href="${pageContext.request.contextPath}/products">Tiếp tục mua sắm</a>
    <a class="btn btn-primary" href="${pageContext.request.contextPath}/orders">Xem đơn hàng</a>
  </div>
</div>

<script src="${pageContext.request.contextPath}/js/order-success.js"></script>
</body>
</html>