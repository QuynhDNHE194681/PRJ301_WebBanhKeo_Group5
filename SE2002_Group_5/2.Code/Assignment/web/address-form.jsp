<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>${mode == 'edit' ? 'Cập nhật địa chỉ' : 'Thêm địa chỉ mới'} - BánhKẹo</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/address-form.css">

</head>
<body>
<nav>
  <div class="nav-inner">
    <a class="logo" href="${pageContext.request.contextPath}/">Bánh Kẹo</a>
  </div>
</nav>

<div class="box">
  <div class="card">
    <div class="card-head">
      <h2>${mode == 'edit' ? 'Cập nhật địa chỉ' : 'Thêm địa chỉ mới'}</h2>
    </div>
    <div class="card-body">
      <c:if test="${not empty error}">
        <div class="msg-err">${error}</div>
      </c:if>

      <form method="post" action="${pageContext.request.contextPath}/address-form">
        <input type="hidden" name="mode" value="${mode}"/>
        <c:if test="${mode == 'edit'}">
          <input type="hidden" name="id" value="${addr.addressID}"/>
        </c:if>

        <div class="field">
          <label>Họ và tên người nhận <span style="color:var(--sp);">*</span></label>
          <input type="text" name="fullName"
                 value="${mode == 'edit' ? addr.fullName : ''}"
                 placeholder="Nguyễn Văn A" required/>
        </div>
        <div class="field">
          <label>Số điện thoại <span style="color:var(--sp);">*</span></label>
          <input type="text" name="phone"
                 value="${mode == 'edit' ? addr.phone : ''}"
                 placeholder="09xxxxxxxx" required/>
        </div>
        <div class="field">
          <label>Địa chỉ đầy đủ <span style="color:var(--sp);">*</span></label>
          <textarea name="addressLine"
                    placeholder="Số nhà, tên đường, phường/xã, quận/huyện, tỉnh/thành phố" required
          ><c:if test="${mode == 'edit'}">${addr.addressLine}</c:if></textarea>
        </div>
        <div class="field">
          <label class="chk-row">
            <input type="checkbox" name="makeDefault" value="1"
                   ${mode == 'edit' && addr.defaultAddr ? 'checked' : ''}/>
            Đặt làm địa chỉ mặc định
          </label>
        </div>

        <div class="btn-row">
          <a class="btn-cancel" href="${pageContext.request.contextPath}/address">Trở lại</a>
          <button class="btn-save" type="submit">
            ${mode == 'edit' ? 'Lưu thay đổi' : 'Hoàn thành'}
          </button>
        </div>
      </form>
    </div>
  </div>
</div>
</body>
</html>
