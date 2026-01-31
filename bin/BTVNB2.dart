import 'dart:io';
import 'dart:math';

void main() {

  // a. Nhập và xuất chuỗi
  stdout.write('a. Mời bạn nhập vào một chuỗi: ');
  String input = stdin.readLineSync() ?? ""; 
  print('   -> Chuỗi bạn vừa nhập: "$input"');

  // b. Đếm số nguyên âm
  int countVowels = 0;
  String vowels = "ueoaiUEOAI"; 
  
  for (int i = 0; i < input.length; i++) {
    if (vowels.contains(input[i])) {
      countVowels++;
    }
  }
  print('b. Số lượng nguyên âm trong chuỗi: $countVowels');

  // c. Đếm số từ
  input = input.trim(); 
  if (input.isEmpty) {
    print('c. Chuỗi rỗng, có 0 từ.');
  } else {
    List<String> words = input.split(RegExp(r'\s+'));
    print('c. Số lượng từ trong chuỗi: ${words.length}');

    // e. Đảo ngược từ 
    String reversedWords = words.reversed.join(' ');
    print('e. Chuỗi đảo ngược các từ: "$reversedWords"');
  }

  // d. Kiểm tra đối xứng
  String reversedInput = input.split('').reversed.join('');
  
  if (input.toLowerCase() == reversedInput.toLowerCase() && input.isNotEmpty) {
    print('d. Chuỗi này LÀ chuỗi đối xứng.');
  } else {
    print('d. Chuỗi này KHÔNG phải chuỗi đối xứng.');
  }
}