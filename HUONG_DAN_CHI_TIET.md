# 📘 Hướng Dẫn Chi Tiết: GPU FinOps & Cost Optimization Lab

Dự án này là một bài lab thực hành chuyên sâu về **GPU FinOps** (Financial Operations cho GPU) và **Tối ưu hóa chi phí**. Bạn sẽ được trải nghiệm quy trình quản lý tài chính cho hạ tầng AI/ML thực tế.

---

## 1. Ý Nghĩa Của Dự Án

Trong kỷ nguyên AI, chi phí GPU là một trong những khoản chi lớn nhất của doanh nghiệp. Dự án này mô phỏng một hệ thống quản lý GPU thông minh giúp:
- **Giám sát (Monitoring):** Theo dõi hiệu suất sử dụng GPU để tránh lãng phí.
- **Quản lý chi phí (Cost Tracking):** Biết chính xác từng GPU, từng node đang tiêu tốn bao nhiêu tiền.
- **Tối ưu hóa với Spot Instance:** Sử dụng các máy ảo giá rẻ (giảm tới 70-90% chi phí) và cách xử lý khi máy bị thu hồi (preemption).
- **Tự động hóa (Autoscaling):** Tự động tăng số lượng GPU khi nhu cầu cao và giảm khi không sử dụng (giống KEDA).
- **Phân tích lãng phí (Waste Analysis):** Phát hiện các GPU đang ở trạng thái "idle" (chạy không) nhưng vẫn tốn tiền để đưa ra đề xuất xử lý.

---

## 2. Cấu Trúc Hệ Thống (Architecture)

Hệ thống bao gồm các dịch vụ chạy trong Docker:
1. **Gateway (Port 8000):** Điểm kết nối duy nhất.
2. **GPU Node Manager (Port 8001):** Mô phỏng cụm GPU (T4, A100, V100).
3. **Billing API (Port 8002):** Tính toán hóa đơn dựa trên thời gian sử dụng.
4. **Spot Manager (Port 8003):** Quản lý đấu thầu và thu hồi Spot GPU.
5. **Autoscaler (Port 8004):** Ra quyết định tăng/giảm node dựa trên utilization.
6. **Cost Tracker (Port 8005):** Tổng hợp dữ liệu, tính toán phần trăm lãng phí và đưa ra lời khuyên.

---

## 3. Quy Trình Thực Hiện (Workflow)

### Bước 1: Khởi động Local Services (WSL/Linux/Mac)
Mở terminal tại thư mục dự án và chạy:
```bash
./run-linux.sh start
```
*Đợi các dịch vụ hiển thị trạng thái `UP`.*

### Bước 2: Tạo Đường Hầm (Tunnel)
Do Notebook chạy trên Cloud (Kaggle) cần kết nối về máy bạn:
```bash
./run-linux.sh tunnel
```
**Lưu ý:** Copy địa chỉ có dạng `https://xxx.trycloudflare.com` hiển thị trên màn hình.

### Bước 3: Cấu Hình Notebook
1. Truy cập [Kaggle](https://www.kaggle.com/) và tạo Notebook mới.
2. Upload file `notebook/gpu_finops_lab.ipynb`.
3. Bật GPU trong phần **Settings** (chọn GPU T4 x2).
4. **Điền thông tin:** Tại Cell 2.5, điền Tên và MSSV của bạn.
5. **Cấu hình URL:** Tại Cell 2, dán địa chỉ Tunnel bạn vừa copy vào biến `GATEWAY_URL`.

### Bước 4: Chạy Lab và Chụp Ảnh Minh Chứng
- Chạy lần lượt các Cell từ Part 1 đến Part 8.5.
- Chụp ảnh screenshot theo đúng yêu cầu trong file `SUBMISSION.md`.
- **Lưu ý:** Luôn để phần Header thông tin sinh viên hiển thị trong ảnh chụp.

---

## 4. Các Mẹo Tối Ưu Hóa (Key Insights)

- **FP32 vs AMP:** Trong Part 8, bạn sẽ thấy Mixed Precision (AMP) giúp train nhanh hơn và giảm chi phí đáng kể mà không ảnh hưởng nhiều đến độ chính xác.
- **Spot Instances:** Luôn ưu tiên dùng Spot cho các tác vụ có khả năng tự lưu (checkpointing) để tiết kiệm tiền.
- **Right-sizing:** Nếu Utilization < 30%, hãy cân nhắc đổi sang loại GPU yếu hơn hoặc giảm số lượng node.

---
*Chúc bạn hoàn thành bài lab xuất sắc!*
