import 'dart:async';

import 'package:chopper/chopper.dart';

import '../data/models/recipe.dart';
import 'model_response.dart';
import 'query_result.dart';
import 'service_interface.dart';
import 'spoonacular_converter.dart';

part 'spoonacular_service.chopper.dart';

// const String apiKey = '<Add Your Key Here>';
const String apiKey = 'fb4da4123be54eea919851525086d9d9';
const String apiUrl = 'https://api.spoonacular.com/';

@ChopperApi()
abstract class SpoonacularService extends ChopperService
    implements ServiceInterface {
  /// Get the details of a specific recipe
  @override
  @Get(path: 'recipes/{id}/information?includeNutrition=false')
  Future<RecipeDetailsResponse> queryRecipe(@Path('id') String id);

  /// Get a list of recipes that match the query string
  @override
  @Get(path: 'recipes/complexSearch')
  Future<RecipeResponse> queryRecipes(
    @Query('query') String query,
    @Query('offset') int offset,
    @Query('number') int number,
  );

  static SpoonacularService create() {
    final client = ChopperClient(
      baseUrl: Uri.parse(apiUrl),
      interceptors: [
        AddApiKeyInterceptor(),
        HttpLoggingInterceptor(level: Level.body),
      ],
      converter: SpoonacularConverter(),
      errorConverter: const JsonConverter(),
      services: [_$SpoonacularService()],
    );
    return _$SpoonacularService(client);
  }
}

/// Add the ApiKey to the list of parameters
Request _addQuery(Request req) {
  final params = Map<String, dynamic>.from(req.parameters);
  params['apiKey'] = apiKey;

  return req.copyWith(parameters: params);
}

class AddApiKeyInterceptor implements Interceptor {
  @override
  FutureOr<Response<BodyType>> intercept<BodyType>(Chain<BodyType> chain) {
    // TODO: implement intercept
    // throw UnimplementedError();
    final params = Map<String, dynamic>.from(chain.request.parameters);
    params['apiKey'] = apiKey;
    final request = chain.request.copyWith(parameters: params);
    return chain.proceed(request);
  }
}
