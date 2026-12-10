import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Novelle',
      home: const NovellePage(),
    );
  }
}

class NovellePage extends StatefulWidget {
  const NovellePage({super.key});
  @override
  State<NovellePage> createState() => _NovellePageState();
}

class _NovellePageState extends State<NovellePage> {
  String selectedCategory = 'All';
  int cartCount = 3;
  int bottomIndex = 0;

  final List<String> categories = ['All', 'Fashion', 'Electronics', 'Home', 'Beauty', 'Sports'];

  final List<Map<String, dynamic>> products = [
    {
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcST0KLVrR9XGqaG3NouhSh8shD85JIFGBfzhStRDzoLrA&s=10',
      'name': 'Footwear...',
      'price': '\$24.99',
      'rating': '4.8 (350)',
    },
    {
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRTIQFn8uHqW4CRD02TiZ6afKdU2S-PQuSGuQNrAdkbHQ&s=10',
      'name': 'Minimalist Watch',
      'price': '\$149.00',
      'rating': '4.9 (173)',
    },
    {
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQC1SNCL7xW7JJB13GtftqFlcpnaUmWolCVWGjDPsTKpg&s=10',
      'name': 'Linen Shirt',
      'price': '\$65.00',
      'rating': '4.7 (210)',
    },
    {
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT5ZyDp4vDuAaCJOcDLR0AdSbClgkbSfm8LwOpED4jaHQ&s=10',
      'name': 'Wireless Headphones',
      'price': '\$199.99',
      'rating': '4.8 (515)',
    },
    {
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTyM_yiTpNX1MXZzDyQi1z8hNln8TKUhyxVjMCacJTmdQ&s=10',
      'name': 'Interior plant',
      'price': '\$89.90',
      'rating': '4.6 (142)',
    },
    {
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcReXjibySma_tUsHgDJD089PNNpql61ruaaYkliKYBhDA&s=10',
      'name': 'Wooden Desk Lamp',
      'price': '\$58.00',
      'rating': '4.8 (94)',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: const [
            Text('Novelle', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 22)),
            SizedBox(width: 4),
            Icon(Icons.face, color: Colors.blue, size: 20),
          ],
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black),
              ),
              Positioned(
                right: 6, top: 6,
                child: CircleAvatar(
                  radius: 8,
                  backgroundColor: Colors.blue,
                  child: Text('$cartCount', style: const TextStyle(fontSize: 10, color: Colors.white)),
                ),
              ),
            ],
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            //  SEARCH BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      height: 48,
                      decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10)),
                      child: Row(
                        children: const [
                          Icon(Icons.search, color: Colors.grey),
                          SizedBox(width: 8),
                          Text('Search for products...', style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    height: 48, width: 48,
                    decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.tune, color: Colors.white),
                  ),
                ],
              ),
            ),

            // CATEGORY 
            SizedBox(
              height: 48,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  String cat = categories[index];
                  bool isSelected = selectedCategory == cat;
                  return GestureDetector(
                    onTap: () {
                      setState(() { selectedCategory = cat; });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.blue : Colors.grey[100],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          if (isSelected) const Icon(Icons.check, color: Colors.white, size: 16),
                          if (isSelected) const SizedBox(width: 4),
                          Text(cat, style: TextStyle(color: isSelected ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),

            // PRODUCT 
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 285, 
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return productCard(products[index]);
              },
            ),
          ],
        ),
      ),

      // BOTTOM NAV
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: bottomIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (i) { setState(() { bottomIndex = i; }); },
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          const BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                const Icon(Icons.shopping_cart_outlined),
                Positioned(
                  right: 0, top: 0,
                  child: CircleAvatar(
                    radius: 7,
                    backgroundColor: Colors.blue,
                    child: Text('$cartCount', style: const TextStyle(fontSize: 9, color: Colors.white)),
                  ),
                ),
              ],
            ),
            label: '',
          ),
          const BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ''),
          const BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
        ],
      ),
    );
  }

  // PRODUCT CARD 
  Widget productCard(Map<String, dynamic> p) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(8), topRight: Radius.circular(8)),
            child: Image.network(
              p['image'],
              height: 150, 
              width: double.infinity,
              fit: BoxFit.contain,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(p['price'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    Row(
                      children: [
                        const Icon(Icons.star, size: 13, color: Colors.amber),
                        Text(p['rating'], style: const TextStyle(fontSize: 11, color: Colors.grey)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() { cartCount++; });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${p['name']} Added to cart!'), duration: const Duration(seconds: 1)),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.blue),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      padding: const EdgeInsets.symmetric(vertical: 2),
                    ),
                    child: const Text('Add to Cart +', style: TextStyle(color: Colors.blue, fontSize: 12)),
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