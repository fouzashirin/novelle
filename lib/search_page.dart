import 'package:flutter/material.dart';
import 'product_detail_page.dart';
class SearchPage extends StatefulWidget {
  final List<Map<String, dynamic>> products;

  const SearchPage({
    super.key,
    required this.products,
  });

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String searchText = '';

  @override
  Widget build(BuildContext context) {
    final filteredProducts = widget.products.where((product) {
      return product['name']
          .toString()
          .toLowerCase()
          .contains(searchText.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Products'),
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
     Expanded(
       child: filteredProducts.isEmpty
         ? const Center(
            child: Text('No products found'),
                  )
           : ListView.builder(
               itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                  final product = filteredProducts[index];

                      return ListTile(
                        leading: Image.network(
                          product['image'],
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                        title: Text(product['name']),
                        subtitle: Text(
                          '₹${product['price']}',
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProductDetailPage(
                                product: product,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
