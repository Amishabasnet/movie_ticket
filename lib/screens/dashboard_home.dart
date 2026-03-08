import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_ticket/screens/movie_detail_screen.dart';
import 'package:movie_ticket/screens/sensor_status_screen.dart';
import 'package:movie_ticket/services/sensor_service.dart';
import 'dart:math';

class DashboardHome extends ConsumerWidget {
  const DashboardHome({super.key});

  static const List<Map<String, String>> nowShowing = [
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
    {
      'title': 'Man Binako Dhan',
      'image': 'assets/images/manbinakodhan.jpg',
      'language': 'Nepali',
      'duration': '2h 5m',
      'description':
          'A heartfelt Nepali story about relationships, struggle and growth.',
    },
    {
      'title': 'The Running Man',
      'image': 'assets/images/runningman.jpg',
      'language': 'English',
      'duration': '2h 0m',
      'description':
          'A high-stakes action movie where survival becomes entertainment.',
    },
    {
      'title': 'Wicked: For Good',
      'image': 'assets/images/wicked.jpg',
      'language': 'English',
      'duration': '1h 55m',
      'description':
          'A musical fantasy journey exploring friendship, destiny and magic.',
    },
  ];

  static const List<Map<String, String>> comingSoon = [
    {
      'title': 'Avengers: Secret Wars',
      'image': 'assets/images/avengers.jpg',
      'language': 'English',
      'duration': '2h 30m',
      'description':
          'Marvel heroes unite in a multiverse-level war with massive consequences.',
    },
    {
      'title': 'Joker: Folie à Deux',
      'image': 'assets/images/joker.jpg',
      'language': 'English',
      'duration': '2h 5m',
      'description':
          'A dark psychological story continuing Joker’s chaotic path.',
    },
    {
      'title': 'Dune: Part Three',
      'image': 'assets/images/dune3.jpeg',
      'language': 'English',
      'duration': '2h 35m',
      'description':
          'Epic sci-fi saga continues with power, prophecy, and war on Arrakis.',
    },
    {
      'title': 'Pushpa 3: The Rampage',
      'image': 'assets/images/pushpa3.jpeg',
      'language': 'Hindi',
      'duration': '2h 45m',
      'description':
          'The rise of Pushpa Raj continues in this high-octane action sequel.',
    },
    {
      'title': 'Kabaddi 5',
      'image': 'assets/images/kabadi5.jpeg',
      'language': 'Nepali',
      'duration': '2h 15m',
      'description':
          'The beloved Nepali franchise returns with more comedy and social drama.',
    },
  ];

  void _openMovieDetail(
    BuildContext context,
    Map<String, String> movie, {
    bool isComingSoon = false,
  }) {
    if (isComingSoon) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Coming Soon'),
          content: Text('${movie['title']} will be available soon!'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => MovieDetailScreen(movie: movie)),
      );
    }
  }

  void _showRandomRecommendation(BuildContext context) {
    final random = Random();
    final movie = nowShowing[random.nextInt(nowShowing.length)];
    
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Shake detected! Recommended: ${movie['title']}'),
        action: SnackBarAction(
          label: 'VIEW',
          onPressed: () => _openMovieDetail(context, movie),
        ),
        duration: const Duration(seconds: 4),
        backgroundColor: const Color(0xFF003366),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sensorState = ref.watch(sensorProvider);
    
    // Detect shake and show recommendation
    if (sensorState.isShaking) {
      // Use addPostFrameCallback to avoid showing snackbar during build
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showRandomRecommendation(context);
      });
    }

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: sensorState.lux < 50 ? Colors.grey[900] : Colors.white,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          centerTitle: true,
          title: const Text(
            'Booko',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          backgroundColor: const Color(0xFF003366),
          actions: [
            IconButton(
              icon: Icon(
                sensorState.lux < 50 ? Icons.light_mode : Icons.sensors,
                color: Colors.white,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SensorStatusScreen()),
                );
              },
            ),
          ],
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            tabs: [
              Tab(text: 'NOW SHOWING'),
              Tab(text: 'COMING SOON'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            buildMovieGrid(context, nowShowing, isComingSoon: false, isDarkMode: sensorState.lux < 50),
            buildMovieGrid(context, comingSoon, isComingSoon: true, isDarkMode: sensorState.lux < 50),
          ],
        ),
      ),
    );
  }

  Widget buildMovieGrid(
    BuildContext context,
    List<Map<String, String>> movies, {
    bool isComingSoon = false,
    bool isDarkMode = false,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: GridView.builder(
        itemCount: movies.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.65,
        ),
        itemBuilder: (context, index) {
          final movie = movies[index];

          return Card(
            elevation: 4,
            color: isDarkMode ? Colors.grey[850] : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () =>
                  _openMovieDetail(context, movie, isComingSoon: isComingSoon),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Image.asset(
                      movie['image']!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: isDarkMode ? Colors.grey[700] : Colors.grey[300],
                          child: Icon(
                            Icons.movie,
                            size: 50,
                            color: isDarkMode ? Colors.grey[400] : Colors.grey,
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          movie['title']!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: isDarkMode ? Colors.white : Colors.black,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${movie['language']} | ${movie['duration']}',
                          style: TextStyle(
                            fontSize: 11,
                            color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

