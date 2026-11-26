import 'package:iterables/iterables.dart' as iterables;
import 'package:iterables/squares.dart';
import 'package:iterables/challenge.dart' as challenge;

void main(List<String> arguments) {
  print('Hello world: ${iterables.calculate()}!');

  whatsAnIterable();
  operationsOnIterables();
  creatingIterablesUsingGenerators();
  creatingIterablesUsingIterators();

  print('${'*'*8}Hello world: challenge!${'*'*8}');
  challenge.exercise();
  challenge.challenge1();
  challenge.challenge2();
}


void whatsAnIterable() {
  final myList = ['bread', 'cheese', 'milk'];
  print(myList);

  for (final item in myList) {
    print(item);
  }

  final reversedIterable = myList.reversed;
  // 打印出圆括号
  print(reversedIterable);

  final reversedList = reversedIterable.toList();
  // 产生新的列表
  print(reversedList);
}

void operationsOnIterables() {
  // final myIterable = Iterable();
  Iterable<String> myIterable = ['red', 'blue', 'green'];

  final thirdElement = myIterable.elementAt(2);
  print(thirdElement);

  final firstElement = myIterable.first;
  final lastElement = myIterable.last;

  print(firstElement);
  print(lastElement);

  final numberElements = myIterable.length;
  print(numberElements);
}

void creatingIterablesUsingGenerators() {
  final squares = hundredSquares();
  for (int square in squares) {
    print(square);
  }
}

Iterable<int> hundredSquares() sync* {
  for (int i = 1; i <= 100; i++) {
    yield i * i;
  }
}

void creatingIterablesUsingIterators() {
  final squares = HundredSquares();
  for (int square in squares) {
    print(square);
  }
}
