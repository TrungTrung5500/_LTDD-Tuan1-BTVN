import 'dart:io';
import 'dart:math';

void main() {

  // 1. Tạo danh sách ngẫu nhiên (5 - 100)
  List<int> list = List.generate(10, (_) => Random().nextInt(96) + 5);

  // a. Xuất danh sách
  print('a. Danh sách ngẫu nhiên: $list');

  // b. Tính trung bình cộng số lẻ
  List<int> odds = list.where((n) => n % 2 != 0).toList();
  if (odds.isEmpty) {
    print('b. Danh sách không có số lẻ.');
  } else {
    double avg = odds.reduce((a, b) => a + b) / odds.length;
    print('b. Trung bình cộng số lẻ: ${avg.toStringAsFixed(2)}');
  }

  // c. Kiểm tra đối xứng
  bool isSymmetric = true;
  for (int i = 0; i < list.length ~/ 2; i++) {
    if (list[i] != list[list.length - 1 - i]) {
      isSymmetric = false;
      break;
    }
  }
  print('c. Danh sách có đối xứng không? ${isSymmetric ? "CÓ" : "KHÔNG"}');

  // d. Kiểm tra tăng dần
  bool isSorted = true;
  for (int i = 0; i < list.length - 1; i++) {
    if (list[i] > list[i + 1]) {
      isSorted = false; 
      break;
    }
  }
  print('d. Danh sách có tăng dần không? ${isSorted ? "CÓ" : "KHÔNG"}');

  // e. Tìm phần tử lớn nhất
  int maxVal = list.reduce(max);
  print('e. Phần tử lớn nhất: $maxVal');

  // f. Tìm số chẵn lớn nhất
  List<int> evens = list.where((n) => n % 2 == 0).toList();
  if (evens.isEmpty) {
    print('f. Danh sách không có số chẵn.');
  } else {
    print('f. Số chẵn lớn nhất: ${evens.reduce(max)}');
  }

  // g. Tìm và xóa phần tử nhập vào
  stdout.write('g. Nhập giá trị cần tìm và xóa: ');
  String? input = stdin.readLineSync();
  if (input != null && int.tryParse(input) != null) {
    int val = int.parse(input);
    if (list.contains(val)) {
      list.removeWhere((item) => item == val);
      print('   -> Đã tìm thấy và xóa. Danh sách mới: $list');
    } else {
      print('   -> Không tìm thấy giá trị $val trong danh sách.');
    }
  }
}