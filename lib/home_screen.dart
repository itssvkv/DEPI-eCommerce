import 'package:flutter/material.dart';
import 'package:task10/product_overview_screen.dart';

class ShopHomeScreen extends StatelessWidget {
  const ShopHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: shopHomeAppBar(context),
      body: const ShopHomeBody(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        onPressed: () {},
        child: const Icon(Icons.qr_code, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: const ShopBottomNavBar(),
    );
  }
}

AppBar shopHomeAppBar(BuildContext context) {
  return AppBar(
    backgroundColor: Colors.white,
    elevation: 0,
    title: SizedBox(
      height: 50,
      width: MediaQuery.of(context).size.width - 100,
      child: TextField(
        decoration: InputDecoration(
          hintText: "Find Your Product",
          hintStyle: TextStyle(
            color: Colors.red,
          ),
          prefixIcon: const Icon(Icons.search, color: Colors.red),
          filled: true,
          fillColor: Colors.grey[200],
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    ),
    actions: [
      Padding(
        padding: const EdgeInsets.only(right: 16),
        child: Container(
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.grey[200],
          ),
          child: IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.red),
            onPressed: () {},
          ),
        ),
      ),
    ],
  );
}

class ShopHomeBody extends StatelessWidget {
  const ShopHomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: const [
        PromoBanner(),
        SizedBox(height: 16),
        CategoryChips(),
        SizedBox(height: 16),
        ProductSection(title: "Popular Products"),
        SizedBox(height: 16),
        ProductSection(
          title: "Newest Products",
          isGrid: true,
        ),
      ],
    );
  }
}

class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.orange[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "assets/images/freed.png",
          ), // your banner image
          const SizedBox(width: 8),
        ],
      ),
    );
  }
}

class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = ["All", "Category", "Top", "Recommended"];
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final bool isSelected = index == 0;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: isSelected ? Colors.red : Colors.grey[200],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                categories[index],
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class ProductSection extends StatelessWidget {
  final String title;
  final bool isGrid;

  const ProductSection({
    super.key,
    required this.title,
    this.isGrid = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),

        // Show horizontal list for Popular Products
        if (!isGrid)
          SizedBox(
            height: 300, // enough height for tall images
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                return ProductCard(
                  name: products[index]["name"]!,
                  price: products[index]["price"]!,
                  rating: products[index]["rating"]!,
                  image: products[index]["image"]!,
                  desc: products[index]["description"]!,
                );
              },
            ),
          )

        // Show grid view for Newest Products
        else
          GridView.builder(
            shrinkWrap: true, // ✅ makes grid take only needed height
            physics: const NeverScrollableScrollPhysics(), // ✅ no inner scroll
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.52,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              return ProductCard(
                name: products[index]["name"]!,
                price: products[index]["price"]!,
                rating: products[index]["rating"]!,
                image: products[index]["image"]!,
                desc: products[index]["description"]!,
              );
            },
          ),
      ],
    );
  }
}

class ProductCard extends StatelessWidget {
  final String name;
  final String price;
  final String rating;
  final String image;
  final String desc;

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.rating,
    required this.image,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ProductOverviewScreen(
              name: name,
              price: price,
              rating: rating,
              image: image,
              desc: desc,
            ),
          ),
        );
      },
      child: Expanded(
        child: Container(
          width: 150, // slightly wider so taller images look balanced
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(
                  alpha: .1,
                ),
                spreadRadius: 2,
                blurRadius: 5,
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(12)),
                    child: Expanded(
                      child: Image.asset(
                        image,
                        // height: 220, // 🔹 Taller image
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 14,
                      child: Icon(Icons.favorite_border,
                          color: Colors.red, size: 16),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name,
                        style: const TextStyle(fontWeight: FontWeight.w500)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 14),
                        const SizedBox(width: 4),
                        Text("($rating)",
                            style: const TextStyle(
                                fontSize: 12, color: Colors.grey)),
                        const SizedBox(width: 8),
                        Text("\$$price",
                            style: const TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class ShopBottomNavBar extends StatelessWidget {
  const ShopBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      height: 60,
      color: Colors.white,
      // shape: const CircularNotchedRectangle(),
      // notchMargin: 8,
      child: SizedBox(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            Icon(Icons.home, color: Colors.red),
            Icon(Icons.shopping_cart_outlined, color: Colors.grey),
            SizedBox(width: 40), // space for floating button
            Icon(Icons.favorite_outline, color: Colors.grey),
            Icon(Icons.person_outline, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

// final List<Map<String, String>> products = [
//   {
//     "name": "T-Shirt",
//     "price": "300",
//     "rating": "55",
//     "image": "assets/images/tshirt.jpg"
//   },
//   {
//     "name": "Jacket",
//     "price": "100",
//     "rating": "666",
//     "image": "assets/images/jacket.jpg"
//   },
//   {
//     "name": "Child Jacket",
//     "price": "600",
//     "rating": "323",
//     "image": "assets/images/child_jacket.jpg"
//   },
//   {
//     "name": "Hooded",
//     "price": "700",
//     "rating": "323",
//     "image": "assets/images/hooded.jpg"
//   },
// ];
final List<Map<String, String>> products = [
  {
    "name": "T-Shirt",
    "price": "300",
    "rating": "55",
    "image": "assets/images/tshirt.jpg",
    "description": "A classic cotton T-shirt, perfect for everyday wear."
  },
  {
    "name": "Jacket",
    "price": "100",
    "rating": "666",
    "image": "assets/images/jacket.jpg",
    "description": "A stylish jacket to keep you warm and trendy."
  },
  {
    "name": "Child Jacket",
    "price": "600",
    "rating": "323",
    "image": "assets/images/child_jacket.jpg",
    "description": "A cozy and durable jacket designed for kids."
  },
  {
    "name": "Hooded",
    "price": "700",
    "rating": "323",
    "image": "assets/images/hooded.jpg",
    "description": "A comfortable hoodie with a soft inner lining."
  },
  {
    "name": "Sneakers",
    "price": "450",
    "rating": "210",
    "image": "assets/images/sneakers.jpg",
    "description":
        "Lightweight sneakers suitable for both sports and casual outings."
  },
  {
    "name": "Cap",
    "price": "50",
    "rating": "89",
    "image": "assets/images/cap.jpg",
    "description":
        "A stylish cap that protects from the sun while enhancing your look."
  },
  {
    "name": "Dress",
    "price": "500",
    "rating": "400",
    "image": "assets/images/dress.jpg",
    "description": "A beautiful evening dress made from premium fabric."
  },
  {
    "name": "Shorts",
    "price": "150",
    "rating": "120",
    "image": "assets/images/shorts.jpg",
    "description": "Comfortable cotton shorts for a relaxed summer day."
  },
];
