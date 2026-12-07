<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%@taglib prefix="fn" uri="jakarta.tags.functions"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>Chi tiết đơn hàng - BánhKẹo</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/order-detail.css">

</head>
<body>
<nav>
  <div class="nav-inner">
    <a class="logo" href="${pageContext.request.contextPath}/landing">Bánh Kẹo</a>
  </div>
</nav>

<div class="breadcrumb">
  <a href="${pageContext.request.contextPath}/landing">Trang chủ</a> &rsaquo;
  <a href="${pageContext.request.contextPath}/orders">Đơn hàng</a> &rsaquo;
  Chi tiết đơn hàng
</div>

<div class="wrap">
  <c:if test="${empty summary}">
    <div style="text-align:center;padding:40px;background:#fff;border-radius:4px;">
      <p style="color:var(--muted);font-size:15px;">Không tìm thấy đơn hàng.</p>
      <a href="${pageContext.request.contextPath}/orders"
         style="color:var(--sp);text-decoration:none;font-weight:500;">← Quay lại đơn hàng</a>
    </div>
  </c:if>

  <c:if test="${not empty summary}">
    <c:set var="st" value="${fn:toLowerCase(summary.status)}"/>

    <c:set var="paymentText" value="${not empty payment ? payment.status : '—'}"/>
    <c:set var="shippingText" value="${not empty shipment ? shipment.status : '—'}"/>
    <c:set var="statusText" value="${summary.status}"/>
    <c:set var="statusDesc" value="Trạng thái đơn hàng đang được cập nhật."/>

    <c:if test="${st == 'pending'}">
      <c:set var="statusText" value="Chờ xác nhận"/>
      <c:set var="statusDesc" value="Shop đã nhận được đơn hàng và đang chờ xác nhận."/>
      <c:set var="shippingText" value="Preparing"/>
    </c:if>

    <c:if test="${st == 'processing' || st == 'confirmed' || st == 'approved'}">
      <c:set var="statusText" value="Đang xử lý"/>
      <c:set var="statusDesc" value="Đơn hàng đang được chuẩn bị và đóng gói."/>
      <c:set var="shippingText" value="Confirmed"/>
    </c:if>

    <c:if test="${st == 'shipped'}">
      <c:set var="statusText" value="Đang giao"/>
      <c:set var="statusDesc" value="Đơn hàng đang trên đường giao đến bạn."/>
      <c:set var="shippingText" value="Shipping"/>
    </c:if>

    <c:if test="${st == 'delivered'}">
      <c:set var="statusText" value="Đã giao"/>
      <c:set var="statusDesc" value="Đơn hàng đã được giao thành công."/>
      <c:set var="shippingText" value="Delivered"/>
    </c:if>

    <c:if test="${st == 'completed'}">
      <c:set var="statusText" value="Hoàn tất"/>
      <c:set var="statusDesc" value="Đơn hàng đã hoàn tất. Bạn có thể đánh giá sản phẩm."/>
      <c:set var="shippingText" value="Delivered"/>
      <c:if test="${not empty payment}">
        <c:set var="paymentText" value="Paid"/>
      </c:if>
    </c:if>

    <c:if test="${st == 'cancelled'}">
      <c:set var="statusText" value="Đã hủy"/>
      <c:set var="statusDesc" value="Đơn hàng đã bị hủy."/>
      <c:set var="shippingText" value="Cancelled"/>
      <c:if test="${not empty payment}">
        <c:set var="paymentText" value="Cancelled"/>
      </c:if>
    </c:if>

    <c:if test="${st == 'bomb'}">
      <c:set var="statusText" value="Bom hàng"/>
      <c:set var="statusDesc" value="Đơn hàng được đánh dấu là bom hàng hoặc giao thất bại."/>
      <c:set var="shippingText" value="Failed"/>
    </c:if>

    <div class="card">
      <div class="card-head">
        <div>
          <h3>Mã đơn hàng: #${not empty summary.orderCode ? summary.orderCode : summary.orderID}</h3>
          <div class="state-desc">${statusDesc}</div>
        </div>

        <span class="status-badge
          ${st == 'pending' ? 'status-Pending' : ''}
          ${st == 'processing' || st == 'confirmed' || st == 'approved' ? 'status-Processing' : ''}
          ${st == 'shipped' ? 'status-Shipped' : ''}
          ${st == 'delivered' || st == 'completed' ? 'status-Delivered' : ''}
          ${st == 'cancelled' ? 'status-Cancelled' : ''}
          ${st == 'bomb' ? 'status-Bomb' : ''}">
          ${statusText}
        </span>
      </div>

      <div class="card-body">
        <div class="track-bar">
          <div class="track-step">
            <div class="track-dot ${st == 'cancelled' || st == 'bomb' ? 'cancelled' : 'done'}">📝</div>
            <div class="track-label ${st == 'cancelled' || st == 'bomb' ? 'cancelled' : 'done'}">Đặt hàng</div>
          </div>

          <div class="track-step">
            <div class="track-dot ${st != 'pending' && st != 'cancelled' && st != 'bomb' ? 'done' : ''} ${st == 'cancelled' || st == 'bomb' ? 'cancelled' : ''}">✅</div>
            <div class="track-label ${st != 'pending' && st != 'cancelled' && st != 'bomb' ? 'done' : ''} ${st == 'cancelled' || st == 'bomb' ? 'cancelled' : ''}">Xác nhận</div>
          </div>

          <div class="track-step">
            <div class="track-dot ${st == 'shipped' || st == 'delivered' || st == 'completed' ? 'done' : ''} ${st == 'bomb' ? 'cancelled' : ''}">🚚</div>
            <div class="track-label ${st == 'shipped' || st == 'delivered' || st == 'completed' ? 'done' : ''} ${st == 'bomb' ? 'cancelled' : ''}">Đang giao</div>
          </div>

          <div class="track-step">
            <div class="track-dot ${st == 'delivered' || st == 'completed' ? 'done' : ''} ${st == 'cancelled' ? 'cancelled' : ''}">🏠</div>
            <div class="track-label ${st == 'delivered' || st == 'completed' ? 'done' : ''} ${st == 'cancelled' ? 'cancelled' : ''}">Đã giao</div>
          </div>

          <div class="track-step">
            <div class="track-dot ${st == 'completed' ? 'done' : ''}">⭐</div>
            <div class="track-label ${st == 'completed' ? 'done' : ''}">Hoàn tất</div>
          </div>
        </div>
      </div>
    </div>

    <div class="info-grid" style="display:grid;grid-template-columns:1fr 1fr;gap:12px;">
      <div class="card">
        <div class="card-head"><h3>📍 Địa chỉ nhận hàng</h3></div>
        <div class="card-body">
          <c:choose>
            <c:when test="${not empty shipment}">
              <div class="info-item">
                <span class="info-label">Người nhận:</span>
                <span class="info-val">${shipment.receiverName}</span>
              </div>
              <div class="info-item">
                <span class="info-label">Điện thoại:</span>
                <span class="info-val">${shipment.receiverPhone}</span>
              </div>
              <div class="info-item">
                <span class="info-label">Địa chỉ:</span>
                <span class="info-val">${shipment.addressText}</span>
              </div>
            </c:when>
            <c:otherwise>
              <p style="color:var(--muted);font-size:14px;">Không có thông tin giao hàng.</p>
            </c:otherwise>
          </c:choose>
        </div>
      </div>

      <div class="card">
        <div class="card-head"><h3>💳 Thông tin thanh toán</h3></div>
        <div class="card-body">
          <div class="info-item">
            <span class="info-label">Ngày đặt:</span>
            <span class="info-val">
              <fmt:formatDate value="${summary.orderDate}" pattern="dd/MM/yyyy HH:mm"/>
            </span>
          </div>
          <div class="info-item">
            <span class="info-label">Phương thức:</span>
            <span class="info-val">
              <c:choose>
                <c:when test="${not empty payment && payment.method == 'BANK_TRANSFER'}">Chuyển khoản</c:when>
                <c:when test="${not empty payment && not empty payment.method}">${payment.method}</c:when>
                <c:otherwise>COD</c:otherwise>
              </c:choose>
            </span>
          </div>
          <div class="info-item">
            <span class="info-label">Trạng thái TT:</span>
            <span class="info-val">${paymentText}</span>
          </div>
          <div class="info-item">
            <span class="info-label">Vận chuyển:</span>
            <span class="info-val">${shippingText}</span>
          </div>
        </div>
      </div>
    </div>

    <div class="card">
      <div class="card-head"><h3>🛒 Sản phẩm đã đặt</h3></div>
      <table>
        <thead>
          <tr>
            <th style="padding-left:20px;width:34%">Sản phẩm</th>
            <th>Vị</th>
            <th>Đơn giá</th>
            <th>Số lượng</th>
            <th>Đánh giá</th>
            <th class="text-right" style="padding-right:20px;">Thành tiền</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="i" items="${items}">
            <tr>
              <td style="padding-left:20px;">
                <div class="prod-cell">
                  <img src="${pageContext.request.contextPath}${i.image}" onerror="this.style.display='none'"/>
                  <span>${i.productName}</span>
                </div>
              </td>
              <td style="color:var(--muted);">${i.flavor}</td>
              <td><fmt:formatNumber value="${i.unitPrice}" type="number" groupingUsed="true"/>₫</td>
              <td>×${i.quantity}</td>

              <td>
                <c:choose>
                  <c:when test="${st == 'delivered' || st == 'completed'}">
                    <a class="btn btn-review"
                       href="${pageContext.request.contextPath}/review-form.jsp?orderId=${summary.orderID}&productId=${i.productID}">
                      Đánh giá
                    </a>
                  </c:when>
                  <c:otherwise>
                    <span class="review-disabled">Chưa khả dụng</span>
                  </c:otherwise>
                </c:choose>
              </td>

              <td class="text-right text-sp" style="padding-right:20px;">
                <fmt:formatNumber value="${i.lineTotal}" type="number" groupingUsed="true"/>₫
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>

      <div class="card-body">
        <div class="sum-wrap">
          <div class="sum-box">
            <div class="sum-row">
              <span class="label">Tạm tính</span>
              <span><fmt:formatNumber value="${summary.subTotal}" type="number" groupingUsed="true"/>₫</span>
            </div>
            <div class="sum-row">
              <span class="label">Phí vận chuyển</span>
              <span><fmt:formatNumber value="${summary.shippingFee}" type="number" groupingUsed="true"/>₫</span>
            </div>
            <div class="sum-total">
              <span>Tổng cộng</span>
              <span><fmt:formatNumber value="${summary.totalAmount}" type="number" groupingUsed="true"/>₫</span>
            </div>
          </div>
        </div>
      </div>

      <div class="footer-bar">
        <a class="btn btn-back" href="${pageContext.request.contextPath}/orders">← Quay lại đơn hàng</a>

        <c:if test="${st == 'pending'}">
          <form method="post" action="${pageContext.request.contextPath}/orders" style="display:inline">
            <input type="hidden" name="action" value="cancel"/>
            <input type="hidden" name="orderId" value="${summary.orderID}"/>
            <button class="btn btn-cancel" type="submit"
                    onclick="return confirm('Hủy đơn hàng này?')">Hủy đơn hàng</button>
          </form>
        </c:if>
      </div>
    </div>
  </c:if>
</div>
</body>
</html>