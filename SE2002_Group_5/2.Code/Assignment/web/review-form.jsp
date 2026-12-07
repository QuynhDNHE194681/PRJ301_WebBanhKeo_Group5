<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>Đánh giá sản phẩm</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/review-form.css">

</head>
<body>
    <div class="box">
        <h2>Đánh giá sản phẩm</h2>

        <c:if test="${param.reviewError == '1'}">
            <div class="msg msg-error">Số sao phải từ 1 đến 5.</div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/add-review">
            <input type="hidden" name="orderId" value="${param.orderId}">
            <input type="hidden" name="productId" value="${param.productId}">

            <label for="rating">Số sao</label>
            <select name="rating" id="rating" required>
                <option value="5">5 sao</option>
                <option value="4">4 sao</option>
                <option value="3">3 sao</option>
                <option value="2">2 sao</option>
                <option value="1">1 sao</option>
            </select>

            <label for="comment">Nhận xét</label>
            <textarea name="comment" id="comment" placeholder="Viết đánh giá của bạn..."></textarea>

            <div class="actions">
                <button class="btn btn-primary" type="submit">Gửi đánh giá</button>
                <a class="btn btn-secondary"
                   href="${pageContext.request.contextPath}/order-detail?orderId=${param.orderId}">
                    Quay lại
                </a>
            </div>
        </form>
    </div>
</body>
</html>