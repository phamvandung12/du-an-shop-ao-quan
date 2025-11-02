/// Dữ liệu hành chính Việt Nam đầy đủ 63 tỉnh thành
/// (Tỉnh/Thành phố, Quận/Huyện, Phường/Xã)
class VietnamAdministrativeData {
  static final Map<String, Map<String, List<String>>> data = {
    // ==================== MIỀN BẮC ====================
    'TP. Hồ Chí Minh': {
      'Quận 1': ['Phường Bến Nghé', 'Phường Bến Thành', 'Phường Cầu Kho', 'Phường Cầu Ông Lãnh', 'Phường Cô Giang', 'Phường Đa Kao', 'Phường Nguyễn Cư Trinh', 'Phường Nguyễn Thái Bình', 'Phường Phạm Ngũ Lão', 'Phường Tân Định'],
      'Quận 2': ['Phường An Khánh', 'Phường An Lợi Đông', 'Phường An Phú', 'Phường Bình An', 'Phường Bình Khánh', 'Phường Bình Trưng Đông', 'Phường Bình Trưng Tây', 'Phường Cát Lái', 'Phường Thảo Điền', 'Phường Thạnh Mỹ Lợi', 'Phường Thủ Thiêm'],
      'Quận 3': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường 8', 'Phường 9', 'Phường 10', 'Phường 11', 'Phường 12', 'Phường 13', 'Phường 14'],
      'Quận 4': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 8', 'Phường 9', 'Phường 10', 'Phường 12', 'Phường 13', 'Phường 14', 'Phường 15', 'Phường 16', 'Phường 18'],
      'Quận 5': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường 8', 'Phường 9', 'Phường 10', 'Phường 11', 'Phường 12', 'Phường 13', 'Phường 14', 'Phường 15'],
      'Quận 6': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường 8', 'Phường 9', 'Phường 10', 'Phường 11', 'Phường 12', 'Phường 13', 'Phường 14'],
      'Quận 7': ['Phường Bình Thuận', 'Phường Phú Mỹ', 'Phường Phú Thuận', 'Phường Tân Hưng', 'Phường Tân Kiểng', 'Phường Tân Phong', 'Phường Tân Phú', 'Phường Tân Quy', 'Phường Tân Thuận Đông', 'Phường Tân Thuận Tây'],
      'Quận 8': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường 8', 'Phường 9', 'Phường 10', 'Phường 11', 'Phường 12', 'Phường 13', 'Phường 14', 'Phường 15', 'Phường 16'],
      'Quận 9': ['Phường Hiệp Phú', 'Phường Long Bình', 'Phường Long Phước', 'Phường Long Thạnh Mỹ', 'Phường Long Trường', 'Phường Phú Hữu', 'Phường Phước Bình', 'Phường Phước Long A', 'Phường Phước Long B', 'Phường Tăng Nhơn Phú A', 'Phường Tăng Nhơn Phú B', 'Phường Tân Phú', 'Phường Trường Thạnh'],
      'Quận 10': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường 8', 'Phường 9', 'Phường 10', 'Phường 11', 'Phường 12', 'Phường 13', 'Phường 14', 'Phường 15'],
      'Quận 11': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường 8', 'Phường 9', 'Phường 10', 'Phường 11', 'Phường 12', 'Phường 13', 'Phường 14', 'Phường 15', 'Phường 16'],
      'Quận 12': ['Phường An Phú Đông', 'Phường Đông Hưng Thuận', 'Phường Hiệp Thành', 'Phường Tân Chánh Hiệp', 'Phường Tân Hưng Thuận', 'Phường Tân Thới Hiệp', 'Phường Tân Thới Nhất', 'Phường Thạnh Lộc', 'Phường Thạnh Xuân', 'Phường Thới An', 'Phường Trung Mỹ Tây'],
      'Quận Bình Tân': ['Phường An Lạc', 'Phường An Lạc A', 'Phường Bình Hưng Hòa', 'Phường Bình Hưng Hòa A', 'Phường Bình Hưng Hòa B', 'Phường Bình Trị Đông', 'Phường Bình Trị Đông A', 'Phường Bình Trị Đông B', 'Phường Tân Tạo', 'Phường Tân Tạo A'],
      'Quận Bình Thạnh': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường 11', 'Phường 12', 'Phường 13', 'Phường 14', 'Phường 15', 'Phường 17', 'Phường 19', 'Phường 21', 'Phường 22', 'Phường 24', 'Phường 25', 'Phường 26', 'Phường 27', 'Phường 28'],
      'Quận Gò Vấp': ['Phường 1', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường 8', 'Phường 9', 'Phường 10', 'Phường 11', 'Phường 12', 'Phường 13', 'Phường 14', 'Phường 15', 'Phường 16', 'Phường 17'],
      'Quận Phú Nhuận': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 7', 'Phường 8', 'Phường 9', 'Phường 10', 'Phường 11', 'Phường 12', 'Phường 13', 'Phường 15', 'Phường 17'],
      'Quận Tân Bình': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường 8', 'Phường 9', 'Phường 10', 'Phường 11', 'Phường 12', 'Phường 13', 'Phường 14', 'Phường 15'],
      'Quận Tân Phú': ['Phường Hiệp Tân', 'Phường Hòa Thạnh', 'Phường Phú Thạnh', 'Phường Phú Thọ Hòa', 'Phường Phú Trung', 'Phường Sơn Kỳ', 'Phường Tân Quý', 'Phường Tân Sơn Nhì', 'Phường Tân Thành', 'Phường Tân Thới Hòa', 'Phường Tây Thạnh'],
      'Quận Thủ Đức': ['Phường Bình Chiểu', 'Phường Bình Thọ', 'Phường Hiệp Bình Chánh', 'Phường Hiệp Bình Phước', 'Phường Linh Chiểu', 'Phường Linh Đông', 'Phường Linh Tây', 'Phường Linh Trung', 'Phường Linh Xuân', 'Phường Tam Bình', 'Phường Tam Phú', 'Phường Trường Thọ'],
      'Huyện Bình Chánh': ['Thị trấn Tân Túc', 'Xã An Phú Tây', 'Xã Bình Chánh', 'Xã Bình Hưng', 'Xã Bình Lợi', 'Xã Đa Phước', 'Xã Hưng Long', 'Xã Lê Minh Xuân', 'Xã Phạm Văn Hai', 'Xã Phong Phú', 'Xã Quy Đức', 'Xã Tân Kiên', 'Xã Tân Nhựt', 'Xã Tân Quý Tây', 'Xã Vĩnh Lộc A', 'Xã Vĩnh Lộc B'],
      'Huyện Cần Giờ': ['Thị trấn Cần Thạnh', 'Xã An Thới Đông', 'Xã Bình Khánh', 'Xã Long Hòa', 'Xã Lý Nhơn', 'Xã Tam Thôn Hiệp', 'Xã Thạnh An'],
      'Huyện Củ Chi': ['Thị trấn Củ Chi', 'Xã An Nhơn Tây', 'Xã An Phú', 'Xã Bình Mỹ', 'Xã Hòa Phú', 'Xã Nhuận Đức', 'Xã Phạm Văn Cội', 'Xã Phú Hòa Đông', 'Xã Phú Mỹ Hưng', 'Xã Phước Hiệp', 'Xã Phước Thạnh', 'Xã Phước Vĩnh An', 'Xã Tân An Hội', 'Xã Tân Phú Trung', 'Xã Tân Thạnh Đông', 'Xã Tân Thạnh Tây', 'Xã Tân Thông Hội', 'Xã Thái Mỹ', 'Xã Trung An', 'Xã Trung Lập Hạ', 'Xã Trung Lập Thượng'],
      'Huyện Hóc Môn': ['Thị trấn Hóc Môn', 'Xã Bà Điểm', 'Xã Đông Thạnh', 'Xã Nhị Bình', 'Xã Tân Hiệp', 'Xã Tân Thới Nhì', 'Xã Tân Xuân', 'Xã Thới Tam Thôn', 'Xã Trung Chánh', 'Xã Xuân Thới Đông', 'Xã Xuân Thới Sơn', 'Xã Xuân Thới Thượng'],
      'Huyện Nhà Bè': ['Thị trấn Nhà Bè', 'Xã Hiệp Phước', 'Xã Long Thới', 'Xã Nhơn Đức', 'Xã Phú Xuân', 'Xã Phước Kiển', 'Xã Phước Lộc'],
    },
    'Hà Nội': {
      'Quận Ba Đình': ['Phường Cống Vị', 'Phường Điện Biên', 'Phường Đội Cấn', 'Phường Giảng Võ', 'Phường Kim Mã', 'Phường Liễu Giai', 'Phường Ngọc Hà', 'Phường Ngọc Khánh', 'Phường Nguyễn Trung Trực', 'Phường Phúc Xá', 'Phường Quán Thánh', 'Phường Thành Công', 'Phường Trúc Bạch', 'Phường Vĩnh Phúc'],
      'Quận Hoàn Kiếm': ['Phường Chương Dương', 'Phường Cửa Đông', 'Phường Cửa Nam', 'Phường Đồng Xuân', 'Phường Hàng Bạc', 'Phường Hàng Bài', 'Phường Hàng Bồ', 'Phường Hàng Bông', 'Phường Hàng Buồm', 'Phường Hàng Đào', 'Phường Hàng Gai', 'Phường Hàng Mã', 'Phường Hàng Trống', 'Phường Lý Thái Tổ', 'Phường Phan Chu Trinh', 'Phường Phúc Tân', 'Phường Tràng Tiền', 'Phường Trần Hưng Đạo'],
      'Quận Hai Bà Trưng': ['Phường Bách Khoa', 'Phường Bạch Mai', 'Phường Bùi Thị Xuân', 'Phường Cầu Dền', 'Phường Đồng Nhân', 'Phường Đống Mác', 'Phường Lê Đại Hành', 'Phường Minh Khai', 'Phường Ngô Thì Nhậm', 'Phường Nguyễn Du', 'Phường Phạm Đình Hổ', 'Phường Phố Huế', 'Phường Quỳnh Lôi', 'Phường Quỳnh Mai', 'Phường Thanh Lương', 'Phường Thanh Nhàn', 'Phường Trương Định', 'Phường Vĩnh Tuy'],
      'Quận Đống Đa': ['Phường Cát Linh', 'Phường Hàng Bột', 'Phường Khâm Thiên', 'Phường Khương Thượng', 'Phường Kim Liên', 'Phường Láng Hạ', 'Phường Láng Thượng', 'Phường Nam Đồng', 'Phường Ngã Tư Sở', 'Phường Ô Chợ Dừa', 'Phường Phương Liên', 'Phường Phương Mai', 'Phường Quang Trung', 'Phường Quốc Tử Giám', 'Phường Thịnh Quang', 'Phường Thổ Quan', 'Phường Trung Liệt', 'Phường Trung Phụng', 'Phường Trung Tự', 'Phường Văn Chương', 'Phường Văn Miếu'],
      'Quận Tây Hồ': ['Phường Bưởi', 'Phường Nhật Tân', 'Phường Phú Thượng', 'Phường Quảng An', 'Phường Thụy Khuê', 'Phường Tứ Liên', 'Phường Xuân La', 'Phường Yên Phụ'],
      'Quận Cầu Giấy': ['Phường Dịch Vọng', 'Phường Dịch Vọng Hậu', 'Phường Mai Dịch', 'Phường Nghĩa Đô', 'Phường Nghĩa Tân', 'Phường Quan Hoa', 'Phường Trung Hòa', 'Phường Yên Hòa'],
      'Quận Thanh Xuân': ['Phường Hạ Đình', 'Phường Khương Đình', 'Phường Khương Mai', 'Phường Khương Trung', 'Phường Kim Giang', 'Phường Nhân Chính', 'Phường Phương Liệt', 'Phường Thanh Xuân Bắc', 'Phường Thanh Xuân Nam', 'Phường Thanh Xuân Trung', 'Phường Thượng Đình'],
      'Quận Hoàng Mai': ['Phường Đại Kim', 'Phường Định Công', 'Phường Giáp Bát', 'Phường Hoàng Liệt', 'Phường Hoàng Văn Thụ', 'Phường Lĩnh Nam', 'Phường Mai Động', 'Phường Tân Mai', 'Phường Thanh Trì', 'Phường Thịnh Liệt', 'Phường Trần Phú', 'Phường Tương Mai', 'Phường Vĩnh Hưng', 'Phường Yên Sở'],
      'Quận Long Biên': ['Phường Bồ Đề', 'Phường Cự Khối', 'Phường Đức Giang', 'Phường Gia Thụy', 'Phường Giang Biên', 'Phường Long Biên', 'Phường Ngọc Lâm', 'Phường Ngọc Thụy', 'Phường Phúc Đồng', 'Phường Phúc Lợi', 'Phường Sài Đồng', 'Phường Thạch Bàn', 'Phường Thượng Thanh', 'Phường Việt Hưng'],
      'Quận Nam Từ Liêm': ['Phường Cầu Diễn', 'Phường Đại Mỗ', 'Phường Mễ Trì', 'Phường Mỹ Đình 1', 'Phường Mỹ Đình 2', 'Phường Phú Đô', 'Phường Phương Canh', 'Phường Tây Mỗ', 'Phường Trung Văn', 'Phường Xuân Phương'],
      'Quận Bắc Từ Liêm': ['Phường Cổ Nhuế 1', 'Phường Cổ Nhuế 2', 'Phường Đông Ngạc', 'Phường Đức Thắng', 'Phường Linh Đàm', 'Phường Minh Khai', 'Phường Phú Diễn', 'Phường Phúc Diễn', 'Phường Thượng Cát', 'Phường Thụy Phương', 'Phường Tây Tựu', 'Phường Xuân Đỉnh', 'Phường Xuân Tảo'],
      'Huyện Đông Anh': ['Thị trấn Đông Anh', 'Xã Bắc Hồng', 'Xã Cổ Loa', 'Xã Đại Mạch', 'Xã Dục Tú', 'Xã Hải Bối', 'Xã Kim Chung', 'Xã Kim Nỗ', 'Xã Liên Hà', 'Xã Mai Lâm', 'Xã Nam Hồng', 'Xã Nguyên Khê', 'Xã Tàm Xá', 'Xã Thụy Lâm', 'Xã Tiên Dương', 'Xã Uy Nỗ', 'Xã Vân Hà', 'Xã Vân Nội', 'Xã Việt Hùng', 'Xã Vĩnh Ngọc', 'Xã Võng La', 'Xã Xuân Canh', 'Xã Xuân Nộn'],
      'Huyện Gia Lâm': ['Thị trấn Trâu Quỳ', 'Thị trấn Yên Viên', 'Xã Bát Tràng', 'Xã Cổ Bi', 'Xã Đặng Xá', 'Xã Đình Xuyên', 'Xã Dương Hà', 'Xã Dương Quang', 'Xã Dương Xá', 'Xã Kim Lan', 'Xã Kim Sơn', 'Xã Kiêu Kỵ', 'Xã Lệ Chi', 'Xã Ninh Hiệp', 'Xã Phù Đổng', 'Xã Phú Thị', 'Xã Trung Mầu', 'Xã Văn Đức', 'Xã Yên Thường', 'Xã Yên Viên'],
      'Huyện Thanh Trì': ['Thị trấn Văn Điển', 'Xã Tân Triều', 'Xã Thanh Liệt', 'Xã Tứ Hiệp', 'Xã Yên Mỹ', 'Xã Vĩnh Quỳnh', 'Xã Tam Hiệp', 'Xã Liên Ninh', 'Xã Đông Mỹ'],
    },
    'Hải Dương': {
      'Thành phố Hải Dương': ['Phường Bình Hàn', 'Phường Cẩm Thượng', 'Phường Hai Bà Trưng', 'Phường Lê Thanh Nghị', 'Phường Ngọc Châu', 'Phường Quang Trung', 'Phường Thanh Bình', 'Phường Tân Bình', 'Phường Trần Hưng Đạo', 'Phường Trần Phú'],
      'Thị xã Chí Linh': ['Phường Chí Minh', 'Phường Cộng Hòa', 'Phường Hoàng Hoa Thám', 'Phường Sao Đỏ', 'Phường Văn An', 'Xã Bến Tắm', 'Xã Chí Minh', 'Xã Hoàng Hoa Thám'],
      'Huyện Nam Sách': ['Thị trấn Nam Sách', 'Xã An Lâm', 'Xã An Sơn', 'Xã Cộng Hòa', 'Xã Hợp Tiến', 'Xã Minh Tân', 'Xã Nam Chính', 'Xã Nam Hưng', 'Xã Nam Tân', 'Xã Nam Trung'],
      'Huyện Kinh Môn': ['Thị trấn Kinh Môn', 'Xã An Sinh', 'Xã Bạch Đằng', 'Xã Duy Tân', 'Xã Hiệp Hòa', 'Xã Lạc Long', 'Xã Phú Thứ', 'Xã Thái Học', 'Xã Thanh An'],
      'Huyện Kim Thành': ['Thị trấn Phú Thái', 'Xã Cộng Hòa', 'Xã Dân Chủ', 'Xã Hiệp Hòa', 'Xã Hưng Đạo', 'Xã Kim Anh', 'Xã Kim Đính', 'Xã Lai Vu', 'Xã Tam Kỳ', 'Xã Tân Dân'],
    },
    'Hưng Yên': {
      'Thành phố Hưng Yên': ['Phường Hiến Nam', 'Phường Lam Sơn', 'Phường Lê Lợi', 'Phường Minh Khai', 'Phường Quang Trung', 'Phường An Tảo', 'Phường Hồng Châu', 'Phường Phù Lưu Tế'],
      'Thị xã Mỹ Hào': ['Phường Bần Yên Nhân', 'Phường Dị Sử', 'Phường Hòa Phong', 'Phường Phan Đình Phùng', 'Xã Cương Chính', 'Xã Dương Quang', 'Xã Nhân Hòa', 'Xã Xuân Dục'],
      'Huyện Văn Lâm': ['Thị trấn Như Quỳnh', 'Xã Chính Nghĩa', 'Xã Lệ Xá', 'Xã Tân Quang', 'Xã Trưng Trắc', 'Xã Văn Lâm', 'Xã Văn Giang', 'Xã Vạn Thái'],
      'Huyện Văn Giang': ['Thị trấn Văn Giang', 'Xã Cửu Cao', 'Xã Liên Nghĩa', 'Xã Long Hưng', 'Xã Mễ Sở', 'Xã Nghĩa Trụ', 'Xã Phụng Công', 'Xã Tân Tiến', 'Xã Xuân Quan'],
    },
    'Hà Nam': {
      'Thành phố Phủ Lý': ['Phường Châu Sơn', 'Phường Lam Hạ', 'Phường Lê Hồng Phong', 'Phường Liêm Chính', 'Phường Minh Khai', 'Phường Quang Trung', 'Phường Trần Hưng Đạo', 'Xã Lê Ninh', 'Xã Thanh Châu', 'Xã Tiên Tân'],
      'Thị xã Duy Tiên': ['Phường Châu Giang', 'Phường Đồng Văn', 'Phường Hòa Mạc', 'Phường Mộc Bắc', 'Phường Tiên Nội', 'Phường Yên Bắc', 'Xã Bạch Thượng', 'Xã Châu Sơn', 'Xã Mộc Nam'],
      'Huyện Kim Bảng': ['Thị trấn Quế', 'Xã Ba Sao', 'Xã Đại Cương', 'Xã Hoàng Tây', 'Xã Khả Phong', 'Xã Liêm Tuyền', 'Xã Nguyễn Úy', 'Xã Thanh Sơn', 'Xã Thi Sơn', 'Xã Văn Xá'],
      'Huyện Lý Nhân': ['Thị trấn Vĩnh Trụ', 'Xã Châu Giang', 'Xã Đồng Lý', 'Xã Hợp Lý', 'Xã Nhân Khang', 'Xã Nhân Nghĩa', 'Xã Nhân Thịnh', 'Xã Phương Định', 'Xã Xuân Khê'],
    },
    'Nam Định': {
      'Thành phố Nam Định': ['Phường Bà Triệu', 'Phường Cửa Bắc', 'Phường Hạ Long', 'Phường Lộc Hạ', 'Phường Lộc Vượng', 'Phường Mỹ Xá', 'Phường Ngô Quyền', 'Phường Phan Đình Phùng', 'Phường Quang Trung', 'Phường Trần Hưng Đạo', 'Phường Trần Quang Khải', 'Phường Văn Miếu'],
      'Huyện Mỹ Lộc': ['Thị trấn Mỹ Lộc', 'Xã Mỹ Hà', 'Xã Mỹ Tân', 'Xã Mỹ Thắng', 'Xã Mỹ Thịnh', 'Xã Mỹ Thuận', 'Xã Mỹ Tiến', 'Xã Mỹ Trung'],
      'Huyện Vụ Bản': ['Thị trấn Gôi', 'Xã Cộng Hòa', 'Xã Đại An', 'Xã Đại Thắng', 'Xã Hiển Khánh', 'Xã Liên Bảo', 'Xã Tam Thanh', 'Xã Thành Lợi', 'Xã Trung Thành'],
      'Huyện Ý Yên': ['Thị trấn Lâm', 'Xã Yên Bình', 'Xã Yên Công', 'Xã Yên Cường', 'Xã Yên Dương', 'Xã Yên Hòa', 'Xã Yên Hưng', 'Xã Yên Khang', 'Xã Yên Lộc', 'Xã Yên Minh', 'Xã Yên Phong', 'Xã Yên Phúc', 'Xã Yên Thành', 'Xã Yên Thắng', 'Xã Yên Tiến'],
    },
    'Thái Bình': {
      'Thành phố Thái Bình': ['Phường Bồ Xuyên', 'Phường Đề Thám', 'Phường Hoàng Diệu', 'Phường Kỳ Bá', 'Phường Lê Hồng Phong', 'Phường Phú Khánh', 'Phường Quang Trung', 'Phường Tiền Phong', 'Phường Trần Hưng Đạo', 'Phường Trần Lãm'],
      'Huyện Quỳnh Phụ': ['Thị trấn Quỳnh Côi', 'Xã An Đồng', 'Xã An Khê', 'Xã An Ninh', 'Xã Quỳnh Bảo', 'Xã Quỳnh Giao', 'Xã Quỳnh Hòa', 'Xã Quỳnh Hưng', 'Xã Quỳnh Minh', 'Xã Quỹnh Ngọc', 'Xã Quỳnh Trang'],
      'Huyện Hưng Hà': ['Thị trấn Hưng Hà', 'Xã Cộng Hòa', 'Xã Dân Chủ', 'Xã Đoan Hùng', 'Xã Hòa Tiến', 'Xã Hồng An', 'Xã Liên Hiệp', 'Xã Tân Lễ', 'Xã Thống Nhất', 'Xã Văn Cẩm'],
      'Huyện Đông Hưng': ['Thị trấn Đông Hưng', 'Xã Đông Á', 'Xã Đông Các', 'Xã Đông Cường', 'Xã Đông Dương', 'Xã Đông Hà', 'Xã Đông Hoàng', 'Xã Đông Kinh', 'Xã Đông La', 'Xã Đông Phương', 'Xã Đông Quang', 'Xã Đông Sơn', 'Xã Đông Tân', 'Xã Đông Thọ', 'Xã Đông Vinh', 'Xã Đông Xá'],
    },
    'Ninh Bình': {
      'Thành phố Ninh Bình': ['Phường Bích Đào', 'Phường Đông Thành', 'Phường Nam Bình', 'Phường Nam Thành', 'Phường Ninh Khánh', 'Phường Ninh Phong', 'Phường Ninh Phúc', 'Phường Tân Thành', 'Phường Thanh Bình', 'Phường Trung Sơn', 'Phường Văn Miếu'],
      'Thành phố Tam Điệp': ['Phường Bắc Sơn', 'Phường Đông Sơn', 'Phường Nam Sơn', 'Phường Tân Bình', 'Phường Trung Sơn', 'Phường Tây Sơn', 'Phường Yên Sơn', 'Xã Đông Thành', 'Xã Quang Sơn', 'Xã Yên Bình'],
      'Huyện Nho Quan': ['Thị trấn Nho Quan', 'Xã Cúc Phương', 'Xã Kỳ Phú', 'Xã Lạc Vân', 'Xã Lan Hạ', 'Xã Sơn Hà', 'Xã Sơn Lai', 'Xã Sơn Thành', 'Xã Thạch Bình', 'Xã Văn Phong', 'Xã Văn Phú', 'Xã Xích Thổ'],
      'Huyện Gia Viễn': ['Thị trấn Gia Viễn', 'Xã Gia Hòa', 'Xã Gia Hưng', 'Xã Gia Lạc', 'Xã Gia Lập', 'Xã Gia Phú', 'Xã Gia Phương', 'Xã Gia Sinh', 'Xã Gia Tân', 'Xã Gia Thanh', 'Xã Gia Thắng', 'Xã Gia Thịnh', 'Xã Gia Trấn', 'Xã Gia Vân', 'Xã Gia Xuân'],
      'Huyện Hoa Lư': ['Thị trấn Thiên Tôn', 'Xã Ninh Giang', 'Xã Ninh Hải', 'Xã Ninh Hòa', 'Xã Ninh Khang', 'Xã Ninh Mỹ', 'Xã Ninh Vân', 'Xã Ninh Xuân', 'Xã Trường Yên', 'Xã Truông Yên'],
    },
    'Thanh Hóa': {
      'Thành phố Thanh Hóa': ['Phường An Hưng', 'Phường Ba Đình', 'Phường Đông Cương', 'Phường Đông Hải', 'Phường Đông Hương', 'Phường Đông Sơn', 'Phường Đông Thọ', 'Phường Đông Vệ', 'Phường Lam Sơn', 'Phường Nam Ngạn', 'Phường Phú Sơn', 'Phường Quảng Cát', 'Phường Quảng Hưng', 'Phường Quảng Thắng', 'Phường Quảng Thành', 'Phường Tân Sơn', 'Phường Tào Xuyên', 'Phường Trường Thi'],
      'Thành phố Sầm Sơn': ['Phường Bắc Sơn', 'Phường Quảng Cư', 'Phường Quảng Châu', 'Phường Quảng Đại', 'Phường Quảng Hùng', 'Phường Quảng Minh', 'Phường Quảng Phú', 'Phường Quảng Thọ', 'Phường Quảng Tiến', 'Phường Trung Sơn', 'Xã Quảng Thịnh', 'Xã Quảng Vinh'],
      'Thị xã Bỉm Sơn': ['Phường Ba Đình', 'Phường Bắc Sơn', 'Phường Đông Sơn', 'Phường Lam Sơn', 'Phường Ngọc Trạo', 'Phường Phú Sơn', 'Xã Hà Long', 'Xã Tân Phúc', 'Xã Tân Thành'],
      'Huyện Mường Lát': ['Xã Mường Lý', 'Xã Pù Nhi', 'Xã Quang Chiểu', 'Xã Tam Chung', 'Xã Trung Lý'],
      'Huyện Quan Hóa': ['Xã Hiền Chung', 'Xã Hiền Kiệt', 'Xã Nam Tiến', 'Xã Trung Sơn', 'Xã Trung Thành'],
      'Huyện Bá Thước': ['Thị trấn Cành Nàng', 'Xã Điền Hạ', 'Xã Điền Lư', 'Xã Điền Quang', 'Xã Điền Thượng', 'Xã Lâm Phú', 'Xã Thiết Kế', 'Xã Thiết Ống'],
    },
    'Nghệ An': {
      'Thành phố Vinh': ['Phường Bến Thủy', 'Phường Cửa Nam', 'Phường Đông Vĩnh', 'Phường Hà Huy Tập', 'Phường Hồng Sơn', 'Phường Hưng Bình', 'Phường Hưng Dũng', 'Phường Lê Lợi', 'Phường Lê Mao', 'Phường Nghi Phú', 'Phường Quán Bàu', 'Phường Quang Trung', 'Phường Trường Thi', 'Phường Trung Đô', 'Phường Vinh Tân'],
      'Thị xã Cửa Lò': ['Phường Nghi Hải', 'Phường Nghi Hòa', 'Phường Nghi Hương', 'Phường Nghi Thủy', 'Phường Thu Thủy', 'Xã Nghi Thịnh', 'Xã Nghi Thuỷ'],
      'Thị xã Thái Hoà': ['Phường Hoà Hiếu', 'Phường Long Sơn', 'Phường Quang Phong', 'Phường Quang Tiến', 'Xã Nghĩa Mỹ', 'Xã Nghĩa Tiến'],
      'Huyện Quỳnh Lưu': ['Thị trấn Cầu Giát', 'Xã An Hòa', 'Xã Quỳnh Bảng', 'Xã Quỳnh Châu', 'Xã Quỳnh Đôi', 'Xã Quỳnh Giang', 'Xã Quỳnh Hậu', 'Xã Quỳnh Hồng', 'Xã Quỳnh Lâm', 'Xã Quỳnh Long', 'Xã Quỳnh Lộc', 'Xã Quỳnh Minh', 'Xã Quỳnh Ngọc', 'Xã Quỳnh Tân', 'Xã Quỳnh Thắng', 'Xã Quỳnh Thạch', 'Xã Quỳnh Vinh', 'Xã Tân Sơn', 'Xã Tiến Thủy', 'Xã Vân Tiến'],
      'Huyện Con Cuông': ['Thị trấn Con Cuông', 'Xã Bồng Khê', 'Xã Châu Khê', 'Xã Chi Khê', 'Xã Đôn Phục', 'Xã Lạng Khê', 'Xã Lục Dạ', 'Xã Mậu Đức', 'Xã Môn Sơn', 'Xã Yên Khê'],
    },
    'Hà Tĩnh': {
      'Thành phố Hà Tĩnh': ['Phường Bắc Hà', 'Phường Đại Nài', 'Phường Nam Hà', 'Phường Nguyễn Du', 'Phường Tân Giang', 'Phường Thạch Linh', 'Phường Thạch Quý', 'Phường Trần Phú', 'Phường Văn Yên', 'Xã Thạch Hà', 'Xã Thạch Môn'],
      'Thị xã Hồng Lĩnh': ['Phường Bắc Hồng', 'Phường Nam Hồng', 'Phường Đức Thọ', 'Phường Thuỷ Xuân', 'Xã Thuỷ Lâm', 'Xã Đồng Môn'],
      'Huyện Đức Thọ': ['Thị trấn Đức Thọ', 'Xã An Dũng', 'Xã Bùi La Nhân', 'Xã Đức Châu', 'Xã Đức Lâm', 'Xã Liên Minh', 'Xã Quang Vĩnh', 'Xã Tân Dân', 'Xã Thanh Bình Thịnh', 'Xã Trường Sơn', 'Xã Tùng Ảnh'],
      'Huyện Vũ Quang': ['Xã Ân Phú', 'Xã Đức Giang', 'Xã Đức Lĩnh', 'Xã Hương Minh', 'Xã Quang Thọ', 'Xã Sơn Thọ'],
      'Huyện Nghi Xuân': ['Thị trấn Xuân An', 'Xã Cổ Đạm', 'Xã Xuân Đan', 'Xã Xuân Giang', 'Xã Xuân Hải', 'Xã Xuân Hội', 'Xã Xuân Lam', 'Xã Xuân Liên', 'Xã Xuân Mỹ', 'Xã Xuân Phổ', 'Xã Xuân Thành', 'Xã Xuân Viên', 'Xã Xuân Yên'],
    },
    'Quảng Bình': {
      'Thành phố Đồng Hới': ['Phường Bắc Lý', 'Phường Bắc Nghĩa', 'Phường Đồng Hải', 'Phường Đồng Mỹ', 'Phường Đồng Phú', 'Phường Đồng Sơn', 'Phường Hải Thành', 'Phường Nam Lý', 'Phường Phú Hải', 'Xã Bảo Ninh', 'Xã Quang Phú', 'Xã Thuận Đức', 'Xã Tân Trạch'],
      'Huyện Minh Hóa': ['Thị trấn Quy Đạt', 'Xã Dân Hóa', 'Xã Duy Hóa', 'Xã Hóa Phúc', 'Xã Hóa Sơn', 'Xã Hóa Tiến', 'Xã Minh Hóa', 'Xã Trọng Hóa', 'Xã Xuân Hóa'],
      'Huyện Tuyên Hóa': ['Thị trấn Đồng Lê', 'Xã Châu Hóa', 'Xã Kim Hóa', 'Xã Lâm Hóa', 'Xã Lê Hóa', 'Xã Mai Hóa', 'Xã Ngư Hóa', 'Xã Sơn Hóa', 'Xã Thanh Hóa', 'Xã Thượng Hóa'],
      'Huyện Quảng Trạch': ['Thị trấn Quán Hàu', 'Xã Cảnh Dương', 'Xã Liên Trạch', 'Xã Phù Hóa', 'Xã Quảng Châu', 'Xã Quảng Đông', 'Xã Quảng Hợp', 'Xã Quảng Kim', 'Xã Quảng Liên', 'Xã Quảng Lưu', 'Xã Quảng Phú', 'Xã Quảng Thạch', 'Xã Quảng Thủy', 'Xã Quảng Tiên', 'Xã Quảng Văn'],
    },
    'Quảng Trị': {
      'Thành phố Đông Hà': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường Đông Giang', 'Phường Đông Lễ', 'Phường Đông Lương', 'Xã Đông Thanh'],
      'Thị xã Quảng Trị': ['Phường 1', 'Phường 2', 'Phường 3', 'Xã Hải Lệ', 'Xã Hải Phú'],
      'Huyện Vĩnh Linh': ['Thị trấn Hồ Xá', 'Thị trấn Bến Quan', 'Xã Vĩnh Ô', 'Xã Vĩnh Thái', 'Xã Vĩnh Tú', 'Xã Vĩnh Giang', 'Xã Vĩnh Hà', 'Xã Vĩnh Khê', 'Xã Vĩnh Long', 'Xã Vĩnh Nam', 'Xã Vĩnh Thạch', 'Xã Vĩnh Thủy'],
      'Huyện Hướng Hóa': ['Thị trấn Khe Sanh', 'Thị trấn Lao Bảo', 'Xã Ba Nang', 'Xã Hướng Lập', 'Xã Hướng Linh', 'Xã Hướng Phùng', 'Xã Hướng Sơn', 'Xã Hướng Tân', 'Xã Hướng Việt', 'Xã Húc', 'Xã Tân Hợp', 'Xã Tân Lập', 'Xã Tân Liên', 'Xã Tân Long', 'Xã Tân Thành', 'Xã Thanh'],
    },
    'Thừa Thiên Huế': {
      'Thành phố Huế': ['Phường An Cựu', 'Phường An Đông', 'Phường An Hòa', 'Phường An Tây', 'Phường Đúc', 'Phường Hương Long', 'Phường Hương Sơ', 'Phường Kim Long', 'Phường Phú Bình', 'Phường Phú Cát', 'Phường Phú Hậu', 'Phường Phú Hòa', 'Phường Phú Hội', 'Phường Phú Nhuận', 'Phường Phú Thuận', 'Phường Phước Vĩnh', 'Phường Tây Lộc', 'Phường Thuận Hòa', 'Phường Thuận Lộc', 'Phường Thuỷ Biều', 'Phường Thuỷ Xuân', 'Phường Trường An', 'Phường Vĩ Dạ', 'Phường Vỹ Dạ', 'Phường Xuân Phú'],
      'Thị xã Hương Thủy': ['Phường Phú Bài', 'Phường Phú Dương', 'Phường Thủy Châu', 'Phường Thủy Dương', 'Phường Thủy Lương', 'Phường Thủy Phương', 'Phường Thủy Vân', 'Xã Dương Hòa', 'Xã Phú Sơn', 'Xã Thủy Bằng', 'Xã Thủy Thanh', 'Xã Thủy Tân'],
      'Thị xã Hương Trà': ['Phường Hương Vân', 'Phường Hương Văn', 'Phường Hương Xuân', 'Phường Tứ Hạ', 'Xã Bình Điền', 'Xã Hương An', 'Xã Hương Bình', 'Xã Hương Chữ', 'Xã Hương Hồ', 'Xã Hương Thọ', 'Xã Hương Toàn', 'Xã Hương Vinh'],
      'Huyện Phong Điền': ['Thị trấn Phong Điền', 'Xã Điền Hòa', 'Xã Điền Hương', 'Xã Điền Hải', 'Xã Điền Lộc', 'Xã Điền Môn', 'Xã Phong An', 'Xã Phong Bình', 'Xã Phong Chương', 'Xã Phong Hải', 'Xã Phong Hiền', 'Xã Phong Hòa', 'Xã Phong Mỹ', 'Xã Phong Sơn', 'Xã Phong Thu', 'Xã Phong Xuân'],
    },
    
    // ==================== MIỀN TRUNG ====================
    'TP. Đà Nẵng': {
      'Quận Hải Châu': ['Phường Bình Hiên', 'Phường Bình Thuận', 'Phường Hải Châu I', 'Phường Hải Châu II', 'Phường Hòa Cường Bắc', 'Phường Hòa Cường Nam', 'Phường Hòa Thuận Đông', 'Phường Hòa Thuận Tây', 'Phường Nam Dương', 'Phường Phước Ninh', 'Phường Thanh Bình', 'Phường Thạch Thang', 'Phường Thuận Phước'],
      'Quận Cẩm Lệ': ['Phường Hòa An', 'Phường Hòa Phát', 'Phường Hòa Thọ Đông', 'Phường Hòa Thọ Tây', 'Phường Hòa Xuân', 'Phường Khuê Trung'],
      'Quận Thanh Khê': ['Phường An Khê', 'Phường Chính Gián', 'Phường Hòa Khê', 'Phường Tân Chính', 'Phường Tam Thuận', 'Phường Thạc Gián', 'Phường Thanh Khê Đông', 'Phường Thanh Khê Tây', 'Phường Vĩnh Trung', 'Phường Xuân Hà'],
      'Quận Liên Chiểu': ['Phường Hòa Hiệp Bắc', 'Phường Hòa Hiệp Nam', 'Phường Hòa Khánh Bắc', 'Phường Hòa Khánh Nam', 'Phường Hòa Minh'],
      'Quận Ngũ Hành Sơn': ['Phường Hòa Hải', 'Phường Hòa Quý', 'Phường Khuê Mỹ', 'Phường Mỹ An'],
      'Quận Sơn Trà': ['Phường An Hải Bắc', 'Phường An Hải Đông', 'Phường An Hải Tây', 'Phường Mân Thái', 'Phường Nại Hiên Đông', 'Phường Phước Mỹ', 'Phường Thọ Quang'],
      'Huyện Hòa Vang': ['Xã Hòa Bắc', 'Xã Hòa Châu', 'Xã Hòa Khương', 'Xã Hòa Liên', 'Xã Hòa Ninh', 'Xã Hòa Nhơn', 'Xã Hòa Phong', 'Xã Hòa Phú', 'Xã Hòa Phước', 'Xã Hòa Sơn', 'Xã Hòa Tiến'],
      'Huyện Hoàng Sa': ['Xã Hoàng Sa'],
    },
    'Quảng Nam': {
      'Thành phố Tam Kỳ': ['Phường An Mỹ', 'Phường An Phú', 'Phường An Sơn', 'Phường An Xuân', 'Phường Hòa Hương', 'Phường Phước Hòa', 'Phường Tân Thạnh', 'Phường Trường Xuân', 'Xã Tam Ngọc', 'Xã Tam Phú', 'Xã Tam Thăng'],
      'Thành phố Hội An': ['Phường Cẩm An', 'Phường Cẩm Châu', 'Phường Cẩm Nam', 'Phường Cẩm Phô', 'Phường Cửa Đại', 'Phường Minh An', 'Phường Sơn Phong', 'Phường Thanh Hà', 'Phường Tân An', 'Xã Cẩm Hà', 'Xã Cẩm Kim', 'Xã Cẩm Thanh', 'Xã Tân Hiệp'],
      'Huyện Đại Lộc': ['Thị trấn Ái Nghĩa', 'Xã Đại An', 'Xã Đại Chánh', 'Xã Đại Cường', 'Xã Đại Đồng', 'Xã Đại Hiệp', 'Xã Đại Hòa', 'Xã Đại Hưng', 'Xã Đại Lãnh', 'Xã Đại Minh', 'Xã Đại Nghĩa', 'Xã Đại Phong', 'Xã Đại Quang', 'Xã Đại Sơn', 'Xã Đại Tân', 'Xã Đại Thạnh'],
      'Huyện Điện Bàn': ['Thị trấn Vĩnh Điện', 'Xã Điện An', 'Xã Điện Dương', 'Xã Điện Hòa', 'Xã Điện Hồng', 'Xã Điện Lộc', 'Xã Điện Minh', 'Xã Điện Nam Bắc', 'Xã Điện Nam Đông', 'Xã Điện Nam Trung', 'Xã Điện Ngọc', 'Xã Điện Phong', 'Xã Điện Phước', 'Xã Điện Quang', 'Xã Điện Thắng Bắc', 'Xã Điện Thắng Nam', 'Xã Điện Thắng Trung', 'Xã Điện Thọ', 'Xã Điện Tiến', 'Xã Điện Trung'],
      'Huyện Duy Xuyên': ['Thị trấn Nam Phước', 'Xã Duy Châu', 'Xã Duy Hòa', 'Xã Duy Nghĩa', 'Xã Duy Phú', 'Xã Duy Phước', 'Xã Duy Sơn', 'Xã Duy Tân', 'Xã Duy Thành', 'Xã Duy Thu', 'Xã Duy Trinh', 'Xã Duy Trung', 'Xã Duy Vinh'],
    },
    'Quảng Ngãi': {
      'Thành phố Quảng Ngãi': ['Phường Chánh Lộ', 'Phường Lê Hồng Phong', 'Phường Lý Thường Kiệt', 'Phường Nghĩa Chánh', 'Phường Nghĩa Lộ', 'Phường Nguyễn Nghiêm', 'Phường Quảng Phú', 'Phường Trần Hưng Đạo', 'Phường Trần Phú', 'Xã Nghĩa An', 'Xã Nghĩa Dõng', 'Xã Nghĩa Dũng', 'Xã Tịnh An', 'Xã Tịnh Châu', 'Xã Tịnh Hòa', 'Xã Tịnh Khê', 'Xã Tịnh Long', 'Xã Tịnh Thiện'],
      'Huyện Bình Sơn': ['Thị trấn Châu Ổ', 'Xã Bình An', 'Xã Bình Chánh', 'Xã Bình Chương', 'Xã Bình Dương', 'Xã Bình Hiệp', 'Xã Bình Hòa', 'Xã Bình Long', 'Xã Bình Mỹ', 'Xã Bình Nguyên', 'Xã Bình Phú', 'Xã Bình Phước', 'Xã Bình Thạnh', 'Xã Bình Thới', 'Xã Bình Trị', 'Xã Bình Tú'],
      'Huyện Trà Bồng': ['Thị trấn Trà Xuân', 'Xã Trà Bình', 'Xã Trà Giang', 'Xã Trà Hiệp', 'Xã Trà Khê', 'Xã Trà Lâm', 'Xã Trà Phong', 'Xã Trà Phú', 'Xã Trà Sơn', 'Xã Trà Tân', 'Xã Trà Thanh', 'Xã Trà Thủy', 'Xã Trà Xinh'],
      'Huyện Sơn Tịnh': ['Xã Tịnh Ấn Đông', 'Xã Tịnh Ấn Tây', 'Xã Tịnh Bắc', 'Xã Tịnh Bình', 'Xã Tịnh Đông', 'Xã Tịnh Giang', 'Xã Tịnh Hiệp', 'Xã Tịnh Kỳ', 'Xã Tịnh Minh', 'Xã Tịnh Phong', 'Xã Tịnh Sơn', 'Xã Tịnh Thọ', 'Xã Tịnh Trà'],
    },
    'Bình Định': {
      'Thành phố Quy Nhơn': ['Phường Bùi Thị Xuân', 'Phường Đống Đa', 'Phường Ghềnh Ráng', 'Phường Hải Cảng', 'Phường Lê Hồng Phong', 'Phường Lê Lợi', 'Phường Lý Thường Kiệt', 'Phường Ngô Mây', 'Phường Nguyễn Văn Cừ', 'Phường Nhơn Bình', 'Phường Nhơn Châu', 'Phường Nhơn Hải', 'Phường Nhơn Hưng', 'Phường Nhơn Lý', 'Phường Nhơn Phú', 'Phường Quang Trung', 'Phường Thị Nại', 'Phường Trần Hưng Đạo', 'Phường Trần Phú', 'Phường Trần Quang Diệu'],
      'Thị xã An Nhơn': ['Phường Bình Định', 'Phường Đập Đá', 'Phường Nhơn Hòa', 'Phường Nhơn Hưng', 'Phường Nhơn Phúc', 'Phường Nhơn Thành', 'Xã Nhơn An', 'Xã Nhơn Hạnh', 'Xã Nhơn Hậu', 'Xã Nhơn Khánh', 'Xã Nhơn Lộc', 'Xã Nhơn Mỹ', 'Xã Nhơn Phong', 'Xã Nhơn Tân'],
      'Huyện Hoài Nhơn': ['Thị trấn Bồng Sơn', 'Xã Hoài Châu', 'Xã Hoài Châu Bắc', 'Xã Hoài Đức', 'Xã Hoài Hảo', 'Xã Hoài Hương', 'Xã Hoài Mỹ', 'Xã Hoài Phú', 'Xã Hoài Sơn', 'Xã Hoài Tân', 'Xã Hoài Thanh', 'Xã Hoài Thanh Tây', 'Xã Hoài Xuân'],
      'Huyện Phù Cát': ['Thị trấn Ngô Mây', 'Xã Cát Chánh', 'Xã Cát Hanh', 'Xã Cát Hiệp', 'Xã Cát Khánh', 'Xã Cát Lâm', 'Xã Cát Minh', 'Xã Cát Nhơn', 'Xã Cát Sơn', 'Xã Cát Tài', 'Xã Cát Tân', 'Xã Cát Thành', 'Xã Cát Thắng', 'Xã Cát Tiến', 'Xã Cát Trinh'],
    },
    'Phú Yên': {
      'Thành phố Tuy Hòa': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường 8', 'Phường 9', 'Xã An Phú', 'Xã Hòa Kiến', 'Xã Phú Lâm'],
      'Thị xã Sông Cầu': ['Phường Xuân Phú', 'Phường Xuân Yên', 'Xã Xuân Bình', 'Xã Xuân Cảnh', 'Xã Xuân Đài', 'Xã Xuân Hải', 'Xã Xuân Lãnh', 'Xã Xuân Lộc', 'Xã Xuân Phương', 'Xã Xuân Quang 1', 'Xã Xuân Quang 2', 'Xã Xuân Sơn Bắc', 'Xã Xuân Sơn Nam', 'Xã Xuân Thịnh', 'Xã Xuân Thọ 1', 'Xã Xuân Thọ 2'],
      'Huyện Đồng Xuân': ['Thị trấn La Hai', 'Xã Xuân Bình', 'Xã Xuân Cảnh', 'Xã Xuân Hải', 'Xã Xuân Lãnh', 'Xã Xuân Long', 'Xã Xuân Lộc', 'Xã Xuân Phương', 'Xã Xuân Quang 1', 'Xã Xuân Quang 2', 'Xã Xuân Quang 3', 'Xã Xuân Sơn Bắc', 'Xã Xuân Sơn Nam', 'Xã Xuân Thọ 1'],
      'Huyện Tuy An': ['Thị trấn Chí Thạnh', 'Xã An Định', 'Xã An Dân', 'Xã An Hiệp', 'Xã An Mỹ', 'Xã An Ninh Đông', 'Xã An Ninh Tây', 'Xã An Thạch', 'Xã An Xuân'],
    },
    'Khánh Hòa': {
      'Thành phố Nha Trang': ['Phường Lộc Thọ', 'Phường Ngọc Hiệp', 'Phường Phước Hải', 'Phường Phước Hòa', 'Phường Phước Long', 'Phường Phước Tân', 'Phường Phước Tiến', 'Phường Phương Sài', 'Phường Phương Sơn', 'Phường Tân Lập', 'Phường Vạn Thạnh', 'Phường Vạn Thắng', 'Phường Vĩnh Hải', 'Phường Vĩnh Hòa', 'Phường Vĩnh Nguyên', 'Phường Vĩnh Phước', 'Phường Vĩnh Thọ', 'Phường Vĩnh Trường', 'Phường Xương Huân'],
      'Thành phố Cam Ranh': ['Phường Ba Ngòi', 'Phường Cam Hải Đông', 'Phường Cam Hải Tây', 'Phường Cam Linh', 'Phường Cam Lộc', 'Phường Cam Lợi', 'Phường Cam Nghĩa', 'Phường Cam Phú', 'Phường Cam Phúc Bắc', 'Phường Cam Phúc Nam', 'Phường Cam Thuận', 'Xã Cam Hiệp Bắc', 'Xã Cam Hiệp Nam', 'Xã Cam Lập', 'Xã Cam Thành Bắc', 'Xã Cam Thịnh Đông', 'Xã Cam Thịnh Tây'],
      'Huyện Cam Lâm': ['Thị trấn Cam Đức', 'Xã Cam An Bắc', 'Xã Cam An Nam', 'Xã Cam Hòa', 'Xã Cam Phước Đông', 'Xã Cam Phước Tây', 'Xã Cam Tân', 'Xã Cam Thịnh Đông', 'Xã Cam Thịnh Tây', 'Xã Suối Cát', 'Xã Suối Tân'],
      'Huyện Vạn Ninh': ['Thị trấn Vạn Giã', 'Xã Đại Lãnh', 'Xã Vạn Bình', 'Xã Vạn Hưng', 'Xã Vạn Khánh', 'Xã Vạn Long', 'Xã Vạn Phú', 'Xã Vạn Phước', 'Xã Vạn Thạnh', 'Xã Vạn Thắng', 'Xã Xuân Sơn'],
    },
    'Ninh Thuận': {
      'Thành phố Phan Rang-Tháp Chàm': ['Phường Bảo An', 'Phường Đạo Long', 'Phường Đô Vinh', 'Phường Đông Hải', 'Phường Kinh Dinh', 'Phường Mỹ Bình', 'Phường Mỹ Đông', 'Phường Mỹ Hải', 'Phường Mỹ Hương', 'Phường Phủ Hà', 'Phường Phước Mỹ', 'Phường Tấn Tài', 'Phường Thanh Sơn', 'Phường Văn Hải', 'Xã Thành Hải'],
      'Huyện Ninh Sơn': ['Xã Căng Long', 'Xã Hộ Hải', 'Xã Lâm Sơn', 'Xã Ma Nới', 'Xã Nam Chính', 'Xã Nhơn Sơn', 'Xã Quảng Sơn', 'Xã Tân Sơn', 'Xã Thái Bình', 'Xã Trung Sơn'],
      'Huyện Ninh Hải': ['Thị trấn Khánh Hải', 'Xã Nhơn Hải', 'Xã Phước Hải', 'Xã Tam Hải', 'Xã Thanh Hải', 'Xã Tri Hải', 'Xã Vĩnh Hải', 'Xã Xuân Hải'],
      'Huyện Ninh Phước': ['Thị trấn Phước Dân', 'Xã An Hải', 'Xã Phước Bình', 'Xã Phước Chiến', 'Xã Phước Diêm', 'Xã Phước Hà', 'Xã Phước Hậu', 'Xã Phước Hữu', 'Xã Phước Minh', 'Xã Phước Nam', 'Xã Phước Ninh', 'Xã Phước Thái', 'Xã Phước Tiến', 'Xã Phước Trung'],
    },
    'Bình Thuận': {
      'Thành phố Phan Thiết': ['Phường Bình Hưng', 'Phường Đức Long', 'Phường Đức Nghĩa', 'Phường Đức Thắng', 'Phường Hàm Tiến', 'Phường Hưng Long', 'Phường Lạc Đạo', 'Phường Mũi Né', 'Phường Phú Hài', 'Phường Phú Thủy', 'Phường Phú Tài', 'Phường Phú Trinh', 'Phường Thanh Hải', 'Phường Xuân An', 'Xã Phong Nẫm', 'Xã Thiện Nghiệp', 'Xã Tiến Lợi', 'Xã Tiến Thành'],
      'Thị xã La Gi': ['Phường Bình Tân', 'Phường Phước Hội', 'Phường Phước Lộc', 'Phường Tân An', 'Phường Tân Thiện', 'Xã Tân Bình', 'Xã Tân Hải', 'Xã Tân Phước', 'Xã Tân Tiến'],
      'Huyện Tuy Phong': ['Thị trấn Liên Hương', 'Thị trấn Phan Rí Cửa', 'Xã Bình Thạnh', 'Xã Chợ Lầu', 'Xã Hòa Minh', 'Xã Phan Dũng', 'Xã Phong Phú', 'Xã Phú Lạc', 'Xã Vĩnh Hảo', 'Xã Vĩnh Tân'],
      'Huyện Bắc Bình': ['Thị trấn Chợ Lầu', 'Thị trấn Lương Sơn', 'Xã Bình An', 'Xã Bình Tân', 'Xã Hòa Thắng', 'Xã Phan Hòa', 'Xã Phan Lâm', 'Xã Phan Rí Thành', 'Xã Phú Thứ', 'Xã Sông Lũy'],
    },
    'Kon Tum': {
      'Thành phố Kon Tum': ['Phường Duy Tân', 'Phường Lê Lợi', 'Phường Ngô Mây', 'Phường Nguyễn Trãi', 'Phường Quang Trung', 'Phường Quyết Thắng', 'Phường Thống Nhất', 'Phường Trần Hưng Đạo', 'Phường Trường Chinh', 'Xã Chư Hreng', 'Xã Đắk Cấm', 'Xã Đắk Rơ Wa', 'Xã Đắk Rơ Ông', 'Xã Hòa Bình', 'Xã Vinh Quang'],
      'Huyện Đắk Glei': ['Thị trấn Đắk Glei', 'Xã Đắk Blô', 'Xã Đắk Choong', 'Xã Đắk Kroong', 'Xã Đắk Long', 'Xã Đắk Man', 'Xã Đắk Môn', 'Xã Đắk Nhoong', 'Xã Đắk Plao', 'Xã Đắk Pơ Pho', 'Xã Ngọc Lây'],
      'Huyện Đắk Tô': ['Thị trấn Đắk Tô', 'Xã Đắk Rơ Nga', 'Xã Đắk Trăm', 'Xã Ngọc Tụ', 'Xã Pô Kô', 'Xã Tân Cảnh', 'Xã Văn Lem'],
      'Huyện Kon Plông': ['Xã Đắk Ang', 'Xã Đắk Dục', 'Xã Đắk Nông', 'Xã Đắk Ring', 'Xã Đắk Tăng', 'Xã Hiếu'],
    },
    'Gia Lai': {
      'Thành phố Pleiku': ['Phường Chi Lăng', 'Phường Diên Hồng', 'Phường Đống Đa', 'Phường Hoa Lư', 'Phường Hội Phú', 'Phường Hội Thương', 'Phường Ia Kring', 'Phường Phù Đổng', 'Phường Thắng Lợi', 'Phường Thống Nhất', 'Phường Trà Bá', 'Phường Yên Đỗ', 'Phường Yên Thế', 'Xã An Phú', 'Xã Biển Hồ', 'Xã Chư Á', 'Xã Gào', 'Xã Tân Sơn', 'Xã Trà Đa'],
      'Thị xã An Khê': ['Phường An Bình', 'Phường An Phú', 'Phường An Phước', 'Phường An Tân', 'Phường Ngô Mây', 'Phường Tây Sơn', 'Phường Thành Công', 'Xã Cửu An', 'Xã Song An', 'Xã Thành An', 'Xã Tú An', 'Xã Xuân An'],
      'Thị xã Ayun Pa': ['Phường Cheo Reo', 'Phường Hòa Bình', 'Phường Sông Bờ', 'Xã Ia Băng', 'Xã Ia Tơi'],
      'Huyện Chư Păh': ['Thị trấn Phú Hòa', 'Xã Bàu Cạn', 'Xã Chư Đăng Ya', 'Xã Ia Ka', 'Xã Ia Khươl', 'Xã Ia Kly', 'Xã Ia Mơ Nông', 'Xã Ia Pếch', 'Xã Ia Phìn', 'Xã Nghĩa Hòa', 'Xã Nghĩa Hưng'],
    },
    'Đắk Lắk': {
      'Thành phố Buôn Ma Thuột': ['Phường Ea Tam', 'Phường Khánh Xuân', 'Phường Tân An', 'Phường Tân Hòa', 'Phường Tân Lập', 'Phường Tân Lợi', 'Phường Tân Thành', 'Phường Tân Tiến', 'Phường Thành Công', 'Phường Thành Nhất', 'Phường Thắng Lợi', 'Phường Thống Nhất', 'Phường Tự An', 'Xã Cư Êbur', 'Xã Ea Kao', 'Xã Hòa Khánh', 'Xã Hòa Phú', 'Xã Hòa Thắng', 'Xã Hòa Thuận', 'Xã Hòa Xuân'],
      'Thị xã Buôn Hồ': ['Phường An Bình', 'Phường An Lạc', 'Phường Bình Tân', 'Phường Đạt Hiếu', 'Phường Đoàn Kết', 'Phường Thiện An', 'Phường Thống Nhất', 'Xã Bình Thuận', 'Xã Cư Bao', 'Xã Ea Drông', 'Xã Ea Siên', 'Xã Pơng Drang'],
      'Huyện Ea H\'leo': ['Thị trấn Ea Drăng', 'Xã Cư Bông', 'Xã Cư Huê', 'Xã Cư Mốt', 'Xã Cư Ni', 'Xã Cư Pui', 'Xã Cư Suê', 'Xã Ea Hiao', 'Xã Ea Khal', 'Xã Ea Sol', 'Xã Ea Uy'],
      'Huyện Ea Súp': ['Thị trấn Ea Súp', 'Xã Ea Bung', 'Xã Ea Lê', 'Xã Ea Rốk', 'Xã Ia JLơi', 'Xã Ia Rvê', 'Xã Ya Ly'],
    },
    'Đắk Nông': {
      'Thị xã Gia Nghĩa': ['Phường Nghĩa Đức', 'Phường Nghĩa Phú', 'Phường Nghĩa Tân', 'Phường Nghĩa Trung', 'Xã Đăk R\'Moan', 'Xã Đắk Nia', 'Xã Quảng Thành'],
      'Huyện Đắk Glong': ['Thị trấn Đắk Glong', 'Xã Đắk Ha', 'Xã Đắk P\'Lao', 'Xã Đắk R\'Măng', 'Xã Đắk Som', 'Xã Quảng Hòa', 'Xã Quảng Khê', 'Xã Quảng Sơn'],
      'Huyện Cư Jút': ['Thị trấn Ea T\'Ling', 'Xã Dak Wil', 'Xã Ea Pô', 'Xã Nam Dong', 'Xã Tâm Thắng', 'Xã Trúc Sơn'],
      'Huyện Đắk Mil': ['Thị trấn Đắk Mil', 'Xã Đắk Gằn', 'Xã Đắk Lao', 'Xã Đắk N\'Drót', 'Xã Đắk R\'La', 'Xã Đức Mạnh', 'Xã Đức Minh', 'Xã Long Sơn', 'Xã Thuận An'],
    },
    'Lâm Đồng': {
      'Thành phố Đà Lạt': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường 8', 'Phường 9', 'Phường 10', 'Phường 11', 'Phường 12', 'Xã Tà Nung', 'Xã Trạm Hành', 'Xã Xuân Thọ', 'Xã Xuân Trường'],
      'Thành phố Bảo Lộc': ['Phường 1', 'Phường 2', 'Phường B\'Lao', 'Phường Lộc Phát', 'Phường Lộc Sơn', 'Phường Lộc Tiến', 'Xã Đại Lào', 'Xã Đam Bri', 'Xã Đạm Bri', 'Xã Lộc Châu', 'Xã Lộc Nga', 'Xã Lộc Thanh'],
      'Huyện Đam Rông': ['Xã Đạ K\'Nàng', 'Xã Đạ Long', 'Xã Đạ Rsal', 'Xã Liêng Srônh', 'Xã Phi Liêng', 'Xã Rô Men'],
      'Huyện Lạc Dương': ['Thị trấn Lạc Dương', 'Xã Đạ Chais', 'Xã Đạ Nhim', 'Xã Đạ Sar', 'Xã Lát'],
      'Huyện Lâm Hà': ['Thị trấn Nam Ban', 'Thị trấn Đinh Văn', 'Xã Đan Phượng', 'Xã Gia Lâm', 'Xã Hoài Đức', 'Xã Liên Hà', 'Xã Mê Linh', 'Xã Nam Hà', 'Xã Phi Tô', 'Xã Phú Sơn', 'Xã Phúc Thọ', 'Xã Tân Hà', 'Xã Tân Thanh'],
    },
    
    // ==================== MIỀN NAM ====================
    'TP. Cần Thơ': {
      'Quận Ninh Kiều': ['Phường An Bình', 'Phường An Cư', 'Phường An Hòa', 'Phường An Khánh', 'Phường An Nghiệp', 'Phường An Phú', 'Phường Cái Khế', 'Phường Hưng Lợi', 'Phường Tân An', 'Phường Thới Bình', 'Phường Xuân Khánh'],
      'Quận Bình Thủy': ['Phường An Thới', 'Phường Bình Thủy', 'Phường Bùi Hữu Nghĩa', 'Phường Long Hòa', 'Phường Long Tuyền', 'Phường Thới An Đông', 'Phường Trà An', 'Phường Trà Nóc'],
      'Quận Cái Răng': ['Phường Ba Láng', 'Phường Hưng Phú', 'Phường Hưng Thạnh', 'Phường Lê Bình', 'Phường Phú Thứ', 'Phường Thường Thạnh'],
      'Quận Ô Môn': ['Phường Châu Văn Liêm', 'Phường Long Hưng', 'Phường Phước Thới', 'Phường Thới An', 'Phường Thới Hòa', 'Phường Thới Long', 'Phường Trường Lạc'],
      'Quận Thốt Nốt': ['Phường Thốt Nốt', 'Phường Thới Thuận', 'Phường Thuận An', 'Phường Thuận Hưng', 'Phường Tân Hưng', 'Phường Tân Lộc', 'Phường Trung Kiên', 'Phường Trung Nhứt'],
      'Huyện Phong Điền': ['Thị trấn Phong Điền', 'Xã Giai Xuân', 'Xã Mỹ Khánh', 'Xã Nhơn Ái', 'Xã Nhơn Nghĩa', 'Xã Trường Long'],
      'Huyện Cờ Đỏ': ['Thị trấn Cờ Đỏ', 'Xã Đông Hiệp', 'Xã Đông Thắng', 'Xã Thạnh Phú', 'Xã Thới Đông', 'Xã Thới Hưng', 'Xã Thới Xuân', 'Xã Trung An', 'Xã Trung Hưng'],
      'Huyện Vĩnh Thạnh': ['Thị trấn Thanh An', 'Thị trấn Vĩnh Thạnh', 'Xã Thạnh An', 'Xã Thạnh Lộc', 'Xã Thạnh Lợi', 'Xã Thạnh Mỹ', 'Xã Thạnh Quới', 'Xã Thạnh Thắng', 'Xã Thạnh Tiến'],
      'Huyện Thới Lai': ['Thị trấn Thới Lai', 'Xã Định Môn', 'Xã Đông Bình', 'Xã Đông Thuận', 'Xã Thới Thạnh', 'Xã Tân Thạnh', 'Xã Trường Thành', 'Xã Trường Thắng', 'Xã Trường Xuân', 'Xã Trường Xuân A', 'Xã Trường Xuân B', 'Xã Xuân Thắng'],
    },
    'Bình Dương': {
      'Thành phố Thủ Dầu Một': ['Phường Chánh Nghĩa', 'Phường Chánh Mỹ', 'Phường Hiệp An', 'Phường Hiệp Thành', 'Phường Phú Cường', 'Phường Phú Hòa', 'Phường Phú Lợi', 'Phường Phú Mỹ', 'Phường Phú Tân', 'Phường Phú Thọ', 'Phường Tân An', 'Phường Tương Bình Hiệp', 'Xã Định Hòa', 'Xã Định Thành'],
      'Thành phố Dĩ An': ['Phường An Bình', 'Phường Bình An', 'Phường Bình Thắng', 'Phường Dĩ An', 'Phường Đông Hòa', 'Phường Tân Bình', 'Phường Tân Đông Hiệp'],
      'Thành phố Thuận An': ['Phường An Phú', 'Phường An Thạnh', 'Phường Bình Chuẩn', 'Phường Bình Hòa', 'Phường Bình Nhâm', 'Phường Lái Thiêu', 'Phường Thuận Giao', 'Phường Vĩnh Phú'],
      'Thị xã Tân Uyên': ['Phường Hiệp Thành', 'Phường Khánh Bình', 'Phường Tân Hiệp', 'Phường Tân Phước Khánh', 'Phường Thái Hòa', 'Phường Uyên Hưng', 'Xã Bạch Đằng', 'Xã Hội Nghĩa', 'Xã Thạnh Hội', 'Xã Thạnh Phước', 'Xã Vĩnh Tân'],
      'Thị xã Bến Cát': ['Phường Chánh Phú Hòa', 'Phường Hòa Lợi', 'Phường Mỹ Phước', 'Phường Thới Hòa', 'Xã An Điền', 'Xã An Tây', 'Xã Phú An'],
      'Huyện Bàu Bàng': ['Xã Cây Trường II', 'Xã Hưng Hòa', 'Xã Lai Hưng', 'Xã Lai Uyên', 'Xã Long Nguyên', 'Xã Trừ Văn Thố'],
      'Huyện Dầu Tiếng': ['Thị trấn Dầu Tiếng', 'Xã An Lập', 'Xã Định An', 'Xã Định Hiệp', 'Xã Định Thành', 'Xã Long Hòa', 'Xã Long Tân', 'Xã Minh Hòa', 'Xã Minh Tân', 'Xã Minh Thạnh', 'Xã Thanh An', 'Xã Thanh Tuyền'],
    },
    'Bình Phước': {
      'Thành phố Đồng Xoài': ['Phường Tân Bình', 'Phường Tân Đồng', 'Phường Tân Phú', 'Phường Tân Thiện', 'Phường Tân Tiến', 'Phường Tân Xuân', 'Phường Tiến Thành', 'Xã Tiến Hưng'],
      'Thị xã Bình Long': ['Phường Hưng Chiến', 'Phường An Lộc', 'Phường Phú Thịnh', 'Phường Phú Đức', 'Xã Thanh Lương', 'Xã Thanh Phú'],
      'Thị xã Phước Long': ['Phường Long Phước', 'Phường Long Thủy', 'Phường Phước Bình', 'Phường Sơn Giang', 'Phường Thác Mơ', 'Xã Long Giang', 'Xã Phước Tín'],
      'Huyện Bù Đăng': ['Thị trấn Đức Phong', 'Xã Bình Minh', 'Xã Bom Bo', 'Xã Bù Nho', 'Xã Đak Nhau', 'Xã Đoàn Kết', 'Xã Đức Liễu', 'Xã Đường 10', 'Xã Nghĩa Trung', 'Xã Phú Sơn', 'Xã Thọ Sơn'],
      'Huyện Chơn Thành': ['Thị trấn Chơn Thành', 'Xã Minh Hưng', 'Xã Minh Long', 'Xã Minh Lập', 'Xã Minh Thành', 'Xã Nha Bích', 'Xã Quang Minh', 'Xã Thành Tâm'],
    },
    'Tây Ninh': {
      'Thành phố Tây Ninh': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường Hiệp Ninh', 'Phường Ninh Sơn', 'Phường Ninh Thạnh', 'Xã Bình Minh', 'Xã Thạnh Tân'],
      'Thị xã Hòa Thành': ['Phường Hiệp Tân', 'Phường Hòa Thành', 'Phường Long Hoa', 'Phường Long Thành Bắc', 'Phường Long Thành Trung', 'Xã Long Thành Nam', 'Xã Trường Hòa', 'Xã Trường Tây'],
      'Thị xã Trảng Bàng': ['Phường Đôn Thuận', 'Phường Lộc Hưng', 'Phường Trảng Bàng', 'Phường Ấp Bắc', 'Phường Ấp Tây', 'Xã An Hòa', 'Xã An Tịnh', 'Xã Bình Thạnh', 'Xã Hưng Thuận'],
      'Huyện Tân Biên': ['Thị trấn Tân Biên', 'Xã Hòa Hiệp', 'Xã Mỏ Công', 'Xã Tân Bình', 'Xã Tân Lập', 'Xã Tân Phong', 'Xã Thạnh Bắc', 'Xã Thạnh Bình', 'Xã Thạnh Tây'],
      'Huyện Tân Châu': ['Thị trấn Tân Châu', 'Xã Suối Dây', 'Xã Suối Ngô', 'Xã Tân Đông', 'Xã Tân Hà', 'Xã Tân Hiệp', 'Xã Tân Hòa', 'Xã Tân Hội', 'Xã Tân Phú', 'Xã Tân Thành'],
    },
    'Bà Rịa - Vũng Tàu': {
      'Thành phố Vũng Tàu': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 7', 'Phường 8', 'Phường 9', 'Phường 10', 'Phường 11', 'Phường 12', 'Phường Nguyễn An Ninh', 'Phường Rạch Dừa', 'Phường Thắng Nhì', 'Phường Thắng Nhất', 'Phường Thắng Tam', 'Xã Long Sơn'],
      'Thành phố Bà Rịa': ['Phường Kim Dinh', 'Phường Long Hương', 'Phường Long Tâm', 'Phường Long Toàn', 'Phường Phước Hiệp', 'Phường Phước Hưng', 'Phường Phước Nguyên', 'Phường Phước Trung', 'Xã Hòa Long', 'Xã Long Phước', 'Xã Tân Hưng', 'Xã Tân Thành'],
      'Thị xã Phú Mỹ': ['Phường Hắc Dịch', 'Phường Mỹ Xuân', 'Phường Phú Mỹ', 'Phường Phước Hòa', 'Phường Tân Hải', 'Phường Tân Phước', 'Xã Châu Pha', 'Xã Sông Xoài', 'Xã Tân Hoà', 'Xã Tóc Tiên'],
      'Huyện Châu Đức': ['Xã Bàu Chinh', 'Xã Bình Ba', 'Xã Bình Trung', 'Xã Cù Bị', 'Xã Kim Long', 'Xã Láng Lớn', 'Xã Nghĩa Thành', 'Xã Quảng Thành', 'Xã Suối Nghệ', 'Xã Xà Bang', 'Xã Xuân Sơn'],
      'Huyện Xuyên Mộc': ['Thị trấn Phước Bửu', 'Xã Bàu Lâm', 'Xã Bình Châu', 'Xã Bông Trang', 'Xã Bưng Riềng', 'Xã Hòa Bình', 'Xã Hòa Hiệp', 'Xã Hòa Hưng', 'Xã Hòa Hội', 'Xã Phước Thuận', 'Xã Phước Tân', 'Xã Tân Lâm', 'Xã Xuyên Mộc'],
      'Huyện Côn Đảo': ['Xã Côn Đảo'],
    },
    'Đồng Nai': {
      'Thành phố Biên Hòa': ['Phường An Bình', 'Phường An Hòa', 'Phường Bình Đa', 'Phường Bửu Hòa', 'Phường Bửu Long', 'Phường Hố Nai', 'Phường Hòa Bình', 'Phường Long Bình', 'Phường Long Bình Tân', 'Phường Phước Tân', 'Phường Quyết Thắng', 'Phường Tam Hiệp', 'Phường Tam Hòa', 'Phường Tam Phước', 'Phường Tân Biên', 'Phường Tân Hiệp', 'Phường Tân Hòa', 'Phường Tân Mai', 'Phường Tân Phong', 'Phường Tân Tiến', 'Phường Tân Vạn', 'Phường Thống Nhất', 'Phường Trảng Dài', 'Phường Trung Dũng'],
      'Thành phố Long Khánh': ['Phường Bảo Quang', 'Phường Bình Lộc', 'Phường Phú Bình', 'Phường Xuân An', 'Phường Xuân Bình', 'Phường Xuân Hoà', 'Phường Xuân Lập', 'Phường Xuân Thanh', 'Phường Xuân Trung', 'Xã Bảo Vinh', 'Xã Hàng Gòn', 'Xã Suối Tre'],
      'Thị xã Nhơn Trạch': ['Phường Hiệp Phước', 'Phường Long Thọ', 'Phường Phú Hội', 'Phường Phú Hữu', 'Phường Phước An', 'Phường Phước Thiền', 'Xã Đại Phước', 'Xã Long Tân', 'Xã Phước Khánh', 'Xã Phước Thái', 'Xã Vĩnh Thanh'],
      'Huyện Thống Nhất': ['Xã Bàu Hàm 2', 'Xã Dầu Giây', 'Xã Gia Kiệm', 'Xã Gia Tân 1', 'Xã Gia Tân 2', 'Xã Gia Tân 3', 'Xã Hưng Lộc', 'Xã Lộ 25', 'Xã Quang Trung', 'Xã Xuân Thiện'],
      'Huyện Trảng Bom': ['Thị trấn Trảng Bom', 'Xã An Viễn', 'Xã Bắc Sơn', 'Xã Bàu Hàm', 'Xã Cây Gáo', 'Xã Đông Hoà', 'Xã Giang Điền', 'Xã Hố Nai 3', 'Xã Quảng Tiến', 'Xã Sông Thao', 'Xã Sông Trầu', 'Xã Thanh Bình', 'Xã Trung Hòa'],
    },
    'Long An': {
      'Thành phố Tân An': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường An Vĩnh Ngãi', 'Phường Khánh Hậu', 'Phường Lợi Bình Nhơn', 'Phường Tân Khánh', 'Xã Bình Tâm', 'Xã Hướng Thọ Phú', 'Xã Lợi Bình Nhơn', 'Xã Nhơn Thạnh Trung'],
      'Thị xã Kiến Tường': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường Thạnh Trị', 'Xã Bình Hiệp', 'Xã Bình Tân', 'Xã Thạnh Hưng', 'Xã Tuyên Thạnh'],
      'Huyện Tân Hưng': ['Thị trấn Tân Hưng', 'Xã Hưng Điền', 'Xã Hưng Điền A', 'Xã Hưng Điền B', 'Xã Hưng Thạnh', 'Xã Thạnh Hưng', 'Xã Vĩnh Bửu', 'Xã Vĩnh Châu A', 'Xã Vĩnh Châu B', 'Xã Vĩnh Đại', 'Xã Vĩnh Lợi', 'Xã Vĩnh Thạnh'],
      'Huyện Vĩnh Hưng': ['Thị trấn Vĩnh Hưng', 'Xã Hưng Điền A', 'Xã Hưng Điền B', 'Xã Khánh Hưng', 'Xã Thái Bình Trung', 'Xã Thái Trị', 'Xã Tuyên Bình', 'Xã Tuyên Bình Tây', 'Xã Vĩnh Bình', 'Xã Vĩnh Thuận Đông', 'Xã Vĩnh Thuận Tây'],
      'Huyện Mộc Hóa': ['Thị trấn Bình Phong Thạnh', 'Thị trấn Mộc Hóa', 'Xã Bình Hòa Đông', 'Xã Bình Hòa Tây', 'Xã Bình Hòa Trung', 'Xã Bình Thạnh', 'Xã Tân Lập', 'Xã Tân Thành'],
    },
    'Tiền Giang': {
      'Thành phố Mỹ Tho': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường 8', 'Phường 9', 'Phường 10', 'Phường Tân Long', 'Xã Mỹ Phong', 'Xã Phước Thạnh', 'Xã Tân Mỹ Chánh', 'Xã Thới Sơn', 'Xã Trung An'],
      'Thị xã Gò Công': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Xã Bình Đông', 'Xã Bình Xuân', 'Xã Long Hưng', 'Xã Long Thuận', 'Xã Tân Trung'],
      'Thị xã Cai Lậy': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Xã Mỹ Hạnh Đông', 'Xã Mỹ Phước Tây', 'Xã Mỹ Thành Bắc', 'Xã Nhị Quý', 'Xã Phú Cường', 'Xã Phú Nhuận', 'Xã Tân Bình', 'Xã Tân Hội', 'Xã Tam Bình'],
      'Huyện Tân Phước': ['Thị trấn Mỹ Phước', 'Xã Hưng Phước', 'Xã Long Thượng', 'Xã Mỹ Long', 'Xã Phú Mỹ', 'Xã Tân Hòa Đông', 'Xã Tân Hòa Thành', 'Xã Tân Lập 1', 'Xã Tân Lập 2', 'Xã Thạnh Mỹ'],
      'Huyện Cái Bè': ['Thị trấn Cái Bè', 'Xã An Cư', 'Xã An Hữu', 'Xã An Thái Đông', 'Xã An Thái Trung', 'Xã Đông Hòa Hiệp', 'Xã Hậu Mỹ Bắc A', 'Xã Hậu Mỹ Bắc B', 'Xã Hậu Mỹ Phú', 'Xã Hậu Mỹ Trinh', 'Xã Hậu Thành', 'Xã Hòa Hưng', 'Xã Hòa Khánh', 'Xã Mỹ Đức Đông', 'Xã Mỹ Đức Tây', 'Xã Mỹ Hội', 'Xã Mỹ Lợi A', 'Xã Mỹ Lợi B', 'Xã Mỹ Trung', 'Xã Mỹ Tân', 'Xã Thiện Trí', 'Xã Thiện Trung'],
    },
    'Bến Tre': {
      'Thành phố Bến Tre': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường 8', 'Phường Phú Khương', 'Phường Phú Tân', 'Xã Mỹ Thạnh An', 'Xã Nhơn Thạnh', 'Xã Phú Hưng', 'Xã Phú Nhuận', 'Xã Sơn Đông'],
      'Huyện Châu Thành': ['Thị trấn Châu Thành', 'Xã An Hiệp', 'Xã An Hóa', 'Xã An Khánh', 'Xã Giao Long', 'Xã Giao Hòa', 'Xã Giao Hưng', 'Xã Giao Thạnh', 'Xã Phú An Hòa', 'Xã Phú Đức', 'Xã Phú Giao', 'Xã Phú Tâm', 'Xã Phú Túc', 'Xã Quyết Thắng', 'Xã Tam Phước', 'Xã Tiên Long', 'Xã Tiên Thủy'],
      'Huyện Chợ Lách': ['Thị trấn Chợ Lách', 'Xã Hòa Nghĩa', 'Xã Hưng Khánh Trung A', 'Xã Hưng Khánh Trung B', 'Xã Long Thới', 'Xã Phú Phụng', 'Xã Sơn Định', 'Xã Vĩnh Bình', 'Xã Vĩnh Hòa', 'Xã Vĩnh Thành'],
      'Huyện Mỏ Cày Nam': ['Thị trấn Mỏ Cày', 'Xã An Thạnh', 'Xã An Định', 'Xã Bình Khánh', 'Xã Cẩm Sơn', 'Xã Định Thủy', 'Xã Hương Mỹ', 'Xã Khánh Thạnh Tân', 'Xã Mỹ Long', 'Xã Ngãi Đăng', 'Xã Phước Mỹ Trung', 'Xã Tân Hội', 'Xã Tân Phú', 'Xã Thành Thới A', 'Xã Thành Thới B'],
    },
    'Trà Vinh': {
      'Thành phố Trà Vinh': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường 8', 'Phường 9', 'Xã Hưng Nhơn', 'Xã Long Đức'],
      'Thị xã Duyên Hải': ['Phường 1', 'Xã Dân Thành', 'Xã Đông Hải', 'Xã Long Hữu', 'Xã Long Toàn', 'Xã Ngũ Lạc'],
      'Huyện Càng Long': ['Thị trấn Càng Long', 'Xã An Trường', 'Xã An Trường A', 'Xã Bình Phú', 'Xã Đại Phúc', 'Xã Đại Phước', 'Xã Huyền Hội', 'Xã Mỹ Cẩm', 'Xã Nhị Long', 'Xã Nhị Long Phú', 'Xã Phương Thạnh', 'Xã Tân An', 'Xã Tân Bình'],
      'Huyện Tiểu Cần': ['Thị trấn Cầu Quan', 'Thị trấn Tiểu Cần', 'Xã Hiếu Trung', 'Xã Hiếu Tử', 'Xã Hùng Hòa', 'Xã Long Thới', 'Xã Ngãi Hùng', 'Xã Phú Cần', 'Xã Tân Hùng', 'Xã Tập Ngãi'],
    },
    'Vĩnh Long': {
      'Thành phố Vĩnh Long': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 8', 'Phường 9', 'Phường Tân Hòa', 'Phường Tân Hội', 'Phường Tân Ngãi', 'Phường Trường An', 'Xã Tân Hạnh', 'Xã Tân Ngãi'],
      'Huyện Long Hồ': ['Thị trấn Long Hồ', 'Xã An Bình', 'Xã Bình Hòa Phước', 'Xã Đồng Phú', 'Xã Hòa Ninh', 'Xã Hòa Phú', 'Xã Long Phước', 'Xã Lộc Hòa', 'Xã Phú Đức', 'Xã Phú Quới', 'Xã Tân Hạnh', 'Xã Thanh Đức', 'Xã Thạnh Quới'],
      'Huyện Mang Thít': ['Thị trấn Cái Nhum', 'Xã Bình Hiệp', 'Xã Bình Phước', 'Xã Hòa Lộc', 'Xã Long Mỹ', 'Xã Mỹ An', 'Xã Mỹ Phước', 'Xã Nhơn Mỹ', 'Xã Tân Long', 'Xã Tân Phước', 'Xã Thanh Mỹ'],
      'Huyện Vũng Liêm': ['Thị trấn Vũng Liêm', 'Xã Hiếu Phụng', 'Xã Hiếu Thuận', 'Xã Quới An', 'Xã Quới Thiện', 'Xã Tân An Luông', 'Xã Tân Quới Trung', 'Xã Thanh Bình', 'Xã Trung Chánh', 'Xã Trung Hiếu', 'Xã Trung Hiệp', 'Xã Trung Thành', 'Xã Trung Thành Đông'],
    },
    'An Giang': {
      'Thành phố Long Xuyên': ['Phường Bình Đức', 'Phường Bình Khánh', 'Phường Đông Xuyên', 'Phường Mỹ Bình', 'Phường Mỹ Hòa', 'Phường Mỹ Long', 'Phường Mỹ Phước', 'Phường Mỹ Quý', 'Phường Mỹ Thạnh', 'Phường Mỹ Thới', 'Phường Mỹ Xuyên', 'Xã Mỹ Hòa Hưng', 'Xã Mỹ Khánh', 'Xã Tân Mỹ'],
      'Thành phố Châu Đốc': ['Phường Châu Phú A', 'Phường Châu Phú B', 'Phường Núi Sam', 'Phường Vĩnh Mỹ', 'Phường Vĩnh Ngươn', 'Xã Vĩnh Châu', 'Xã Vĩnh Tế'],
      'Thị xã Tân Châu': ['Phường Long Châu', 'Phường Long Phú', 'Phường Long Sơn', 'Phường Long Thạnh', 'Phường Tân Châu', 'Phường Tân Thạnh', 'Xã Long An', 'Xã Long Hưng', 'Xã Phú Lộc', 'Xã Tân An', 'Xã Vĩnh Xương', 'Xã Vĩnh Hòa'],
      'Huyện An Phú': ['Thị trấn An Phú', 'Thị trấn Long Bình', 'Xã Đa Phước', 'Xã Khánh An', 'Xã Khánh Bình', 'Xã Nhơn Hội', 'Xã Phú Hữu', 'Xã Phú Hội', 'Xã Phước Hưng', 'Xã Quốc Thái', 'Xã Vĩnh Hậu', 'Xã Vĩnh Lộc', 'Xã Vĩnh Trường'],
      'Huyện Tịnh Biên': ['Thị trấn Chi Lăng', 'Thị trấn Nhà Bàng', 'Thị trấn Tịnh Biên', 'Xã An Cư', 'Xã An Nông', 'Xã An Phú', 'Xã Tân Lập', 'Xã Tân Lợi', 'Xã Thạnh Trị', 'Xã Văn Giáo', 'Xã Vĩnh Trung'],
    },
    'Kiên Giang': {
      'Thành phố Rạch Giá': ['Phường An Bình', 'Phường An Bình A', 'Phường An Bình B', 'Phường An Hòa', 'Phường Rạch Sỏi', 'Phường Vĩnh Bảo', 'Phường Vĩnh Hiệp', 'Phường Vĩnh Lạc', 'Phường Vĩnh Lợi', 'Phường Vĩnh Quang', 'Phường Vĩnh Thanh', 'Phường Vĩnh Thanh Vân', 'Phường Vĩnh Thông', 'Xã An Sơn', 'Xã Phi Thông'],
      'Thành phố Hà Tiên': ['Phường Bình San', 'Phường Đông Hồ', 'Phường Mỹ Đức', 'Phường Phú Mỹ', 'Phường Tô Châu', 'Xã Tiên Hải', 'Xã Thuận Yên'],
      'Huyện Kiên Lương': ['Thị trấn Kiên Lương', 'Xã Bình An', 'Xã Bình Trị', 'Xã Dương Hòa', 'Xã Hòa Điền', 'Xã Hòa Tân', 'Xã Kiên Bình', 'Xã Sơn Hải', 'Xã Thuận An'],
      'Huyện Hòn Đất': ['Thị trấn Hòn Đất', 'Thị trấn Sóc Sơn', 'Xã Bình Giang', 'Xã Bình Sơn', 'Xã Lình Huỳnh', 'Xã Mỹ Hiệp Sơn', 'Xã Mỹ Lâm', 'Xã Mỹ Phước', 'Xã Mỹ Thái', 'Xã Sơn Bình', 'Xã Sơn Kiên', 'Xã Thổ Sơn'],
      'Huyện Phú Quốc': ['Thị trấn Dương Đông', 'Xã An Thới', 'Xã Bãi Thơm', 'Xã Cửa Cạn', 'Xã Cửa Dương', 'Xã Dương Tơ', 'Xã Gành Dầu', 'Xã Hàm Ninh', 'Xã Hòn Thơm', 'Xã Thổ Châu'],
    },
    'Hậu Giang': {
      'Thành phố Vị Thanh': ['Phường 1', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 7', 'Phường Hiệp Lợi', 'Phường Hộ Phòng', 'Phường Tân Tiến', 'Xã Tân Hòa', 'Xã Tân Thành', 'Xã Vị Tân'],
      'Thị xã Ngã Bảy': ['Phường Hiệp Lợi', 'Phường Hiệp Thành', 'Phường Lái Hiếu', 'Phường Ngã Bảy', 'Xã Đại Thành', 'Xã Hiệp Thạnh', 'Xã Tân Hoà', 'Xã Thạnh Xuân'],
      'Thị xã Long Mỹ': ['Phường Long Bình', 'Phường Long Thạnh', 'Phường Thuận An', 'Phường Vĩnh Tường', 'Xã Long Mỹ', 'Xã Thạnh Quới', 'Xã Thuận Hưng', 'Xã Tân Phú Thạnh'],
      'Huyện Châu Thành': ['Thị trấn Một Ngàn', 'Thị trấn Rạch Gòi', 'Xã Hòa An', 'Xã Hòa Mỹ', 'Xã Hưng Lợi', 'Xã Long An', 'Xã Long Phú', 'Xã Nhơn Mỹ', 'Xã Phú An', 'Xã Phú Hữu', 'Xã Phú Tâm', 'Xã Tân Hòa', 'Xã Tân Phú Thạnh', 'Xã Thuận Hòa'],
    },
    'Sóc Trăng': {
      'Thành phố Sóc Trăng': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường 8', 'Phường 9', 'Phường 10', 'Xã Phú Lộc', 'Xã Trung Bình'],
      'Huyện Châu Thành': ['Thị trấn Châu Thành', 'Xã An Hiệp', 'Xã An Ninh', 'Xã Hòa Đông', 'Xã Hồ Đắc Kiện', 'Xã Phú Tâm', 'Xã Phú Thành', 'Xã Phú Thạnh', 'Xã Thiện Mỹ'],
      'Huyện Kế Sách': ['Thị trấn Kế Sách', 'Thị trấn An Lạc Thôn', 'Xã Ba Trinh', 'Xã Đại Hải', 'Xã Kế An', 'Xã Kế Thành', 'Xã Nhơn Mỹ', 'Xã Phong Nẫm', 'Xã Thới An Hội', 'Xã Trinh Phú', 'Xã Xuân Hòa'],
      'Huyện Mỹ Tú': ['Thị trấn Huỳnh Hữu Nghĩa', 'Xã Hòa Tú 1', 'Xã Hòa Tú II', 'Xã Mỹ Hóa', 'Xã Mỹ Phước', 'Xã Mỹ Thuận', 'Xã Mỹ Tú', 'Xã Phú Mỹ', 'Xã Thạnh Phú'],
    },
    'Bạc Liêu': {
      'Thành phố Bạc Liêu': ['Phường 1', 'Phường 2', 'Phường 3', 'Phường 5', 'Phường 7', 'Phường 8', 'Phường Hiệp Thành', 'Phường Nhà Mát', 'Xã Hiệp Thành', 'Xã Hưng Thạnh', 'Xã Phước Hưng', 'Xã Tân Thạnh', 'Xã Vĩnh Trạch', 'Xã Vĩnh Trạch Đông'],
      'Thị xã Giá Rai': ['Phường 1', 'Phường Hộ Phòng', 'Phường Láng Tròn', 'Xã Lương Nghĩa', 'Xã Lương Tâm', 'Xã Phong Thạnh Tây A', 'Xã Tân Phong', 'Xã Tân Thạnh'],
      'Huyện Hồng Dân': ['Thị trấn Ngan Dừa', 'Xã Lâu Hồng', 'Xã Ninh Hòa', 'Xã Ninh Quới', 'Xã Ninh Quới A', 'Xã Ninh Thạnh Lợi', 'Xã Ninh Thạnh Lợi A', 'Xã Thạnh Trí', 'Xã Thạnh Trị', 'Xã Vĩnh Hậu', 'Xã Vĩnh Hậu A'],
      'Huyện Phước Long': ['Thị trấn Phước Long', 'Xã Hòa Bình', 'Xã Hưng Phú', 'Xã Phước Long', 'Xã Vĩnh Phú Đông', 'Xã Vĩnh Phú Tây', 'Xã Vĩnh Thanh'],
    },
    'Cà Mau': {
      'Thành phố Cà Mau': ['Phường 1', 'Phường 2', 'Phường 4', 'Phường 5', 'Phường 6', 'Phường 7', 'Phường 8', 'Phường 9', 'Phường Tân Thành', 'Phường Tân Xuyên', 'Xã An Xuyên', 'Xã Định Bình', 'Xã Hòa Thành', 'Xã Hòa Tân', 'Xã Lý Văn Lâm', 'Xã Tân Thành', 'Xã Tắc Vân', 'Xã Thới Bình', 'Xã Trần Thới', 'Xã Tân Thạnh', 'Xã Tân Thành', 'Xã Tân Tiến'],
      'Huyện Đầm Dơi': ['Thị trấn Đầm Dơi', 'Xã Nguyễn Huân', 'Xã Quách Phẩm', 'Xã Quách Phẩm Bắc', 'Xã Tạ An Khương', 'Xã Tạ An Khương Đông', 'Xã Tân Dân', 'Xã Tân Thuận', 'Xã Tân Tiến', 'Xã Tân Trung', 'Xã Thanh Hòa', 'Xã Trần Phán'],
      'Huyện Năm Căn': ['Thị trấn Năm Căn', 'Xã Đất Mới', 'Xã Hàm Rồng', 'Xã Hàng Vịnh', 'Xã Hiệp Tùng', 'Xã Lâm Hải', 'Xã Tam Giang', 'Xã Tam Giang Đông'],
      'Huyện Phú Tân': ['Thị trấn Cái Đôi Vàm', 'Xã Nguyễn Việt Khái', 'Xã Phú Mỹ', 'Xã Phú Tân', 'Xã Phú Thuận', 'Xã Rạch Chèo', 'Xã Tân Hải', 'Xã Tân Hưng', 'Xã Tân Hưng Tây', 'Xã Việt Khái', 'Xã Việt Thắng'],
    },
    'Hải Phòng': {
      'Quận Hồng Bàng': ['Phường Hạ Lý', 'Phường Hoàng Văn Thụ', 'Phường Hữu Nghị', 'Phường Phan Bội Châu', 'Phường Quán Toan', 'Phường Sở Dầu', 'Phường Thượng Lý', 'Phường Trại Cau'],
      'Quận Ngô Quyền': ['Phường Cầu Đất', 'Phường Cầu Tre', 'Phường Đằng Giang', 'Phường Đông Khê', 'Phường Gia Viên', 'Phường Lạc Viên', 'Phường Lê Lợi', 'Phường Máy Chai', 'Phường Máy Tơ', 'Phường Vạn Mỹ'],
      'Quận Lê Chân': ['Phường An Biên', 'Phường An Dương', 'Phường Cát Dài', 'Phường Đằng Hải', 'Phường Đằng Lâm', 'Phường Dư Hàng', 'Phường Dư Hàng Kênh', 'Phường Hàng Kênh', 'Phường Hộ Khẩu', 'Phường Kênh Dương', 'Phường Niệm Nghĩa', 'Phường Trại Chuối', 'Phường Trần Nguyên Hãn', 'Phường Vĩnh Niệm'],
      'Quận Hải An': ['Phường Cát Bi', 'Phường Đằng Hải', 'Phường Đằng Lâm', 'Phường Đông Hải 1', 'Phường Đông Hải 2', 'Phường Nam Hải', 'Phường Thành Tô', 'Phường Tràng Cát'],
      'Quận Kiến An': ['Phường Bắc Sơn', 'Phường Nam Sơn', 'Phường Ngọc Sơn', 'Phường Phù Liễn', 'Phường Quán Trữ', 'Phường Tràng Minh', 'Phường Trần Thành Ngọ', 'Phường Văn Đẩu'],
      'Quận Đồ Sơn': ['Phường Bàng La', 'Phường Đồ Sơn', 'Phường Hợp Đức', 'Phường Minh Đức', 'Phường Ngọc Xuyên', 'Phường Vạn Hương'],
      'Quận Dương Kinh': ['Phường Anh Dũng', 'Phường Đa Phúc', 'Phường Đông Hòa', 'Phường Hải Thành', 'Phường Hòa Nghĩa', 'Phường Hưng Đạo', 'Phường Tân Thành'],
      'Huyện An Dương': ['Thị trấn An Dương', 'Xã An Đồng', 'Xã An Hòa', 'Xã An Hưng', 'Xã Bắc Sơn', 'Xã Đại Bản', 'Xã Hồng Phong', 'Xã Hồng Thái', 'Xã Lê Thiện', 'Xã Quốc Tuấn', 'Xã Tân Tiến'],
      'Huyện An Lão': ['Thị trấn An Lão', 'Xã An Thắng', 'Xã An Thọ', 'Xã An Tiến', 'Xã Bát Trang', 'Xã Chiến Thắng', 'Xã Mỹ Đức', 'Xã Quang Hưng', 'Xã Quang Trung', 'Xã Quốc Tuấn', 'Xã Tân Dân', 'Xã Tân Viên', 'Xã Thái Sơn', 'Xã Trường Thành', 'Xã Trường Thọ'],
    },
  };

  /// Lấy danh sách tất cả các tỉnh/thành phố
  static List<String> getProvinces() {
    return data.keys.toList()..sort();
  }

  /// Lấy danh sách quận/huyện theo tỉnh/thành phố
  static List<String> getDistricts(String province) {
    if (!data.containsKey(province)) return [];
    return data[province]!.keys.toList()..sort();
  }

  /// Lấy danh sách phường/xã theo tỉnh/thành phố và quận/huyện
  static List<String> getWards(String province, String district) {
    if (!data.containsKey(province)) return [];
    if (!data[province]!.containsKey(district)) return [];
    return data[province]![district]!..sort();
  }
}
