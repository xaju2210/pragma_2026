import 'package:app_pragma_prueba/features/cats/domain/repositories/i_respoistory_cat.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:app_pragma_prueba/features/cats/domain/entities/entity_cat.dart';
part 'cat_list_event.dart';
part 'cat_list_state.dart';

class CatListBloc extends Bloc<CatListEvent, CatListState> {
  final IRepositoryCat repository;

  CatListBloc({
    required this.repository,
  }) : super(const CatListState()) {
    on<CatListStarted>(_onStarted);
    on<CatListSearchChanged>(_onSearchChanged);
    on<CatListLoadImageRequested>(_onLoadImageRequested);
  }

  Future<void> _onStarted(
    CatListStarted event,
    Emitter<CatListState> emit,
  ) async {
    emit(state.copyWith(status: CatListStatus.loading));

    final response = await repository.getBreeds();

    if (response.isError()) {
      emit(
        state.copyWith(
          status: CatListStatus.error,
          errorMessage: 'No se pudo cargar la lista de razas',
        ),
      );
      return;
    }

    final cats = response.getSucces() ?? <EntityCat>[];

    if (cats.isEmpty) {
      emit(
        state.copyWith(
          status: CatListStatus.empty,
          allCats: const [],
          filteredCats: const [],
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: CatListStatus.success,
        allCats: cats,
        filteredCats: List<EntityCat>.from(cats),
      ),
    );

    for (final cat in cats) {
      add(CatListLoadImageRequested(cat.id));
    }
  }

  void _onSearchChanged(
    CatListSearchChanged event,
    Emitter<CatListState> emit,
  ) {
    final query = event.query.trim().toLowerCase();

    final filtered = state.allCats.where((e) {
      return e.name.toLowerCase().contains(query);
    }).toList();

    emit(
      state.copyWith(
        query: event.query,
        filteredCats: filtered,
        status: filtered.isEmpty ? CatListStatus.empty : CatListStatus.success,
      ),
    );
  }

  Future<void> _onLoadImageRequested(
    CatListLoadImageRequested event,
    Emitter<CatListState> emit,
  ) async {
    if (state.catImages.containsKey(event.breedId)) return;

    final response = await repository.getBreedImage(event.breedId);

    if (response.isError()) return;

    final imageUrl = response.getSucces() ?? '';

    final updatedImages = Map<String, String>.from(state.catImages);
    updatedImages[event.breedId] = imageUrl;

    emit(state.copyWith(catImages: updatedImages));
  }
}
