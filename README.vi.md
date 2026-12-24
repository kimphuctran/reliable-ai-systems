# Reliable AI Systems: Federated, Explainable, and Physics-informed Intelligence

[English](README.md) · [Français](README.fr.md) · [Nederlands](README.nl.md) · **Tiếng Việt**

Chủ biên · Kim Phuc Tran  
Springer · Sắp xuất bản 24 tháng 5 năm 2027 · Springer Series in Reliability Engineering

[Sách tại Springer](https://link.springer.com/book/9783032484055) · [Mở thí nghiệm](https://kimphuctran.github.io/reliable-ai-systems/?lang=vi) · [Mô hình Python](lab.py) · [Bài tập](EXERCISES.md) · [BibTeX](book.bib)

## Mô hình dự báo nhiệt độ có dùng được ở nhà máy nóng hơn không?

Ba cơ sở chia sẻ các thống kê tóm tắt của hồi quy để ước lượng hai mô hình dự báo cho phút tiếp theo. Tại cơ sở thứ tư, thay đổi nhiệt độ không khí hoặc tốc độ làm mát và so sánh từng mô hình với dự báo giữ nguyên giá trị đo gần nhất.

[![Thí nghiệm với các thông số ban đầu](preview.webp)](https://kimphuctran.github.io/reliable-ai-systems/?lang=vi)

Tại cơ sở D, căn bậc hai của sai số bình phương trung bình là 1,328 °C với dự báo thô và 0,182 °C với mô hình nhiệt. Hãy giảm một nửa tốc độ làm mát và kiểm tra xem lợi thế này còn duy trì không.

So sánh cơ sở D với A–C. Thay đổi mức làm mát và giữ nguyên độ dịch chuyển nhiệt độ môi trường. Giả định vật lý nào không còn đúng ở cơ sở mới?

## Tái lập ví dụ

[Tải bài thực hành](https://github.com/kimphuctran/reliable-ai-systems/archive/refs/heads/master.zip), giải nén rồi mở cửa sổ dòng lệnh trong thư mục chứa `lab.py`. Dùng Python 3.10 trở lên. Mô hình chỉ sử dụng thư viện chuẩn.

```sh
python lab.py
python lab.py --csv results.csv
python -m unittest -v
python lab.py --help
```

Mở `index.html` để thực hành ngoại tuyến. Chọn **Ghim để so sánh**, di chuyển thanh trượt rồi so sánh các cột mới với vạch đen. Mục **Tái hiện cấu hình này bằng Python** cho biết lệnh tương ứng với thông số đã chọn. Tệp CSV giữ nguyên các kết quả chưa làm tròn.

Để tính lại mọi cấu hình và tạo lại `index.html`, chạy `python tools/build.py` tại thư mục gốc của kho mã. Chương trình đọc [thông tin sách](book.json) rồi chạy `lab.py` cho từng cấu hình.

## Thông tin sách

ISBN bản in 978-3-032-48405-5 · ISBN bản điện tử 978-3-032-48406-2

Tên tác giả hoặc chủ biên ở trên thuộc về cuốn sách. Bài thực hành độc lập này dùng dữ liệu mô phỏng, không trích nội dung hay kết quả nghiên cứu từ các chương sách.

[Tất cả bài thực hành](https://kimphuctran.github.io/book-labs/?lang=vi) · [Sách và kỷ yếu hội nghị](https://sites.google.com/view/kim-phuc-tran#h.xxx9knt3r6xg)
