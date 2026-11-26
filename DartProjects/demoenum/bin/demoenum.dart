import 'package:demoenum/demoenum.dart' as demoenum;
import 'package:demoenum/challenge.dart' as ch;
import 'package:demoenum/final.dart' as fi;

void main(List<String> arguments) {
  print('Hello world: ${demoenum.calculate()}!');
  ch.challenge1();
  ch.challenge2();

  print('Hello world: final!');
  fi.reviewingBasics();
  fi.addingConstructorsAndProperties();
  fi.operatorOverloading();
  fi.addingMethods();
  fi.implementingInterfaces();
  fi.addingMixins();
  fi.usingGenerics();
}
