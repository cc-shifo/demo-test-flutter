import 'package:demo_string/demo_string.dart' as demo_string;
import 'package:characters/characters.dart';

void main(List<String> arguments) {
  const family = '👨‍👩‍👧‍👦';

  print('Hello world: ${family.characters.length}!');   // 1
  print('Hello world: ${family.length}!');   // 11
  print('Hello world: ${family.codeUnits.length}!');   // 11
  print('Hello world: ${family.runes.length}!');   // 7

  // (128104, 8205, 128105, 8205, 128103, 8205, 128102)
  print('Hello world: ${family.runes}!');

  print('I \u2764 Dart\u0021');// ❤
  print('I love \u{1F3AF}');//🎯

  const twoCountries = '🇹🇩🇷🇴';
  print(twoCountries.runes);

  const vote = 'Thumbs up! 👍🏿';
  print(vote.codeUnits.length); // 15
  // There are 15 code units.
  print(vote.runes.length); // 13
  // There are 13 code points.
  print(vote.characters.length); // 12

  /// Challenge 4: In Summary
  ///
  /// What is the value of the constant named `summary`?
  ///
  /// ```
  /// const number = 10;
  /// const multiplier = 5;
  /// final summary = '$number \u00D7 $multiplier = ${number * multiplier}';
  /// ```

  const number = 10;
  const multiplier = 5;
  final summary = '$number \u00D7 $multiplier = ${number * multiplier}';
  print(summary);
  // 10 × 5 = 50
}
