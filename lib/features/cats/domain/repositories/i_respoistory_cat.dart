import 'package:app_pragma_prueba/core/api/cat/api_response.dart';
import 'package:app_pragma_prueba/features/cats/domain/entities/entity_cat.dart';

abstract class IRepositoryCat {
  Future<ApiResponse<List<EntityCat>>> getBreeds();
  Future<ApiResponse<String>> getBreedImage(String breedId);
}
