part of 'cat_list_bloc.dart';

abstract class CatListEvent extends Equatable {
  const CatListEvent();

  @override
  List<Object?> get props => [];
}

class CatListStarted extends CatListEvent {
  const CatListStarted();
}

class CatListSearchChanged extends CatListEvent {
  final String query;

  const CatListSearchChanged(this.query);

  @override
  List<Object?> get props => [query];
}

class CatListLoadImageRequested extends CatListEvent {
  final String breedId;

  const CatListLoadImageRequested(this.breedId);

  @override
  List<Object?> get props => [breedId];
}
