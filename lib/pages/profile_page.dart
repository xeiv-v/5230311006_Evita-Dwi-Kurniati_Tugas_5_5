import 'package:flutter/material.dart';
import '../data/dummy_movies.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Menghitung jumlah film secara dinamis
    final watchedCount = dummyMovies.where((movie) => movie.isWatched).length;
    final watchlistCount = dummyMovies
        .where((movie) => movie.isInWatchlist)
        .length;

    return Scaffold(
      backgroundColor: const Color(0xFF14181C),
      appBar: AppBar(
        title: const Text(
          "PROFILE",
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
            letterSpacing: 2.0,
          ),
        ),
        backgroundColor: const Color(0xFF14181C),
        centerTitle: true,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),

            const CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFF1C2228),
              // Foto profil kucing sesuai nama El Gato
              backgroundImage: NetworkImage(
                "https://i.redd.it/kg82lbnu0ste1.png",
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "El Gato",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "Jakarta, Indonesia",
              style: TextStyle(fontSize: 13, color: Colors.white38),
            ),

            const SizedBox(height: 40),

            // --- STATS BAR ---
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.symmetric(vertical: 24),
              decoration: BoxDecoration(
                color: const Color(0xFF1C2228),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStatColumn("$watchedCount", "FILMS"),
                  _buildDivider(),
                  _buildStatColumn("12", "THIS YEAR"),
                  _buildDivider(),
                  _buildStatColumn("$watchlistCount", "WATCHLIST"),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // --- MENU AKSI ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildProfileMenu(Icons.settings_outlined, "Settings"),
                  _buildProfileMenu(Icons.info_outline, "About MovieMates"),
                  const SizedBox(height: 30),

                  // Tombol Logout
                  SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: const BorderSide(
                            color: Colors.redAccent,
                            width: 0.5,
                          ),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        "LOG OUT",
                        style: TextStyle(
                          color: Colors.redAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 9,
            color: Color(0xFF00E054),
            fontWeight: FontWeight.w800,
            letterSpacing: 1.0,
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(height: 25, width: 1, color: Colors.white10);
  }

  Widget _buildProfileMenu(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1C2228).withOpacity(0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.white70, size: 20),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: Colors.white24,
          size: 18,
        ),
        onTap: () {},
      ),
    );
  }
}
