for i in range(1, 4):
    emp_id = input(f"Nhập mã nhân viên {i}: ")
    full_name = input(f"Nhập họ và tên nhân viên {i}: ")
    dept = input(f"Nhập phòng ban nhân viên {i}: ")

    if emp_id.strip() == "" or full_name.strip() == "":
        print("CẢNH BÁO ĐỎ: Mã nhân viên hoặc Họ và tên không được để trống hoặc chứa toàn khoảng trắng!")
    else:
        print("PHIẾU HỒ SƠ ĐIỆN TỬ")
        print(f"Mã nhân viên: {emp_id}")
        print(f"Họ và tên: {full_name}")
        print(f"Phòng ban: {dept}")

print("Hệ thống đã hoàn thành tiếp nhận 3 hồ sơ.")
