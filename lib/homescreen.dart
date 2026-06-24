import 'package:cupful_canvas/cartscreen.dart';
import 'package:cupful_canvas/favoritescreen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> coffeeList = [
    {
      "name": "Cappuccino",
      "price": "180",
      "image": "image/1.jpeg",
      "stockOut": false,
    },
    {
      "name": "Latte",
      "price": "220",
      "image": "image/2.jpeg",
      "stockOut": false,
    },
    {
      "name": "Espresso",
      "price": "150",
      "image": "image/3.jpeg",
      "stockOut": true,
    },
    {
      "name": "Mocha",
      "price": "250",
      "image": "image/4.jpeg",
      "stockOut": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    const brown = Color(0xFF5C3C2A);
    const beige = Color(0xFFEDE0D4);

    final query = _searchController.text.toLowerCase();

    final filteredList = coffeeList.where((item) {
      return item["name"].toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: beige,

      body: SafeArea(
        child: Column(
          children: [
            /// TOP BAR
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.menu, color: brown),

                  Text(
                    "CupfulCanvas",
                    style: GoogleFonts.greatVibes(fontSize: 32, color: brown),
                  ),

                  CircleAvatar(
                    backgroundColor: brown.withValues(alpha: 0.5),
                    child: Icon(Icons.person, color: brown),
                  ),
                ],
              ),
            ),

            /// SEARCH BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {});
                },
                decoration: InputDecoration(
                  hintText: "Search coffee...",
                  hintStyle: GoogleFonts.inter(
                    color: brown.withValues(alpha: 0.5),
                  ),
                  prefixIcon: Icon(Icons.search, color: brown),

                  filled: true,
                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// CATEGORY
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _categoryChip("All", true),
                  _categoryChip("Hot Coffee", false),
                  _categoryChip("Cold Coffee", false),
                  _categoryChip("Special", false),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// PRODUCT GRID
            Expanded(
              child: filteredList.isEmpty
                  ? Center(
                      child: Text(
                        "No coffee found",
                        style: GoogleFonts.inter(color: brown, fontSize: 16),
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: filteredList.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 0.70,
                          ),
                      itemBuilder: (context, index) {
                        final item = filteredList[index];

                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ProductDetailScreen(
                                  name: item["name"],
                                  price: item["price"],
                                  image: item["image"],
                                ),
                              ),
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                /// IMAGE
                                Expanded(
                                  child: Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius:
                                            const BorderRadius.vertical(
                                              top: Radius.circular(20),
                                            ),
                                        child: Image.asset(
                                          item["image"],
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                        ),
                                      ),

                                      Positioned(
                                        top: 8,
                                        right: 8,
                                        child: CircleAvatar(
                                          radius: 16,
                                          backgroundColor: Colors.white,
                                          child: IconButton(
                                            onPressed: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      FavoritesScreen(),
                                                ),
                                              );
                                            },
                                            icon: Icon(
                                              Icons.favorite_border,
                                              color: brown,
                                              size: 18,
                                            ),
                                          ),
                                        ),
                                      ),
                                      if (item["stockOut"])
                                        Container(
                                          decoration: BoxDecoration(
                                            color: Colors.black.withValues(
                                              alpha: 0.5,
                                            ),
                                            borderRadius:
                                                const BorderRadius.vertical(
                                                  top: Radius.circular(20),
                                                ),
                                          ),
                                          child: const Center(
                                            child: Text(
                                              "OUT OF STOCK",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),

                                /// DETAILS
                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item["name"],
                                        style: GoogleFonts.inter(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: brown,
                                        ),
                                      ),

                                      const SizedBox(height: 6),

                                      Text(
                                        "₹ ${item["price"]}",
                                        style: GoogleFonts.inter(
                                          fontSize: 14,
                                          color: brown,
                                        ),
                                      ),

                                      const SizedBox(height: 10),

                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Icon(
                                            Icons.star,
                                            color: Colors.orange,
                                            size: 18,
                                          ),

                                          Text(
                                            "4.8",
                                            style: GoogleFonts.inter(
                                              color: brown,
                                            ),
                                          ),

                                          Container(
                                            decoration: BoxDecoration(
                                              color: brown,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: const Padding(
                                              padding: EdgeInsets.all(6),
                                              child: Icon(
                                                Icons.add,
                                                color: Colors.white,
                                                size: 18,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _categoryChip(String title, bool selected) {
    const brown = Color(0xFF5C3C2A);

    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: selected ? brown : Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: GoogleFonts.inter(
            color: selected ? Colors.white : brown,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

/// DUMMY PRODUCT DETAIL SCREEN
class ProductDetailScreen extends StatelessWidget {
  final String name;
  final String price;
  final String image;

  const ProductDetailScreen({
    super.key,
    required this.name,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    const brown = Color(0xFF5C3C2A);

    return Scaffold(
      appBar: AppBar(backgroundColor: brown, title: Text(name)),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            image,
            height: 320,
            width: double.infinity,
            fit: BoxFit.fill,
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.inter(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: brown,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "₹ $price",
                  style: GoogleFonts.inter(fontSize: 22, color: brown),
                ),

                const SizedBox(height: 20),

                Text(
                  "A delicious premium coffee with rich flavor and smooth texture.",
                  style: GoogleFonts.inter(fontSize: 15, color: Colors.black87),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: brown,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CartScreen()),
                      );
                    },
                    child: const Text(
                      "Add to Cart",
                      style: TextStyle(fontSize: 16, color: Colors.white),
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
