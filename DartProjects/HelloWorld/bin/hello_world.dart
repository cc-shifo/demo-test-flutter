import 'package:hello_world/hello_world.dart' as hello_world;

void main(List<String> arguments) {
  const x = 46;
  const y = 10;
  const answer1 = (x * 100) + y;
  const answer2 = (x * 100) + (y * 100);
  const answer3 = (x * 100) + (y / 10);
  print('Hello world: $answer3, ${hello_world.calculate()}!');
}
