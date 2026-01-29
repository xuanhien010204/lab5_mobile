import 'package:flutter/material.dart';

/// Trailer List Widget
/// 
/// Displays a list of trailer titles with play icons.
/// Uses ListView.builder for efficient rendering.
/// 
/// Important: This widget uses shrinkWrap: true and 
/// NeverScrollableScrollPhysics() to work correctly
/// inside a parent scrollable (SingleChildScrollView).
class TrailerList extends StatelessWidget {
  /// List of trailer titles to display
  final List<String> trailers;

  const TrailerList({
    super.key,
    required this.trailers,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Trailers',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 8),
        
        // Trailer List using ListView.builder
        // shrinkWrap: true - Makes ListView take only needed space
        // NeverScrollableScrollPhysics - Disables internal scrolling
        // This prevents scroll conflicts with parent ScrollView
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: trailers.length,
          itemBuilder: (context, index) {
            return ListTile(
              // Play icon for each trailer
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow,
                  color: Colors.black87,
                ),
              ),
              // Trailer title
              title: Text(
                trailers[index],
                style: const TextStyle(fontSize: 14),
              ),
              // Tap handler (would play trailer in real app)
              onTap: () {
                // Show snackbar indicating trailer would play
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Playing: ${trailers[index]}'),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }
}
