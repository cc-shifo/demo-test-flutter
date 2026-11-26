import 'package:democoncurrency/democoncurrency.dart' as democoncurrency;
import 'challenge.dart' as challenge;
import 'final.dart' as fi;

void main(List<String> arguments) {
  print('Hello world: ${democoncurrency.calculate()}!');
  challenge.challenge1();
  // testFinal();
}

void testFinal() {
  fi.synchronousCode();
  fi.addingTaskToEventQueue();
  fi.addingTaskToMicrotaskQueue();
  fi.runningSynchronousCodeAfterEventQueueTask();
  fi.delayingTasks();
}
