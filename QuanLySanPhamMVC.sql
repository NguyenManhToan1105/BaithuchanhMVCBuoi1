
CREATE DATABASE QuanLySanPhamMVC;
GO

USE QuanLySanPhamMVC;
GO

-- 4. Tạo bảng SanPham
CREATE TABLE SanPham (
    MaSanPham INT IDENTITY(1,1) PRIMARY KEY,
    TenSanPham NVARCHAR(200) NOT NULL,
    Gia DECIMAL(18,2) NOT NULL,
    GiaGoc DECIMAL(18,2) NULL,
    PhanTramGiam DECIMAL(5,2) NULL,
    HinhAnh NVARCHAR(500) NULL,
    MoTa NVARCHAR(500) NULL
);
GO

-- 5. Chèn dữ liệu mẫu
INSERT INTO SanPham (TenSanPham, Gia, GiaGoc, PhanTramGiam, HinhAnh, MoTa) VALUES
(N'Sweatshirt 2018 Off Shoulder', 110.00, 130.00, 15, 'https://via.placeholder.com/300x300?text=Shirt', N'Sweatshirt 2018 Off Shoulder'),
(N'Simple product', 50.00, NULL, NULL, 'https://via.placeholder.com/300x300?text=Camera', N'Simple product'),
(N'Super stereo earbuds', 110.00, 130.00, 15, 'https://via.placeholder.com/300x300?text=Red+Headphone', N'Super stereo earbuds'),
(N'Headset stereo headphones', 39.00, NULL, NULL, 'https://via.placeholder.com/300x300?text=Gold+Headphone', N'Headset stereo headphones'),
(N'New badger product', 80.00, NULL, NULL, 'https://via.placeholder.com/300x300?text=Cap', N'New badger product'),
(N'Affiliate Product', 29.00, NULL, NULL, 'https://via.placeholder.com/300x300?text=Jacket', N'Affiliate Product'),
(N'Engagement rings for women', 110.00, 130.00, 15, 'https://via.placeholder.com/300x300?text=Rings', N'Engagement rings for women'),
(N'Man concise classical', 80.00, NULL, NULL, 'https://via.placeholder.com/300x300?text=Necklace', N'Man concise classical');
GO


USE QuanLySanPhamMVC;
GO

-- Cập nhật ảnh cho từng sản phẩm (bạn có thể thay URL khác)
USE QuanLySanPhamMVC;
GO

-- Cập nhật hình ảnh với URL đang hoạt động
UPDATE SanPham SET HinhAnh = 'https://cdn.shopify.com/s/files/1/0293/9277/files/12-23-25_S2_34_B225LN4201_Blue_AF_IM_14-18-00_11908_BH.jpg?v=1767112460&width=461&height=691&crop=center' WHERE MaSanPham = 1;
UPDATE SanPham SET HinhAnh = 'https://cameramini.vn/wp-content/uploads/2025/02/Camera-mini-A5-1-300x300.jpg' WHERE MaSanPham = 2;
UPDATE SanPham SET HinhAnh = 'https://bizweb.dktcdn.net/100/546/156/products/1-min-ecb74398-5120-4774-bde6-c8158aaf7b6c.jpg?v=1745812393583' WHERE MaSanPham = 3;
UPDATE SanPham SET HinhAnh = 'https://images-na.ssl-images-amazon.com/images/I/81GmTkexzDL.jpg' WHERE MaSanPham = 4;
UPDATE SanPham SET HinhAnh = 'https://cdn-v2.kidsplaza.vn/media/catalog/product/_/m/_mg_0481.jpg' WHERE MaSanPham = 5;
UPDATE SanPham SET HinhAnh = 'https://anta.com.vn/products/ao-khoac-gio-the-thao-nam-a-rain-resistant-anta-1524c7605?srsltid=AfmBOopvBEpRfB-52i6T2uFeVwS1uuriBUHVTJUijyGD8hruA7B7PKMI' WHERE MaSanPham = 6;
UPDATE SanPham SET HinhAnh = 'https://mdjluxury.vn/wp-content/uploads/2018/08/NNU32-2.jpg' WHERE MaSanPham = 7;
UPDATE SanPham SET HinhAnh = 'https://product.hstatic.net/200000214785/product/z5693097919900_d9b89d38b17b98a95818b017976a9e5d_84b172aa5ebd4950bf7cd5a3cde3aa4a_1024x1024.jpg' WHERE MaSanPham = 8;
GO
-- 6. Kiểm tra kết quả
SELECT * FROM SanPham;

USE QuanLySanPhamMVC;
GO

INSERT INTO SanPham (TenSanPham, Gia, GiaGoc, PhanTramGiam, HinhAnh, MoTa) VALUES
(N'Sweatshirt 2018 Off Shoulder', 110.00, 130.00, 15, 'https://cdn.shopify.com/s/files/1/0293/9277/files/12-23-25_S2_34_B225LN4201_Blue_AF_IM_14-18-00_11908_BH.jpg?v=1767112460&width=461&height=691&crop=center', N'Áo thun thoải mái, chất liệu cao cấp, phong cách trẻ trung'),
(N'Simple product', 50.00, NULL, NULL, 'https://cameramini.vn/wp-content/uploads/2025/02/Camera-mini-A5-1-300x300.jpg', N'Sản phẩm đơn giản, chất lượng tốt, giá cả phải chăng'),
(N'Super stereo earbuds', 110.00, 130.00, 15, 'https://bizweb.dktcdn.net/100/546/156/products/1-min-ecb74398-5120-4774-bde6-c8158aaf7b6c.jpg?v=1745812393583', N'Tai nghe chất lượng cao, âm thanh sống động, chống ồn'),
(N'Headset stereo headphones', 39.00, NULL, NULL, 'https://images-na.ssl-images-amazon.com/images/I/81GmTkexzDL.jpg', N'Headset chụp tai, thiết kế hiện đại, êm ái'),
(N'New badger product', 80.00, NULL, NULL, 'https://cdn-v2.kidsplaza.vn/media/catalog/product/_/m/_mg_0481.jpg', N'Mũ thời trang, phong cách trẻ trung, chất liệu cao cấp'),
(N'Affiliate Product', 29.00, NULL, NULL, 'https://product.hstatic.net/200000690725/product/ewcw001_54058105257_o_8e31ef77217942c5a8e31a0738d2c495_master.jpg', N'Áo khoác nhẹ, thoải mái, phù hợp mọi thời tiết'),
(N'Engagement rings for women', 110.00, 130.00, 15, 'https://mdjluxury.vn/wp-content/uploads/2018/08/NNU32-2.jpg', N'Nhẫn cưới cao cấp, thiết kế tinh tế, sang trọng'),
(N'Man concise classical', 80.00, NULL, NULL, 'https://product.hstatic.net/200000214785/product/z5693097919900_d9b89d38b17b98a95818b017976a9e5d_84b172aa5ebd4950bf7cd5a3cde3aa4a_1024x1024.jpg', N'Dây chuyền nam lịch lãm, phong cách cổ điển');
GO

USE QuanLySanPhamMVC;
GO

-- Xóa sản phẩm có mã > 8
DELETE FROM SanPham WHERE MaSanPham > 8;
GO
