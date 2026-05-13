# 🪟 Hướng Dẫn Chạy Trên Windows (Dành riêng cho bạn)

Vì bạn đang sử dụng Windows, dưới đây là lộ trình tối ưu nhất để thiết lập môi trường và "hoàn thiện" các tài nguyên cần thiết cho bài Lab.

---

## 1. Các tài nguyên cần chuẩn bị (Prerequisites)

| Tài nguyên | Cách cài đặt / Kiểm tra | Ghi chú |
|------------|-------------------------|---------|
| **Docker Desktop** | Tải từ [Docker.com](https://www.docker.com/products/docker-desktop/) | **Bắt buộc**. Chọn "Use WSL 2" khi cài. |
| **WSL 2 (Ubuntu)** | Mở PowerShell Admin, chạy: `wsl --install` | **Khuyến nghị**. Giúp chạy các script `.sh` cực kỳ ổn định. |
| **Tài khoản Kaggle** | Đăng ký tại [Kaggle.com](https://www.kaggle.com/) | Dùng để chạy Notebook có GPU miễn phí. |
| **Cloudflared** | (Sẽ được cài tự động qua script bên dưới) | Dùng để tạo tunnel kết nối Kaggle về máy bạn. |

---

## 2. Các bước triển khai chi tiết

### Bước 1: Kích hoạt WSL & Docker Integration
1. Mở **Docker Desktop Settings** -> **Resources** -> **WSL Integration**.
2. Đảm bảo đã bật nút cho **Ubuntu** (hoặc distro bạn đang dùng).
3. Nhấn **Apply & Restart**.

### Bước 2: Chạy hệ thống (Dùng WSL để ổn định nhất)
Mở terminal **Ubuntu** (từ Start Menu) và chạy các lệnh sau:
```bash
# Di chuyển vào thư mục dự án (Ví dụ nếu bạn để ở ổ D)
cd /mnt/d/AI_VINUNI/Day\ 25/Day25-Lab-GPU-FinOps-Cost_Optimization

# Cấp quyền thực thi cho script
chmod +x run-linux.sh

# Khởi động các dịch vụ
./run-linux.sh start
```

### Bước 3: Tạo Tunnel (Kết nối với Kaggle)
Trong cùng terminal Ubuntu đó, chạy:
```bash
./run-linux.sh tunnel
```
**Quan trọng:** Đợi khoảng 10 giây, bạn sẽ thấy một dòng URL màu xanh dạng `https://xxx.trycloudflare.com`. Hãy copy URL này.

---

## 3. Hoàn thiện chương trình (Những phần cần điền)

Bạn cần thực hiện 2 thay đổi nhỏ để "kích hoạt" chương trình:

1. **Trong Notebook (`notebook/gpu_finops_lab.ipynb`):**
   - Tìm **Cell 2.5**: Điền Tên và MSSV của bạn vào `STUDENT_NAME` và `STUDENT_ID`.
   - Tìm **Cell 2**: Thay `GATEWAY_URL` bằng URL bạn vừa copy ở Bước 3.
   
2. **Kiểm tra dịch vụ:**
   Chạy lệnh sau trong terminal để đảm bảo mọi thứ đã "thông":
   ```bash
   ./run-linux.sh test
   ```
   Nếu tất cả hiện `[OK]`, nghĩa là chương trình đã hoàn thiện và sẵn sàng để bạn làm bài.

---

## 4. Cách nộp bài (Submission)

Sau khi chạy xong Notebook trên Kaggle:
1. Tải file Notebook đã chạy thành công (`.ipynb`) về máy.
2. Chụp ảnh các kết quả theo danh sách trong [SUBMISSION.md](SUBMISSION.md).
3. Gom tất cả vào thư mục theo cấu trúc: `[Ten_Cua_Ban]_GPU_FinOps_Submission/`.

---
**Mẹo nhỏ:** Nếu bạn gặp lỗi "Docker not found" trong WSL, hãy đóng terminal Ubuntu và mở lại sau khi đã bật Docker Desktop.
