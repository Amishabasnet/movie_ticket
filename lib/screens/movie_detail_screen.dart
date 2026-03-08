import 'package:flutter/material.dart';
import 'package:movie_ticket/widgets/custom_bottom_nav_bar.dart';
import 'seat_selection_screen.dart';

class MovieDetailScreen extends StatefulWidget {
  final Map<String, String> movie;

  const MovieDetailScreen({super.key, required this.movie});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  String selectedDate = "TODAY";
  String selectedCinema = "ALL";
  String selectedLanguage = "ALL";

  final List<Map<String, dynamic>> showtimeData = [
    {
      "cinema": "Bhaktapur",
      "language": "Nepali",
      "times": ["12:00 PM", "6:30 PM"],
    },
    {
      "cinema": "Civil Mall",
      "language": "Nepali",
      "times": ["11:30 AM", "5:45 PM"],
    },
    {
      "cinema": "Labim Mall",
      "language": "Nepali",
      "times": ["2:30 PM", "8:00 PM"],
    },
    {
      "cinema": "Rising Mall",
      "language": "English",
      "times": ["1:15 PM", "7:00 PM"],
    },
    {
      "cinema": "Chhaya Center",
      "language": "English",
      "times": ["3:00 PM", "9:15 PM"],
    },
  ];

  List<Map<String, dynamic>> get filteredShowtimes {
    return showtimeData.where((item) {
      final matchesCinema =
          selectedCinema == "ALL" || item["cinema"] == selectedCinema;
      final matchesLanguage =
          selectedLanguage == "ALL" || item["language"] == selectedLanguage;
      return matchesCinema && matchesLanguage;
    }).toList();
  }

  List<String> get cinemaOptions {
    final cinemas = showtimeData
        .map((e) => e["cinema"].toString())
        .toSet()
        .toList();
    return ["ALL", ...cinemas];
  }

  List<String> get languageOptions {
    final languages = showtimeData
        .map((e) => e["language"].toString())
        .toSet()
        .toList();
    return ["ALL", ...languages];
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: const Color(0xFF001F3F),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            widget.movie["title"] ?? "Movie Details",
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.blue,
            indicatorWeight: 3,
            tabs: [
              Tab(text: "Time Slot"),
              Tab(text: "Movie Details"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildTimeSlotTab(context),
            _buildMovieDetailsTab(context),
          ],
        ),
        bottomNavigationBar: const CustomBottomNavBar(),
      ),
    );
  }

  Widget _buildTimeSlotTab(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              image: DecorationImage(
                image: AssetImage(
                  widget.movie['image'] ?? 'assets/images/logo.png',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Select Date",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _buildDateItem(
                      "TODAY",
                      "23",
                      "NOV",
                      "SAT",
                      isSelected: selectedDate == "TODAY",
                      onTap: () {
                        setState(() {
                          selectedDate = "TODAY";
                        });
                      },
                    ),
                    _buildDateItem(
                      "TOMORROW",
                      "24",
                      "NOV",
                      "MON",
                      isSelected: selectedDate == "TOMORROW",
                      onTap: () {
                        setState(() {
                          selectedDate = "TOMORROW";
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                const Text(
                  "Select Cinemas",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: cinemaOptions.map((cinema) {
                    return _buildSelectableButton(
                      text: cinema,
                      isSelected: selectedCinema == cinema,
                      onTap: () {
                        setState(() {
                          selectedCinema = cinema;
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 25),
                const Text(
                  "Select Language",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: languageOptions.map((language) {
                    return _buildSelectableButton(
                      text: language,
                      isSelected: selectedLanguage == language,
                      onTap: () {
                        setState(() {
                          selectedLanguage = language;
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 25),
                if (filteredShowtimes.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      "No showtimes available for the selected filters.",
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                  )
                else
                  ...filteredShowtimes.map((item) {
                    return _buildCinemaShowtimes(
                      context,
                      "${item["cinema"]} (${item["language"]})",
                      List<String>.from(item["times"]),
                    );
                  }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMovieDetailsTab(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              image: DecorationImage(
                image: AssetImage(
                  widget.movie['image'] ?? 'assets/images/logo.png',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[700],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  _buildDetailRow(Icons.grid_view, "GENRE", value: "DRAMA"),
                  const Divider(color: Colors.grey),
                  _buildDetailRow(
                    Icons.access_time,
                    "DURATION",
                    value:
                        "${widget.movie['duration'] ?? '2 hrs'} | ${widget.movie['language'] ?? 'English'}",
                  ),
                  const Divider(color: Colors.grey),
                  _buildDetailRow(
                    Icons.calendar_today,
                    "RELEASE DATE",
                    value: "2025-10-31",
                  ),
                  const Divider(color: Colors.grey),
                  _buildDetailRow(
                    Icons.person,
                    "DIRECTOR",
                    value: "Deepak Prasad Acharya",
                  ),
                  const Divider(color: Colors.grey),
                  _buildDetailRow(
                    Icons.people,
                    "LEAD CAST",
                    value:
                        "Nir Shah, Madan Krishna Shrestha, Puja Chand Lam, Yamana Shrestha, Keki Adhikari...",
                  ),
                  const Divider(color: Colors.grey),
                  _buildDetailRow(
                    Icons.description,
                    "SYNOPSIS",
                    value:
                        widget.movie['description'] ??
                        "No synopsis available for this movie.",
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateItem(
    String label,
    String day,
    String month,
    String weekday, {
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          ),
          const SizedBox(height: 5),
          Container(
            width: 70,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF0056b3) : Colors.grey[600],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Text(
                  day,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  month,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  weekday,
                  style: const TextStyle(color: Colors.white, fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectableButton({
    required String text,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 42),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF0056b3) : Colors.grey[700],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCinemaShowtimes(
    BuildContext context,
    String cinema,
    List<String> times,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            cinema,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: times.map((time) {
              return GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => SeatSelectionScreen(
                        movieTitle: widget.movie["title"] ?? "Movie",
                        showtime: time,
                        cinema: cinema,
                      ),
                    ),
                  );
                },
                child: Container(
                  constraints: const BoxConstraints(
                    minWidth: 90,
                    minHeight: 42,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0056b3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    time,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String title, {String? value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                if (value != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
