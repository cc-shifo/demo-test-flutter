import 'package:demofutures/demofutures.dart' as demofutures;
import 'challenge.dart' as chl;
import 'final.dart' as fi;

void main(List<String> arguments) {
  print('Hello world: ${demofutures.calculate()}!');
  testChl();
  print('Hello world: testFinal!');
  testFinal ();
  print('Hello world: exit main!');
}

Future<void> testChl() async {
  await chl.exercise();
  await chl.challenge1();
  await chl.challenge2();
  await chl.challenge3();
}
Future<void> testFinal () async {
  await fi.futureType();
  await fi.usingCallbacks();
  await fi.usingAsyncAwait();
  await fi.usingAsyncAwaitWithErrorHandling();
  await fi.asynchronousNetworkRequest();
  await fi.creatingFutureFromScratch();
}
