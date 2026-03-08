import 'package:flutter/material.dart';
import 'package:movie_ticket/screens/booking_confirmation_screen.dart';
import 'package:movie_ticket/widgets/custom_bottom_nav_bar.dart';

class SeatSelectionScreen extends StatefulWidget {
  final String movieTitle;
  final String showtime;
  final String cinema;

  const SeatSelectionScreen({
    super.key,
    required this.movieTitle,
    required this.showtime,
    required this.cinema,
  });

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  final List<String> _selectedSeats = [];
  final int _seatPrice = 350;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F2F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF001F3F),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          "PICK YOUR SEATS",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          // Screen Indicator
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            margin: const EdgeInsets.symmetric(horizontal: 20),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.red[200],
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Text(
              "SCREEN THIS WAY",
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
          const SizedBox(height: 40),
          
          // Seat Grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 9,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemCount: 90, // A to J rows, 1 to 9 cols
                itemBuilder: (context, index) {
                  String row = String.fromCharCode(65 + (index ~/ 9));
                  String col = (index % 9 + 1).toString();
                  String seatId = "$row$col";
                  bool isSelected = _selectedSeats.contains(seatId);

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          _selectedSeats.remove(seatId);
                        } else {
                          _selectedSeats.add(seatId);
                        }
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.orange[400] : Colors.white,
                        border: Border.all(color: Colors.grey[400]!),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Center(
                        child: Text(
                          seatId,
                          style: TextStyle(
                            fontSize: 10,
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          
          // Legend
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildLegendItem(Colors.orange[400]!, "SELECTED"),
                const SizedBox(width: 20),
                _buildLegendItem(Colors.white, "AVAILABLE", showBorder: true),
                const SizedBox(width: 20),
                _buildLegendItem(Colors.red[800]!, "BOOKED"),
              ],
            ),
          ),
          
          // Bottom Summary Bar
          Container(
            padding: const EdgeInsets.all(20),
            color: const Color(0xFF001F3F),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.info_outline, color: Colors.white),
                Column(
                  children: [
                    Text(
                      _selectedSeats.isEmpty 
                          ? "No seats selected" 
                          : "Your Seats ${_selectedSeats.join(', ')}",
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                    ),
                    Text(
                      "TOTAL ${_selectedSeats.length * _seatPrice} NPR",
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: _selectedSeats.isEmpty ? null : () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text("Confirm Booking"),
                        content: const Text("Are you sure you want to proceed with this booking?"),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("CANCEL"),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context); // Close dialog
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => BookingConfirmationScreen(
                                    movieTitle: widget.movieTitle,
                                    showtime: widget.showtime,
                                    cinema: widget.cinema,
                                    selectedSeats: _selectedSeats,
                                    totalAmount: _selectedSeats.length * _seatPrice,
                                  ),
                                ),
                              );
                            },
                            child: const Text("CONFIRM"),
                          ),
                        ],
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  child: const Text("NEXT", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }

  Widget _buildLegendItem(Color color, String label, {bool showBorder = false}) {
    return Row(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: color,
            border: showBorder ? Border.all(color: Colors.grey) : null,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
