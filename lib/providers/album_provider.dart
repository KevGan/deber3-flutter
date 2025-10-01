import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/album.dart';

// Lista de álbumes disponibles
final albumsProvider = Provider<List<Album>>((ref) {
  return [
    const Album(
      id: '0',
      image: 'assets/R-13552405-1556384014-4708.jpg',
      title: 'Unknown Memory',
    ),
    const Album(
      id: '1',
      image: 'assets/R-13584404-1640375743-9017.jpg',
      title: 'ARIZONA BABY',
    ),
    const Album(
      id: '2',
      image: 'assets/R-17314741-1612767128-2819.jpg',
      title: 'El Madrileño',
    ),
    const Album(
      id: '3',
      image: 'assets/R-1873013-1727764919-8527.jpg',
      title: 'The Dark Side of the Moon',
    ),
    const Album(
      id: '4',
      image: 'assets/R-26981894-1683313995-3791.jpg',
      title: 'Avida Dollars',
    ),
    const Album(
      id: '5',
      image: 'assets/R-29319328-1703687240-8955.jpg',
      title: 'Supernova',
    ),
    const Album(
      id: '6',
      image: 'assets/R-32581449-1734357732-4710.jpg',
      title: 'A la Espalda del Sol',
    ),
    const Album(
      id: '7',
      image: 'assets/R-34112488-1748616535-7597.jpg',
      title: 'Daisy',
    ),
    const Album(
      id: '8',
      image: 'assets/R-34599475-1753202633-3814.jpg',
      title: 'Dont tap the glass',
    ),
    const Album(
      id: '9',
      image: 'assets/R-5994501-1437175370-4518.jpg',
      title: 'Channel Orange',
    ),
  ];
});

// StateNotifier para manejar los favoritos
class FavoritesNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => <String>{};

  void toggleFavorite(String albumId) {
    if (state.contains(albumId)) {
      state = Set.from(state)..remove(albumId);
    } else {
      state = Set.from(state)..add(albumId);
    }
  }

  bool isFavorite(String albumId) {
    return state.contains(albumId);
  }
}

// Provider para los favoritos
final favoritesProvider = NotifierProvider<FavoritesNotifier, Set<String>>(
  FavoritesNotifier.new,
);

// Provider para obtener solo los álbumes favoritos
final favoriteAlbumsProvider = Provider<List<Album>>((ref) {
  final albums = ref.watch(albumsProvider);
  final favorites = ref.watch(favoritesProvider);

  return albums.where((album) => favorites.contains(album.id)).toList();
});
