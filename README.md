# Tiệm Bánh Kẹo – Website thương mại điện tử

Website bán bánh kẹo trực tuyến gồm phân hệ **khách hàng** (duyệt sản phẩm, giỏ hàng, đặt hàng) và phân hệ **quản trị** (sản phẩm, kho, đơn hàng, mã giảm giá, thống kê). Đồ án môn PRJ301, làm theo nhóm.

## Công nghệ
- Java Servlet / JSP, JSTL, mô hình MVC (Controller – DAO – Model)
- SQL Server (JDBC)
- Apache NetBeans (Ant project), HTML/CSS/JavaScript

## Chức năng chính
**Khách hàng:** đăng ký/đăng nhập, đổi mật khẩu, xem và lọc sản phẩm theo danh mục, chi tiết sản phẩm (biến thể, ảnh), gợi ý tìm kiếm, giỏ hàng, mua ngay, đặt hàng, quản lý địa chỉ, lịch sử đơn hàng, đánh giá sản phẩm, nhận mã giảm giá.

**Quản trị / nhân viên:** dashboard, danh mục, sản phẩm và biến thể, kho (nhập kho, theo dõi tồn), đơn hàng, vận chuyển, mã giảm giá, đánh giá, tài khoản người dùng. Phân quyền bằng `AuthFilter`.

## Cơ sở dữ liệu
18 bảng: `Users, Category, Products, ProductVariants, ProductImages, Inventory, Review, Cart, CartItem, Voucher, Orders, OrderDetail, Payment, Shipment, UserAddress, UserViolation, UserVoucher, Notifications`.
Script nằm trong `2.Code/Database/`: `Create_Table.sql` (tạo bảng) và `Insert.sql` (dữ liệu mẫu).

## Cách chạy
1. Cài JDK, Apache NetBeans, Tomcat, SQL Server.
2. Chạy `Create_Table.sql`, sau đó `Insert.sql`.
3. Mở `2.Code/Assignment` bằng NetBeans, sửa `src/java/dal/DBContext.java`: URL, **tên database** (phải trùng với database bạn đã tạo ở bước 2), user, password của máy bạn.
4. Build và chạy trên server.

## Cấu trúc thư mục
```
1.Document/   Báo cáo, kế hoạch
2.Code/
  Assignment/src/java/{controller,dal,model}
  Assignment/web/        JSP, CSS, ảnh
  Database/              Create_Table.sql, Insert.sql
