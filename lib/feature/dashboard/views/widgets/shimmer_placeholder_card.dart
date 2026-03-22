import 'package:flutter/material.dart';

class ShimmerPlaceholderCard extends StatelessWidget {
  const ShimmerPlaceholderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 70,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              Colors.white.withOpacity(0.06),
              Colors.white.withOpacity(0.12),
              Colors.white.withOpacity(0.06),
            ],
            stops: const [0.0, 0.5, 1.0],
            begin: Alignment(-1.0, -0.3),
            end: Alignment(1.0, 0.3),
          ),
        ),
      ),
    );
  }
}
