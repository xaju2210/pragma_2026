part of 'cat_list_bloc.dart';

enum CatListStatus {
  initial,
  loading,
  success,
  empty,
  error,
}

class CatListState extends Equatable {
  final CatListStatus status;
  final List<EntityCat> allCats;
  final List<EntityCat> filteredCats;
  final Map<String, String> catImages;
  final String query;
  final String? errorMessage;

  const CatListState({
    this.status = CatListStatus.initial,
    this.allCats = const [],
    this.filteredCats = const [],
    this.catImages = const {},
    this.query = '',
    this.errorMessage,
  });

  CatListState copyWith({
    CatListStatus? status,
    List<EntityCat>? allCats,
    List<EntityCat>? filteredCats,
    Map<String, String>? catImages,
    String? query,
    String? errorMessage,
  }) {
    return CatListState(
      status: status ?? this.status,
      allCats: allCats ?? this.allCats,
      filteredCats: filteredCats ?? this.filteredCats,
      catImages: catImages ?? this.catImages,
      query: query ?? this.query,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        allCats,
        filteredCats,
        catImages,
        query,
        errorMessage,
      ];
}
