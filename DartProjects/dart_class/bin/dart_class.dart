import 'package:dart_class/dart_class.dart' as dart_class;

void main(List<String> arguments) {
  print('Hello world: ${dart_class.calculate()}!');
  challenge1();
  gettersPassword();
}

void gettersPassword() {
  final myPassword = Password();
  final text = myPassword.plainText;
  print(text);
  print('obfuscated is: ${myPassword.obfuscated}');

  // myPassword.plainText = '123456';
}

class Password {
  String _plainText = 'pass123';

  String get plainText => _plainText;

  set plainText(String text) {
    if (text.length < 6) {
      print('Passwords must have 6 or more characters!');
      return;
    }
    _plainText = text;
  }

  String get obfuscated {
    final length = _plainText.length;
    return '*' * length;
  }
}

/// Challenge 1: Rectangles
///
/// - Create a class named `Rectangle` with properties for `_width` and
///   `_height`.
/// - Add getters named `width` and `height`.
/// - Add setters for these properties that ensure you can't give negative
///   values.
/// - Add a getter for a calculated property named `area` that returns the area
///   of the rectangle.
void challenge1() {
  final rectangle = Rectangle()
    ..width = 2.3
    ..height = 4.0;
  print('width: ${rectangle.width}');
  print('height: ${rectangle.height}');
  print('area: ${rectangle.area}');
}

class Rectangle {
  double _width = 0;
  double _height = 0;

  double get width => _width;
  set width(double value) {
    if (value < 0) {
      print('width must be positive!');
    } else {
      _width = value;
    }
  }

  double get height => _height;
  set height(double value) {
    if (value < 0) {
      print('height must be positive!');
    } else {
      _height = value;
    }
  }

  double get area => _width * _height;
}
