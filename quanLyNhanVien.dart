import 'dart:io';

// Hàm tính tổng lương (có phụ cấp nếu làm > 40 giờ)
double tinhLuong(double workHour, double wage) {
  double wageTotal = workHour * wage;
  if (workHour > 40) {
    wageTotal += wageTotal * 0.2;
  }
  return wageTotal;
}

// Hàm tính thuế thu nhập
double tinhThue(double wageTotal) {
  if (wageTotal > 10000000) {
    return wageTotal * 0.1;
  } else if (wageTotal >= 7000000 && wageTotal <= 10000000) {
    return wageTotal * 0.05;
  } else {
    return 0;
  }
}

void main() {
  print('Nhập họ tên: ');
  var fullName = stdin.readLineSync();
  if (fullName == null) {
    print('Yêu cầu nhập họ tên!!!');
    return;
  }
  print('Nhập số giờ làm việc: ');
  var workHour = double.tryParse(stdin.readLineSync()!);
  if (workHour == null) {
    print('Yêu cầu nhập giờ làm!!!');
    return;
  }
  print('Lương mỗi giờ: ');
  var wage = double.tryParse(stdin.readLineSync()!);
  if (wage == null) {
    print('Yêu cầu nhập lương mỗi giờgiờ!!!');
    return;
  }

  double wageTotal = tinhLuong(workHour, wage);
  double vat = tinhThue(wageTotal);

  print('Họ tên: $fullName');
  print('Tổng lương trước thuế: $wageTotal');
  print('Thuế thu nhập: $vat');
  print('Lương thực lãnh: ${wageTotal - vat}');
}
