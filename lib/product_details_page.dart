import 'package:flutter/material.dart';

class ProductDetailsPage extends StatefulWidget {
  final Map<String, Object>? products;

  const ProductDetailsPage({super.key, required this.products});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int selectedSizeIndex = 0;
  @override
  Widget build(BuildContext context) {
    final title = widget.products?['title'] as String? ?? 'No Title';
    final imageUrl = widget.products?['imageUrl'] as String? ?? '';
    final price = widget.products?['price'] as int? ?? 0;
    final sizes =
        (widget.products?['size'] as List<int>? ?? [])
            .map((e) => e.toString())
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Details"), centerTitle: true),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Image.asset(imageUrl, height: 300, width: 300, fit: BoxFit.cover),
          const SizedBox(height: 30),
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(167, 149, 212, 1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Text(
                  "₹${price.toString()}",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Available Sizes",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Center(
                  child: SizedBox(
                    height: 50,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: sizes.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: GestureDetector(
                            onTap:
                                () => setState(() {
                                  selectedSizeIndex = index;
                                }),
                            child: Chip(
                              backgroundColor:
                                  selectedSizeIndex == index
                                      ? Theme.of(context)
                                          .colorScheme
                                          .primary //
                                      : Color.fromRGBO(225, 222, 249, 1),
                              label: Text(sizes[index]),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text(
                    "Add to Cart",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
