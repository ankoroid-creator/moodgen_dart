import 'dart:io';
import 'dart:math';
import 'package:characters/characters.dart';

// Перечисление с привязанными полями и Unicode-литералами
enum Mood {
  excited('\u{1F60E}', 'взволнованный', 9),
  happy('\u{1F600}', 'счастливый', 8),
  calm('\u{1F60C}', 'спокойный', 5),
  sad('\u{1F622}', 'грустный', 3),
  angry('\u{1F621}', 'злой', 7);

  final String emoji;
  final String description;
  final int energy;

  const Mood(this.emoji, this.description, this.energy);
}

void main() {
  
  stdout.write('Введите ваше имя: ');
  final name = stdin.readLineSync()?.trim() ?? 'Гость';

  print('\nГенерируем случайное настроение...');
  final random = Random();
  final mood = Mood.values[random.nextInt(Mood.values.length)];

  print('Привет, $name! Твое настроение: ${mood.emoji} ${mood.description} (энергия: ${mood.energy}/10)');

  final emojiCodePoint = mood.emoji.runes.first;
  final emojiHex = emojiCodePoint.toRadixString(16).toUpperCase().padLeft(4, '0');
  print('\nЮникод вашего эмодзи: U+$emojiHex');

  stdout.write('\nХотите просмотреть сложные эмодзи? (/нет): ');
  final wantAnalyze = stdin.readLineSync()?.trim().toLowerCase() ?? 'нет';

  if (wantAnalyze != 'нет' && wantAnalyze.isNotEmpty) {
    stdout.write('Введите комбинацию эмодзи: ');
    final input = stdin.readLineSync()?.trim() ?? '';

    // Длина в 16-битных единицах (UTF-16 code units)
    final utf16Length = input.length;
    // Количество кодовых точек (Unicode code points)
    final codePointsCount = input.runes.length;
    // Количество реальных символов (Grapheme clusters) через пакет characters
    final graphemesCount = input.characters.length;

    print('\nАнализ строки "$input":');
    print('- 16-битных единиц: $utf16Length');
    print('- Кодовых точек: $codePointsCount');
    print('- Реальных символов: $graphemesCount');

    print('\nПодробный вывод юникода:');
    int index = 1;
    for (final cp in input.runes) {
      final hex = cp.toRadixString(16).toUpperCase().padLeft(4, '0');
      final char = String.fromCharCodes([cp]);
      print('Символ $index: $char → U+$hex');
      index++;
    }
  }

  print('\nСпасибо, приходите снова!');
}