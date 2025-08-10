import 'dart:io';

List<Map<String, dynamic>> lstProduct = [
  {'name': 'Iphone 12 pro max', 'price': 12000000.0, 'quantity': 10},
  {'name': 'Samsung Galaxy S22', 'price': 15000000.0, 'quantity': 8},
  {'name': 'Xiaomi Redmi Note 12', 'price': 6000000.0, 'quantity': 15},
  {'name': 'Oppo Reno8', 'price': 9000000.0, 'quantity': 12},
  {'name': 'Vivo V23', 'price': 8500000.0, 'quantity': 7},
  {'name': 'Macbook Air M2', 'price': 25000000.0, 'quantity': 5},
  {'name': 'iPad Pro 11', 'price': 21000000.0, 'quantity': 6},
  {'name': 'Tai nghe AirPods Pro', 'price': 4500000.0, 'quantity': 20},
  {'name': 'Chuột Logitech MX Master 3', 'price': 2200000.0, 'quantity': 18},
  {'name': 'Bàn phím Keychron K2', 'price': 1800000.0, 'quantity': 10},
];

void addProduct(lstProduct) {
  print('Nhập tên sản phẩm: ');
  String? nameProduct = stdin.readLineSync()!;
  if (nameProduct.isEmpty) {
    print('Tên sản phẩm không hợp lệ');
    return;
  }

  print('Nhập giá tiền:');
  double? priceProduct = double.tryParse(stdin.readLineSync()!);
  print('Nhập số lượng trong kho:');
  int? quantityProduct = int.tryParse(stdin.readLineSync()!);
  if (priceProduct == null || quantityProduct == null) {
    print('Vui lòng không bỏ trống bất kỳ dòng nào');
    return;
  }
  lstProduct.add({
    'name': nameProduct,
    'price': priceProduct,
    'quantity': quantityProduct,
  });

  print('Đã thêm sản phẩm thành công');
}

void showList() {
  print('______DANH SÁCH SẢN PHẨM______');
  for (var product in lstProduct) {
    print('Tên sản phẩm:${product['name']}');
    print('Giá tiền:${product['price']}');
    print('Số lượng trong kho:${product['quantity']}');
    print('______________________________');
  }
}

void searchProduct() {
  print('Nhập tên sản phẩm: ');
  String? nameProduct = stdin.readLineSync()!;
  if (nameProduct.isEmpty) {
    print('Tên sản phẩm không hợp lệ');
    return;
  }
  bool found = false;
  for (var product in lstProduct) {
    if (product['name'].toString().toLowerCase().contains(
      nameProduct.toLowerCase(),
    )) {
      print('Tên sản phẩm:${product['name']}');
      print('Giá tiền:${product['price']}');
      print('Số lượng trong kho:${product['quantity']}');
      found = true;
    }
  }
  if (!found) {
    print('Không tìm thấy sản phẩm');
  }
}

void sellProduct() {
  print('Nhập tên sản phẩm: ');
  String? nameProduct = stdin.readLineSync()!;
  if (nameProduct.isEmpty) {
    print('Tên sản phẩm không hợp lệ');
    return;
  }

  print('Nhập số lượng cần bán:');
  int? quantityToSell = int.tryParse(stdin.readLineSync()!);
  if (quantityToSell == null || quantityToSell <= 0) {
    print('Số lượng không hợp lệ');
  }

  try {
    var product = lstProduct.firstWhere(
      (p) => p['name'].toString().toLowerCase() == nameProduct.toLowerCase(),
    );
    if (product['quantity'] >= quantityToSell) {
      product['quantity'] -= quantityToSell;
      print('Đã bán sản phẩm');
      print('Trong kho còn: ${product['quantity']}');
    } else {
      print('Không đủ hàng');
    }
  } catch (e) {
    print('Không tìm thấy sản phẩm');
  }
}

void main() {
  while (true) {
    print('______QUẢN LÝ SẢN PHẨM______');
    print('1.Thêm sản phẩm');
    print('2.Hiển thị danh sách sản phẩm');
    print('3.Tìm kiếm sản phẩm');
    print('4.Bán sản phẩm');
    print('5.Thoát');
    print('________________________________');
    String? choice = stdin.readLineSync()!;
    switch (choice) {
      case '1':
        addProduct(lstProduct);
        break;
      case '2':
        showList();
        break;
      case '3':
        searchProduct();
        break;
      case '4':
        sellProduct();
        break;
      case '5':
        print('Đã thoát phần mềm');
        return;
      default:
        print('Chức năng không hợp lệ');
    }
  }
}
