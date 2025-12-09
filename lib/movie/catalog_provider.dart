import 'package:ghibli/movie/model.dart';
import 'package:ghibli/movie/provider.dart';
import 'package:ghibli/movie/repository.dart';
import 'package:riverpod/riverpod.dart';

// notifier class
class MovieCatalogNotifier extends StateNotifier<AsyncValue<List<Movie>>> {
  static final provider = StateNotifierProvider<MovieCatalogNotifier, AsyncValue<List<Movie>>>(
    (ref) => MovieCatalogNotifier(const AsyncValue.loading(), movieRepository: ref.read(movieRepositoryProvider)),
  );

  final MovieRepository movieRepository;
  MovieCatalogNotifier(super.state, {required this.movieRepository});

  Future<void> fetchAll() async {
    state = const AsyncValue.loading();
    try {
      final movies = await movieRepository.fetchAll();
      state = AsyncValue.data(movies);
    } catch (err, st) {
      state = AsyncValue.error(err, st);
    }
  }
}