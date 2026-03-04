import 'package:flutter/material.dart';
import '../data/dummy_movies.dart';
import '../widgets/movie_card.dart';
import 'detail_page.dart';

class WatchlistPage extends StatefulWidget {
  const WatchlistPage({super.key});

  @override
  State<WatchlistPage> createState() => _WatchlistPageState();
}

class _WatchlistPageState extends State<WatchlistPage> {
  @override
  Widget build(BuildContext context) {
    final watchlist = dummyMovies
        .where((movie) => movie.isInWatchlist)
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFF14181C),
      appBar: AppBar(
        title: const Text(
          "Watchlist",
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
      body: watchlist.isEmpty
          ? const Center(
              child: Text(
                "Your watchlist is empty.",
                style: TextStyle(color: Colors.white54),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: watchlist.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 16,
                childAspectRatio: 2 / 3,
              ),
              itemBuilder: (context, index) {
                final movie = watchlist[index];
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
