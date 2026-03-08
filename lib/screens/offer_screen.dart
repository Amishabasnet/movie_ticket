import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Offer {
  final String title;
  final String description;
  final IconData icon;
  final String discount;

  Offer({
    required this.title,
    required this.description,
    required this.icon,
    required this.discount,
  });
}

final offersProvider = Provider<List<Offer>>((ref) {
  return [
    Offer(
      title: "50% Off on Movies",
      description: "Get 50% discount on all movie tickets this weekend!",
      icon: Icons.movie,
      discount: "50% OFF",
    ),
    Offer(
      title: "Buy 1 Get 1 Free",
      description: "On selected snacks and drinks at our cinema.",
      icon: Icons.local_drink,
      discount: "B1G1",
    ),
    Offer(
      title: "Student Special",
      description: "Students get 30% off on weekdays.",
      icon: Icons.school,
      discount: "30% OFF",
    ),
  ];
});

class OfferScreen extends ConsumerWidget {
  const OfferScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final offers = ref.watch(offersProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F6),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              color: const Color(0xFF1F2140),
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: const Center(
                child: Text(
                  "Booko",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            Container(
              width: double.infinity,
              color: const Color(0xFFE3E3E3),
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: const Center(
                child: Text(
                  "OFFERS",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: offers.length,
                itemBuilder: (context, index) {
                  final offer = offers[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: const Color(0xFFD6E6F8),
                          child: Icon(
                            offer.icon,
                            size: 30,
                            color: const Color(0xFF003366),
                          ),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                offer.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                offer.description,
                                style: const TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ),

                        ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "Offer '${offer.title}' claimed!",
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF003366),
                          ),
                          child: Text(offer.discount),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
