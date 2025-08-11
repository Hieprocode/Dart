import 'dart:io';

List<Map<String, dynamic>> lstCart = [];

void addProduct() {
  print('Nhập tên sản phẩm: ');
  String? nameProduct = stdin.readLineSync()!;
  if (nameProduct.isEmpty) {
    print('Tên sản phẩm không hợp lệ');
    return;
  }

  print('Nhập giá tiền:');
  double? priceProduct = double.tryParse(stdin.readLineSync()!);
  print('Nhập số lượng mua:');
  int? quantityProduct = int.tryParse(stdin.readLineSync()!);
  if (priceProduct == null || quantityProduct == null) {
    print('Vui lòng không bỏ trống bất kỳ dòng nào');
    return;
  }
  lstCart.add({
    'name': nameProduct,
    'price': priceProduct,
    'quantity': quantityProduct,
  });

  print('Đã thêm sản phẩm thành công');
  print('______________________________');
}

void showList() {
  if (lstCart.isEmpty) {
    print('Không có sản phẩm nào');
  } else {
    print('______DANH SÁCH SẢN PHẨM TRONG GIỎ HÀNG______');
    for (var product in lstCart) {
      print('Tên sản phẩm:${product['name']}');
      print('Giá tiền:${product['price']}');
      print('Số lượng trong giỏ hàng:${product['quantity']}');
      print('______________________________');
    }
  }
}

void removeProduct() {
  if (lstCart.isEmpty) {
    print('Giỏ hàng trống, không có gì để xóa.');
    return;
  }
  print('______XÓA SẢN PHẨM______');
  print('Nhập tên sản phẩm cần xóa: ');
  String? nameToDelete = stdin.readLineSync()!;
  if (nameToDelete.isEmpty) {
    print('Không hợp lệ');
    return;
  }
  int index = lstCart.indexWhere(
    (product) =>
        product['name'].toString().toLowerCase() == nameToDelete.toLowerCase(),
  );
  if (index != -1) {
    lstCart.removeAt(index);
    print('Đã xóa sản phẩm $nameToDelete khỏi giỏ hàng ');
  } else {
    print('Không tìm thấy sản phẩm $nameToDelete trong giỏ hàng');
  }
}

void editProduct() {
  if (lstCart.isEmpty) {
    print('Không có sản phẩm, không có gì để sửa');
    return;
  }

  print('Nhập sản phẩm cần sửa');
  String? nameToEdit = stdin.readLineSync()!;
  if (nameToEdit.isEmpty) {
    print('Không hợp lệ');
    return;
  }
  int index = lstCart.indexWhere(
    (product) =>
        (product['name'].toString().toLowerCase() == nameToEdit.toLowerCase()),
  );
  if (index != -1) {
    var productToEdit = lstCart[index];
    print(
      'Tìm thấy: Tên: ${productToEdit['name']}, Giá: ${productToEdit['price']}, Số lượng: ${productToEdit['quantity']}',
    );
    print('Nhập giá mới (bỏ trống để giữ nguyên):');
    String? newPriceStr = stdin.readLineSync();
    print('Nhập số lượng mới (bỏ trống để giữ nguyên):');
    String? newQuantityStr = stdin.readLineSync();

    if (newPriceStr != null && newPriceStr.isNotEmpty) {
      print('Nhập giá mới:');
      double? newPrice = double.tryParse(newPriceStr);
      if (newPrice != null) {
        productToEdit['price'] = newPrice;
      } else {
        print(' Giá nhập không hợp lệ, giá cũ được giữ nguyên.');
      }
    }

    if (newQuantityStr != null && newQuantityStr.isNotEmpty) {
      print('Nhập số lượng mới:');
      int? newQuantity = int.tryParse(newQuantityStr);
      if (newQuantity != null && newQuantity > 0) {
        productToEdit['quantity'] = newQuantity;
      } else {
        print('Số lượng nhập không hợp lệ, số lượng cũ được giữ nguyên.');
      }
    }

    print('Đã cập nhật thành công!');
    print(
      'Thông tin mới: Tên: ${productToEdit['name']}, Giá: ${productToEdit['price']}, Số lượng: ${productToEdit['quantity']}',
    );
  } else {
    print('Không tìm thấy sản phẩm "$nameToEdit" trong giỏ hàng.');
  }
  print('______________________________');
}

void getTotal() {
  if (lstCart.isEmpty) {
    print('Giỏ hàng đang trống');
    return;
  }
  double finalTotal = 0;
  for (var product in lstCart) {
    double price = product['price'];
    int quantity = product['quantity'];
    finalTotal += (price * quantity);
  }

  print('Tổng số tiền cần thanh toán: $finalTotal');
}

void main() {
  while (true) {
    print('______QUẢN LÝ HÓA ĐƠN______');
    print('1.Thêm sản phẩm');
    print('2.Sửa và xóa sản phẩm trong giỏ hàng');
    print('3.Hiển thị danh sách sản phẩm trong giỏ hàng');
    print('4.Tính tổng tiền hóa đơn');
    print('5.Thoát');
    print('________________________________');
    String? choice = stdin.readLineSync()!;
    if (choice.isEmpty) {
      print('Không được để trống lựa chọn');
      return;
    }

    switch (choice) {
      case '1':
        addProduct();
        break;
      case '2':
        print('Hãy chọn chức chức năng');
        print('1.Xóa sản phẩm');
        print('2.Sửa sản phẩm');
        String? subChoice = stdin.readLineSync()!;
        if (subChoice.isEmpty) {
          print('Vui lòng chọn chức năng!!!');
        }
        switch (subChoice) {
          case '1':
            removeProduct();
            break;
          case '2':
            editProduct();
            break;
          default:
            print('Lựa chọn không hợp lệ!!!');
            break;
        }
        break;
      case '3':
        showList();
        break;
      case '4':
        getTotal();
        break;
      case '5':
        return;
      default:
        print('Chức năng không hợp lệ!!!');
    }
  }
}
