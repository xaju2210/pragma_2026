import 'package:app_pragma_prueba/core/api/cat/api.dart';
import 'package:app_pragma_prueba/core/api/cat/api_response.dart';
import 'package:app_pragma_prueba/features/cats/data/models/model_cat.dart';
import 'package:app_pragma_prueba/features/cats/domain/entities/entity_cat.dart';

class DataSourceCatApi {
  Future<ApiResponse<List<EntityCat>>> getBreeds() async {
    final dio = await Api.dio();

    final response = await dio.get('breeds');

    final result = ApiResponse.handler(
      response.data,
      (json) => List.generate(
        json.length,
        (index) => ModelCat.fromMap(json[index]),
      ),
    );

    return result;
  }

  Future<ApiResponse<String>> getBreedImage(String breedId) async {
    final dio = await Api.dio(
      authorization: ApiEnumTypeAuthentication.header,
    );

    final response = await dio.get(
      'images/search',
      queryParameters: {
        'breed_ids': breedId,
      },
    );

    final result = ApiResponse.handler(
      response.data,
      (json) => json.isEmpty ? '' : (json[0]['url'] as String? ?? ''),
    );

    return result;
  }
}
