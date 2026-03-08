import 'package:flutter/material.dart';
import 'movie_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> movies = const [
    {
      'title': 'Wicked: For Good',
      'image': 'assets/images/wicked.jpg',
      'language': 'English',
      'duration': '1h 55m',
      'description':
          'A musical fantasy journey exploring friendship, destiny and magic.',
    },
    {
      'title': 'Man Binako Dhan',
      'image': 'assets/images/manbinakodhan.jpg',
      'language': 'Nepali',
      'duration': '2h 5m',
      'description':
          'A heartfelt Nepali story about relationships, struggle and growth.',
    },
    {
      'title': 'Predator: Badlands',
      'image': 'assets/images/predator-badlands.jpg',
      'language': 'English',
      'duration': '1h 45m',
      'description':
          'A new Predator story set in harsh Badlands. Action, survival, and intense hunting.',
    },
    {
      'title': 'Paran',
      'image': 'assets/images/Paran.jpg',
      'language': 'Nepali',
      'duration': '1h 50m',
      'description':
          'A Nepali thriller-drama with suspense and mystery elements.',
    },
  ];

  String searchText = '';

  List<Map<String, String>> get filteredMovies {
    if (searchText.trim().isEmpty) return movies;

    final query = searchText.toLowerCase().trim();

    return movies.where((movie) {
      final title = movie['title']?.toLowerCase() ?? '';
      final language = movie['language']?.toLowerCase() ?? '';
      final duration = movie['duration']?.toLowerCase() ?? '';
      final description = movie['description']?.toLowerCase() ?? '';

      return title.contains(query) ||
          language.contains(query) ||
          duration.contains(query) ||
          description.contains(query);
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = filteredMovies;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 16,
        title: TextField(
          controller: _searchController,
          onChanged: (value) {
            setState(() {
              searchText = value;
            });
          },
          decoration: InputDecoration(
            hintText: "Movie, Genres & Language",
            prefixIcon: const Icon(Icons.search, color: Colors.grey),
            suffixIcon: searchText.isNotEmpty
                ? TextButton(
                    onPressed: () {
                      _searchController.clear();
                      setState(() {
                        searchText = '';
                      });
                    },
                    child: const Text(
                      "Clear",
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : null,
            filled: true,
            fillColor: Colors.grey[100],
            contentPadding: const EdgeInsets.symmetric(horizontal: 20),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: const BorderSide(color: Color(0xFF003366)),
            ),
          ),
        ),
      ),
      body: results.isEmpty
          ? const Center(
              child: Text(
                "No movies found",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: results.length,
              separatorBuilder: (context, index) => const Divider(height: 30),
              itemBuilder: (context, index) {
                final movie = results[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => MovieDetailScreen(movie: movie),
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      Container(
                        width: 70,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            movie['image']!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.grey[300],
                                child: const Icon(
                                  Icons.movie,
                                  size: 32,
                                  color: Colors.grey,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              movie['title']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${movie['language']} | ${movie['duration']}',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 13,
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
    );
  }
}
