import 'package:flutter/material.dart';

class ExploreGrid extends StatelessWidget {
  const ExploreGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> gridItems = [
      {'image': 'assets/wind_turbines.jpg', 'height': 200.0},
      {'image': 'assets/solar_panels.jpg', 'height': 180.0},
      {'image': 'assets/tractor.jpg', 'height': 220.0},
      {'image': 'assets/green_plants.jpg', 'height': 190.0},
      {'image': 'assets/industrial.jpg', 'height': 210.0},
      {'image': 'assets/buildings.jpg', 'height': 195.0},
      {'image': 'assets/butterfly.jpg', 'height': 185.0},
      {'image': 'assets/architecture.jpg', 'height': 205.0},
      {'image': 'assets/machinery.jpg', 'height': 200.0},
      {'image': 'assets/landscape.jpg', 'height': 215.0},
      {'image': 'assets/technology.jpg', 'height': 190.0},
      {'image': 'assets/nature.jpg', 'height': 200.0},
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(4),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
        childAspectRatio: 0.8,
      ),
      itemCount: gridItems.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            // Navigate to detail view
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.grey.shade200,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Placeholder image with gradient
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.blue.shade300,
                          Colors.blue.shade600,
                        ],
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.image,
                        size: 40,
                        color: Colors.white.withOpacity(0.7),
                      ),
                    ),
                  ),
                  // Overlay for visual effect
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.5),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
