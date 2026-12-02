import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/models/current_recipe_data.dart';
// import 'package:flutter_riverpod/legacy.dart';
import 'data/repositories/db_repository.dart';
import 'network/service_interface.dart';
import 'ui/main_screen_state.dart';

final sharedPrefProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError();
});

final bottomNavigationProvider =
    NotifierProvider<MainScreenStateProvider, MainScreenState>(
      () => MainScreenStateProvider(), // 手动写一个工厂函数，返回实例
      // tear-off写法与上面的代码效果相同
      // MainScreenStateProvider.new,
    );

final repositoryProvider = NotifierProvider<DBRepository, CurrentRecipeData>(
  () {
    throw UnimplementedError();
  },
);

final serviceProvider = Provider<ServiceInterface>((ref) {
  throw UnimplementedError();
});
