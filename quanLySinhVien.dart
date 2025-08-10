import 'dart:io';

// Hieu
List<Map<String, dynamic>> student = [
  {'name': 'Hieu', 'math': 9.5, 'physic': 5, 'chemistry': 6.5},
  {'name': 'Linh', 'math': 8.0, 'physic': 7.5, 'chemistry': 8.5},
  {'name': 'Nam', 'math': 6.5, 'physic': 8.0, 'chemistry': 7.0},
  {'name': 'Trang', 'math': 7.5, 'physic': 6.0, 'chemistry': 9.0},
  {'name': 'Minh', 'math': 8.5, 'physic': 9.0, 'chemistry': 8.0},
];

// Hàm tính điểm trung bình
double score(Map<String, dynamic> student) {
  return ((student['math'] + student['physic'] + student['chemistry']) / 3);
}

// Hàm xếp loại
String rank(double dtb) {
  if (dtb > 9 && dtb <= 10) {
    return 'Xuất sắc';
  } else if (dtb >= 7) {
    return 'Giỏi';
  } else if (dtb >= 5) {
    return 'Khá';
  } else {
    return 'Kém';
  }
}

// Hiển thị danh sách sinh viên
void showList() {
  print('\n--- DANH SÁCH SINH VIÊN ---');
  for (var s in student) {
    double dtb = score(s);
    print('Tên: ${s['name']}');
    print('Toán: ${s['math']}');
    print('Lý: ${s['physic']}');
    print('Hóa: ${s['chemistry']}');
    print('Điểm TB: ${dtb.toStringAsFixed(2)}');
    print('Xếp loại: ${rank(dtb)}');
    print('-------------------------');
  }
}

// Thêm sinh viên mới
void addStudent() {
  print('Nhập họ tên:');
  String? name = stdin.readLineSync();
  if (name == null || name.isEmpty) {
    print('Tên không hợp lệ!');
    return;
  }
  print('Nhập điểm Toán:');
  double? math = double.tryParse(stdin.readLineSync()!);
  print('Nhập điểm Lý:');
  double? physic = double.tryParse(stdin.readLineSync()!);
  print('Nhập điểm Hóa:');
  double? chemistry = double.tryParse(stdin.readLineSync()!);

  if (math == null || physic == null || chemistry == null) {
    print('Điểm nhập không hợp lệ!');
    return;
  }

  student.add({
    'name': name,
    'math': math,
    'physic': physic,
    'chemistry': chemistry,
  });
  print('Đã thêm sinh viên thành công!');
}

// Tìm sinh viên có ĐTB cao nhất
void findMaxDTB() {
  if (student.isEmpty) {
    print('Danh sách rỗng!');
    return;
  }
  var maxStudent = student[0];
  double maxDTB = score(maxStudent);
  for (var s in student) {
    double dtb = score(s);
    if (dtb > maxDTB) {
      maxDTB = dtb;
      maxStudent = s;
    }
  }
  print('\n--- SINH VIÊN CÓ ĐTB CAO NHẤT ---');
  print('Tên: ${maxStudent['name']}');
  print('Toán: ${maxStudent['math']}');
  print('Lý: ${maxStudent['physic']}');
  print('Hóa: ${maxStudent['chemistry']}');
  print('Điểm TB: ${maxDTB.toStringAsFixed(2)}');
  print('Xếp loại: ${rank(maxDTB)}');
}

void main() {
  while (true) {
    print('\n===== MENU QUẢN LÝ SINH VIÊN =====');
    print('1. Thêm sinh viên');
    print('2. Hiển thị danh sách sinh viên');
    print('3. Tìm sinh viên có ĐTB cao nhất');
    print('4. Thoát');
    stdout.write('Chọn chức năng: ');
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        addStudent();
        break;
      case '2':
        showList();
        break;
      case '3':
        findMaxDTB();
        break;
      case '4':
        print('Đã thoát chương trình.');
        return;
      default:
        print('Chức năng không hợp lệ!');
    }
  }
}
