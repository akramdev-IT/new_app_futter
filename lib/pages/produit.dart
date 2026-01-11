import 'package:flutter/material.dart';
import 'commandes.dart';

class Produits extends StatelessWidget {
  const Produits({super.key});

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
      appBar: AppBar(
        title: const Text('Produits'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,

        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color.fromARGB(255, 0, 0, 0)),
              child: Text('Menu', style: TextStyle(color: Colors.white)),
            ),
            ListTile(
              leading: const Icon(Icons.store),
              title: const Text('Produits'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.receipt_long),
              title: const Text('Commandes'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CommandesPage()),
                );
              },
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(8),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 0.65,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return Card(
              color: const Color(0xFFF2F2F2),
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AspectRatio(
                      aspectRatio: 1.2,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          color: Colors.white,
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Image.asset(
                              product['image']!,
                              fit: BoxFit.contain,
                              
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      product['name']!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      product['desc']!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 20, color: Colors.grey[700]),
                    ),
                    const Spacer(),
                    Text(
                      product['price']!,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      height: 28,
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.add_shopping_cart, size: 16),
                        label: const Text(
                          'Add',
                          style: TextStyle(fontSize: 16),selectionColor: Colors.black,
                        ),
                        onPressed: () {},
                      ),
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
