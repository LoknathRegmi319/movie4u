import 'package:flutter/material.dart';

class CustomRatingBar extends StatelessWidget {
  final double rating;
  final double size;

  const CustomRatingBar({super.key, required this.rating, this.size = 16});

  @override
  Widget build(BuildContext context) {
    final stars = rating / 2;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        if (i < stars.floor()) {
          return Icon(Icons.star, color: Colors.amber, size: size);
        } else if (i < stars) {
          return Icon(Icons.star_half, color: Colors.amber, size: size);
        } else {
          return Icon(Icons.star_border, color: Colors.grey, size: size);
        }
      }),
    );
  }
}
