import 'package:interfaces/interfaces.dart' as interfaces;
import 'package:interfaces/Bottle.dart' as bots;
import 'package:interfaces/DataStorage.dart' as ds;


void main(List<String> arguments) {
  print('Hello world: ${interfaces.calculate()}!');

  // final repository = DataRepository();
  // final DataRepository repository = FakeWebServer();
  // final temperature = repository.fetchTemperature('Berlin');

  final repository = DataRepository();
  final temperature = repository.fetchTemperature('Manila');
  print(temperature);

  final someClass = SomeClass();
  print(someClass.myField);
  someClass.myMethod();
  challenge1();
  challenge2();
}



abstract class DataRepository {
  factory DataRepository() => FakeWebServer();
  double? fetchTemperature(String city);
}

class FakeWebServer implements DataRepository {
  @override
  double? fetchTemperature(String city) {
    return 42.0;
  }
}

class AnotherClass {
  int myField = 42;
  void myMethod() => print(myField);
}

// class SomeClass extends AnotherClass {}
class SomeClass implements AnotherClass {
  @override
  int myField = 0;

  @override
  void myMethod() => print('Hello');
}

/// Challenge 1: Fizzy Bottles
///
/// 1. Create an interface called `Bottle` and add a method to it
///    called `open`.
/// 2. Create a concrete class called `SodaBottle` that implements
///    `Bottle` and prints "Fizz fizz" when `open` is called.
/// 3. Add a factory constructor to `Bottle` that returns a `SodaBottle`
///    instance.
/// 4. Instantiate `SodaBottle` by using the `Bottle` factory constructor
///    and call `open` on the object.
void challenge1() {
  final bottle = bots.Bottle();
  bottle.open();
}

/// Challenge 2: Fake notes
///
/// Design an interface to sit between the business logic of your
/// note-taking app and a SQL database. After that, implement a fake
/// database class that will return mock data.
void challenge2() {
  final database = ds.DataStorage();
  final note = database.findNote(42);
  final allNotes = database.allNotes();
  database.saveNote('Water the flowers.');
  print(note);
  print(allNotes);
}