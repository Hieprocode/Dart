import 'dart:io';

// Hàm tính tiền
double tinhTien(int quantity, double price) {
  double total = quantity * price;
  return total;
}

// Hàm giảm giá
double disCount(double total) {
  if (total >= 1000000) {
    return total * 0.1;
  } else if (total >= 500000 && total < 1000000) {
    return total * 0.05;
  } else {
    return 0;
  }
}

// Hàm tính thuế
double tinhThue(double total) {
  double vat = (total - disCount(total)) * 0.08;
  return vat;
}

void main() {
  print('Nhập tên sản phẩmphẩm: ');
  String? nameProduct = stdin.readLineSync();
  if (nameProduct == null) {
    print('Yêu cầu nhập tên sản phẩm!!!');
    return;
  }

  print('Nhập số lượng mua: ');
  int? quantity = int.tryParse(stdin.readLineSync()!);
  if (quantity == null) {
    print('Yêu cầu nhập số lượng mua!!!');
    return;
  }

  print('Nhập giá sản phẩmphẩm: ');
  double? price = double.tryParse(stdin.readLineSync()!);
  if (price == null) {
    print('Yêu cầu nhập giá sản phẩm!!!');
    return;
  }
  double total = tinhTien(quantity, price);
  double giamGia = disCount(total);
  double VAT = tinhThue(total);

  print('______HÓA ĐƠN______');
  print('Tên sản phẩm: $nameProduct');
  print('Số lượng mua: $quantity');
  print('Đơn giá: $price');
  print('Thành tiền: $total');
  print('Giảm giá: $giamGia');
  print('Thuế VAT: $VAT');
  print('Tổng thanh toán cuối cùng: ${(total - giamGia) + VAT}');
}
