import 'package:flutter/material.dart';
import 'package:shop_app_flutter/global_variables.dart';
import 'package:shop_app_flutter/home_page.dart';

class ProductCard extends StatelessWidget {
  final String title;
  final double prize;
  final String image;
  final Color backgroundcolor;
  const ProductCard({
    super.key,
    required this.title,
    required this.prize,
    required this.image,
    required this.backgroundcolor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: backgroundcolor,
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            Text('\₹$prize', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 10),
            Center(child: Image(image: AssetImage(image), height: 350)),
          ],
        ),
      ),
    );
  }
}
