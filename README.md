# Lab 6 - Xử Lý Tín Hiệu Số (CO2036)

Mã nguồn Scilab cho Lab 6: tín hiệu và hệ thống trong miền tần số (biến đổi Fourier).

## Cấu trúc thư mục

Mỗi thư mục gồm file code và các hình mô phỏng do code tạo ra.

| Thư mục | File code | Nội dung |
|---|---|---|
| `Lab 6_Ex3` | `Ex3.sce` | Phổ biên độ và phổ pha của hai tín hiệu rời rạc |
| `Lab 6_Ex4` | `Ex4.sce` | Đáp ứng xung và đáp ứng tần số của hệ LTI |
| `Lab 6_Ex5` | `Ex5.sce` | Ngõ ra hệ LTI tính bằng biến đổi Fourier |
| `Lab 6_BT4_1` | `BT4_1.sce` | Sin chỉnh lưu toàn sóng: chuỗi Fourier, mật độ phổ công suất, Parseval |
| `Lab 6_BT4_2` | `BT4_2.sce` | Phổ của hai tín hiệu mũ liên tục |
| `Lab 6_BT4_3` | `BT4_3.sce` | Xung tam giác và tín hiệu tuần hoàn tương ứng |
| `Lab 6_BT4_4` | `BT4_4.sce` | Chuỗi Fourier rời rạc và hệ thức Parseval |
| `Lab 6_BT4_5` | `BT4_5.sce` | Mật độ phổ công suất của tín hiệu tuần hoàn |
| `Lab 6_BT4_9` | `BT4_9.sce` | Kiểm tra các biến đổi Fourier (cùng các tín hiệu của Exercise 2) |
| `Lab 6_BT4_10` | `BT4_10.sce` | Biến đổi Fourier ngược |
| `Lab 6_BT4_11` | `BT4_11.sce` | Tìm tín hiệu từ phần thực và phần ảo của phổ |

Exercise 1 và Exercise 2 là phần giải lý thuyết, trình bày trong báo cáo.

## Cách chạy

Dùng Scilab 2026.1.0. Chuyển thư mục làm việc của Scilab vào thư mục của bài rồi chạy file `.sce`, ví dụ:

```
exec("Ex3.sce", -1)
```

Hình mô phỏng được lưu (ghi đè) ngay trong thư mục đó.
