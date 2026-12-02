import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'data/repositories/memory_repository.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'mock_service/mock_service.dart';
import 'network/query_result.dart';
import 'network/service_interface.dart';
import 'network/model_response.dart';

final sharedPrefProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError();
});

//
final repositoryProvider = ChangeNotifierProvider<MemoryRepository>((ref) {
  return MemoryRepository();
});

final serviceProvider = Provider<ServiceInterface>((ref) {
  throw UnimplementedError();
  // return MockService();
});
