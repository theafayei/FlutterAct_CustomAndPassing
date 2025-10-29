import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final List<Map<String, String>> movies = [
    {'title': 'The Conjuring', 'genre': 'Horror'},
    {'title': 'Frozen II', 'genre': 'Animation'},
    {'title': 'Snow White', 'genre': 'Cartoon'},
    {'title': 'Titanic', 'genre': 'Romance'},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Movie App Using Custom Widget and Passing Functions',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: const Color.fromARGB(255, 168, 60, 111),
        ),
        backgroundColor: const Color.fromARGB(255, 255, 183, 207),
        body: MovieList(movies: movies),
      ),
    );
  }
}

class MovieList extends StatelessWidget {
  final List<Map<String, String>> movies;

  const MovieList({super.key, required this.movies});

  void showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: movies.length,
      itemBuilder: (context, index) {
        final movie = movies[index];
        return MovieTile(
          title: movie['title']!,
          genre: movie['genre']!,
          onTileTap: () => showSnackBar(
            context,
            "You're watching ${movie['title']} ---- ${movie['genre']}.",
          ),
          onPlayTap: () =>
              showSnackBar(context, "Playing ${movie['title']} now!"),
        );
      },
    );
  }
}

class MovieTile extends StatelessWidget {
  final String title;
  final String genre;
  final VoidCallback onTileTap;
  final VoidCallback onPlayTap;

  const MovieTile({
    super.key,
    required this.title,
    required this.genre,
    required this.onTileTap,
    required this.onPlayTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        leading: const Icon(Icons.movie),
        title: Text(title),
        subtitle: Text(genre),
        onTap: onTileTap,
        trailing: ElevatedButton(
          onPressed: onPlayTap,
          child: const Text('Play'),
        ),
      ),
    );
  }
}
