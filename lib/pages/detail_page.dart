import 'package:flutter/material.dart';
import '../models/movie.dart';

class DetailPage extends StatefulWidget {
  final Movie movie;
  const DetailPage({super.key, required this.movie});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14181C),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- HEADER POSTER ---
            Stack(
              children: [
                Image.network(
                  widget.movie.imageUrl,
                  height: 450,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Container(
                  height: 450,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.transparent, Color(0xFF14181C)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                Positioned(
                  top: 40,
                  left: 10,
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 28,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- JUDUL & INFO ---
                  Text(
                    widget.movie.title,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        "${widget.movie.year}",
                        style: const TextStyle(color: Colors.white54),
                      ),
                      const Text(
                        "  •  ",
                        style: TextStyle(color: Colors.white24),
                      ),
                      Text(
                        "Dir. ${widget.movie.director}",
                        style: const TextStyle(color: Colors.white54),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.star,
                        color: Color(0xFF00E054),
                        size: 18,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "${widget.movie.rating}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // --- SINOPSIS ---
                  const Text(
                    "SYNOPSIS",
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.movie.description,
                    style: const TextStyle(
                      color: Colors.white70,
                      height: 1.5,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // --- SECTION CAST (Pemain) - SUDAH DIPERBAIKI AGAR SEJAJAR ---
                  const Text(
                    "CAST",
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 130, // Ditambah agar nama 2 baris tidak terpotong
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: widget.movie.cast.length,
                      itemBuilder: (context, index) {
                        final actor = widget.movie.cast[index];
                        return Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                radius: 32,
                                backgroundColor: const Color(0xFF1C2228),
                                backgroundImage: NetworkImage(actor['image']!),
                              ),
                              const SizedBox(height: 8),
                              // Dibungkus SizedBox dengan lebar tetap agar sejajar
                              SizedBox(
                                width: 85,
                                child: Text(
                                  actor['name']!,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 11,
                                    height: 1.2,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 20),
                  const Divider(color: Colors.white10),
                  const SizedBox(height: 20),

                  // --- SECTION REVIEWS (Tampilan Reviewers) ---
                  const Text(
                    "REVIEWS",
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),

                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: widget.movie.reviews.length,
                    itemBuilder: (context, index) {
                      final review = widget.movie.reviews[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1C2228),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: const Color(0xFF00E054),
                              child: Text(
                                review['name']![0],
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    review['name']!,
                                    style: const TextStyle(
                                      color: Color(0xFF00E054),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    review['comment']!,
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 13,
                                      height: 1.4,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
      // --- FLOATING ACTION BUTTONS ---
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: FloatingActionButton.extended(
                heroTag: "watch",
                backgroundColor: widget.movie.isWatched
                    ? Colors.blueGrey
                    : const Color(0xFF00E054),
                onPressed: () {
                  setState(
                    () => widget.movie.isWatched = !widget.movie.isWatched,
                  );
                },
                label: Text(
                  widget.movie.isWatched ? "WATCHED" : "LOG AS WATCHED",
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                icon: const Icon(Icons.check, color: Colors.black),
              ),
            ),
            const SizedBox(width: 10),
            FloatingActionButton(
              heroTag: "bookmark",
              backgroundColor: const Color(0xFF1C2228),
              onPressed: () {
                setState(
                  () =>
                      widget.movie.isInWatchlist = !widget.movie.isInWatchlist,
                );
              },
              child: Icon(
                widget.movie.isInWatchlist
                    ? Icons.bookmark
                    : Icons.bookmark_border,
                color: const Color(0xFF00E054),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
