import 'package:flutter/material.dart';

class CommandesPage extends StatelessWidget {
  const CommandesPage({super.key});

  final List<Map<String, String>> products = const [
    {
      "name": "DXN Ganoderma (GL) Capsules",
      "desc": "Pure Ganoderma (Reishi) extract in capsule form for daily use.",
      "price": "\$25.00",
      "image": "images/D7.jpg",
    },
    {
      "name": "DXN Ganoderma Powder",
      "desc": "Ground Ganoderma for mixing into drinks or smoothies.",
      "price": "\$35.00",
      "image": "images/D8.jpg",
    },
    {
      "name": "DXN Ganoderma Spore Oil",
      "desc": "Concentrated spore oil extract (higher-end Ganoderma product).",
      "price": "\$90.00",
      "image": "images/D9.jpg",
    },
    {
      "name": "DXN Spirulina",
      "desc": "Dried algae tablets/powder rich in protein and nutrients.",
      "price": "\$20.00",
      "image": "images/D11.jpg",
    },
    {
      "name": "DXN Cordyceps (Capsules)",
      "desc": "Cordyceps mushroom extract in capsule form.",
      "price": "\$45.00",
      "image": "images/D13.jpg",
    },
    {
      "name": "DXN Enzyme Plus",
      "desc": "Multi-enzyme formulation aimed at digestive support.",
      "price": "\$30.00",
      "image": "images/D14.jpg",
    },
    {
      "name": "DXN Bee Pollen",
      "desc": "Bee pollen tablets for general nutrition.",
      "price": "\$20.00",
      "image": "images/D15.jpg",
    },
    {
      "name": "DXN Royal Jelly",
      "desc": "Bee-derived supplement often sold in capsules or ampoules.",
      "price": "\$40.00",
      "image": "images/D17.jpg",
    },
    {
      "name": "DXN GanoCafe",
      "desc": "Instant coffee blended with Ganoderma (popular daily beverage).",
      "price": "\$15.00",
      "image": "images/D20.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Commandes')),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return Card(
              color: Colors.white,
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: 60,
                        height: 60,
                        color: const Color(0xFFF2F2F2),
                        child: Image.asset(product['image']!, fit: BoxFit.cover),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product['name']!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            product['desc']!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            product['price']!,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        const SizedBox(height: 22),
                        SizedBox(
                          height: 34,
                          child: ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(
                              Icons.shopping_cart_checkout,
                              size: 16,
                            ),
                            label: const Text(
                              'Buy',
                              style: TextStyle(fontSize: 12),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
