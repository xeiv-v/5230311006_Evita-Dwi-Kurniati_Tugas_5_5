import 'package:flutter/material.dart';
import '../data/dummy_movies.dart';
import '../widgets/movie_card.dart';
import 'detail_page.dart';

class DiaryPage extends StatefulWidget {
  const DiaryPage({super.key});

  @override
  State<DiaryPage> createState() => _DiaryPageState();
}

class _DiaryPageState extends State<DiaryPage> {
  @override
  Widget build(BuildContext context) {
    final watched = dummyMovies.where((movie) => movie.isWatched).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF14181C),
      appBar: AppBar(
        title: const Text(
          "Diary",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF14181C),
        centerTitle: true,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      body: watched.isEmpty
          ? const Center(
              child: Text(
                "You haven't logged any films.",
                style: TextStyle(color: Colors.white54),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: watched.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 16,
                childAspectRatio: 2 / 3,
              ),
              itemBuilder: (context, index) {
                final movie = watched[index];
                return MovieCard(
                  movie: movie,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailPage(movie: movie),
                      ),
                    );
                    setState(() {});
                  },
                );
              },
            ),
    );
  }
}
