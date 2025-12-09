import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ghibli/movie/card.dart'; // MovieCard widget
import 'package:ghibli/movie/model.dart';
import 'package:ghibli/movie/provider.dart'; // movieRepositoryProvider
import 'package:ghibli/movie/catalog_provider.dart'; // MovieCatalogNotifier.provider

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _AppState();
}

class _AppState extends ConsumerState<MyApp> {
  @override
  void initState() {
    super.initState();
    // Trigger initial load
    ref.read(MovieCatalogNotifier.provider.notifier).fetchAll();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ghibli',
      theme: ThemeData(useMaterial3: true),
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: const Text('Ghibli'),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ref.watch(MovieCatalogNotifier.provider).when(
              // `data` is a List<Movie>
              data: (movies) {
                if (movies.isEmpty) {
                  return const Center(child: Text('No movies found'));
                }

                return GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.62,
                  ),
                  itemCount: movies.length,
                  itemBuilder: (context, index) {
                    final movie = movies[index];
                    return MovieCard(movie: movie);
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Center(
                child: Text(
                  'Error loading movies: $err',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}