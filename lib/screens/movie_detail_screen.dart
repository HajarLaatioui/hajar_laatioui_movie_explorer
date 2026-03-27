import 'package:flutter/material.dart';
import '../models/movie.dart';
import 'package:provider/provider.dart';
import '../providers/favorite_provider.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;

  const MovieDetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.network(
              'https://image.tmdb.org/t/p/w500${movie.poster}',
              width: 220,
              height: 300,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text('Year: ${movie.year}'),
                  const SizedBox(height: 6),
                  Text('Rating: ${movie.rating}'),
                  const SizedBox(height: 15),
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(movie.description),
                  const SizedBox(height: 20),
                  Center(
                    child: Consumer<FavoritesProvider>(
                      //mafhamtch hadi
                      builder: (context, favoritesProvider, child) {
                        final isFavorite =
                            favoritesProvider.isFavorite(movie);

                        return ElevatedButton(
                          onPressed: () {
                            favoritesProvider.toggleFavorite(movie);
                          },
                          child: Text(
                            isFavorite
                                ? 'Remove from Favorites'
                                : 'Add to Favorites',
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}