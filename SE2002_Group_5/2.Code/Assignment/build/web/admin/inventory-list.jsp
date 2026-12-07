<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"/>
<title>Quản lý kho hàng</title>



<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/inventory-list.css">

</head>

<body>
    <%@ include file="_nav.jsp" %>

<div class="main-wrap">

<div class="topbar">
<h1>Quản lý kho hàng</h1>
</div>

<div class="content">

<table>

<thead>
<tr>
<th>ID</th>
<th>Sản phẩm</th>
<th>Tổng tồn</th>
<th>Kho</th>
<th>Cập nhật</th>
<th>Hành động</th>
</tr>
</thead>

<tbody>

<c:choose>

<c:when test="${not empty inventoryList}">

<c:forEach var="item" items="${inventoryList}">

<tr>

<td>${item.productID}</td>

<td>
<div style="display:flex;align-items:center;gap:12px;">

<img src="${empty item.image ? pageContext.request.contextPath.concat('/images/no-image.png') : item.image}"
     alt="${item.productName}"
     style="width:60px;height:60px;object-fit:cover;border-radius:10px;border:1px solid #eee">

<span>${item.productName}</span>

</div>
</td>

<td>
<span class="stock-badge">
${item.totalStock}
</span>
</td>

<td>
${item.warehouseLocation}
</td>

<td>
${item.updatedTime}
</td>

<td>

<a class="btn-action"
   href="${pageContext.request.contextPath}/inventory?action=detail&productID=${item.productID}">
Xem vị
</a>

</td>

</tr>

</c:forEach>

</c:when>

<c:otherwise>

<tr>

<td colspan="6"
    style="text-align:center;padding:30px;color:#888">

Chưa có dữ liệu kho hàng.

</td>

</tr>

</c:otherwise>

</c:choose>

</tbody>

</table>


<c:if test="${totalPages > 1}">

<div class="pagination">

<c:forEach begin="1" end="${totalPages}" var="i">

<a class="page-btn ${i == currentPage ? 'active' : ''}"

href="${pageContext.request.contextPath}/inventory?action=list&page=${i}">

${i}

</a>

</c:forEach>

</div>

</c:if>


</div>

</div>

</body>

</html>