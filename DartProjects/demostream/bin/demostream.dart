import 'package:demostream/demostream.dart' as demostream;
import 'challenge.dart' as chl;
import 'final.dart' as fi;

void main(List<String> arguments) {
  print('Hello world: ${demostream.calculate()}!');

  print('Hello world: challenge!');
  chl.testMain();
  print('Hello world: final!');
  fi.testMain();
}
