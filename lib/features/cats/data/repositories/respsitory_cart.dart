import 'package:app_pragma_prueba/core/api/cat/api_response.dart';
import 'package:app_pragma_prueba/features/cats/domain/entities/entity_cat.dart';
import 'package:app_pragma_prueba/features/cats/data/datasource/datasource_cat_api.dart';
import 'package:app_pragma_prueba/features/cats/domain/repositories/i_respoistory_cat.dart';

class RepositoryCatImpl implements IRepositoryCat {
  final DataSourceCatApi datasource;

  RepositoryCatImpl({
    required this.datasource,
  });

  @override
  Future<ApiResponse<List<EntityCat>>> getBreeds() {
    return datasource.getBreeds();
  }

  @override
  Future<ApiResponse<String>> getBreedImage(String breedId) {
    return datasource.getBreedImage(breedId);
  }
}
