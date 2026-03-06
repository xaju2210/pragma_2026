import 'package:app_pragma_prueba/features/cats/data/datasource/datasource_cat_api.dart';
import 'package:app_pragma_prueba/features/cats/data/repositories/respsitory_cart.dart';
import 'package:app_pragma_prueba/features/cats/presentation/widget/cat_card.dart';
import 'package:app_pragma_prueba/features/cats/presentation/widget/cat_list_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_pragma_prueba/core/constants/const_name_router.dart';
import 'package:app_pragma_prueba/core/service/service_navigation.dart';
import 'package:app_pragma_prueba/shared/theme/app_theme.dart';
import 'package:app_pragma_prueba/shared/widgets/copyright/custom_copyright.dart';

import '../bloc/cat_list_bloc.dart';

class ScreenList extends StatelessWidget {
  const ScreenList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CatListBloc(
        repository: RepositoryCatImpl(
          datasource: DataSourceCatApi(),
        ),
      )..add(const CatListStarted()),
      child: const _ScreenListView(),
    );
  }
}

class _ScreenListView extends StatefulWidget {
  const _ScreenListView();

  @override
  State<_ScreenListView> createState() => _ScreenListViewState();
}

class _ScreenListViewState extends State<_ScreenListView> {
  final TextEditingController ctrlSearch = TextEditingController();
  final int maxIntelligence = 5;

  @override
  void dispose() {
    ctrlSearch.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Catbreeds"),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: ctrlSearch,
                      onChanged: (value) {
                        context
                            .read<CatListBloc>()
                            .add(CatListSearchChanged(value));
                      },
                      decoration: InputDecoration(
                        suffixIcon: InkWell(
                          onTap: () {
                            context.read<CatListBloc>().add(
                                  CatListSearchChanged(ctrlSearch.text),
                                );
                          },
                          child: const Icon(Icons.search),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Expanded(
                child: BlocBuilder<CatListBloc, CatListState>(
                  builder: (context, state) {
                    if (state.status == CatListStatus.loading ||
                        state.status == CatListStatus.initial) {
                      return const CatListShimmer();
                    }

                    if (state.status == CatListStatus.error) {
                      return Center(
                        child: Text(
                          state.errorMessage ?? 'Ocurrió un error',
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(color: Colors.red),
                          textAlign: TextAlign.center,
                        ),
                      );
                    }

                    if (state.filteredCats.isEmpty) {
                      return Center(
                        child: Text(
                          "No hay datos encontrados",
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(color: AppTheme.colorSubtle1),
                          textAlign: TextAlign.center,
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: state.filteredCats.length,
                      itemBuilder: (context, index) {
                        final cat = state.filteredCats[index];

                        return CatCard(
                          cat: cat,
                          imageUrl: state.catImages[cat.id],
                          maxIntelligence: maxIntelligence,
                          onTapDetail: () async {
                            await ServiceNavigation.push(
                              ConstNameRouter.detail,
                              arguments: cat.copyWith(
                                urlPhoto: state.catImages[cat.id],
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              const CustomCopyright(),
            ],
          ),
        ),
      ),
    );
  }
}
