import 'package:flutter/material.dart';

class ProductOverviewScreen extends StatelessWidget {
  final String name;
  final String price;
  final String rating;
  final String image;
  final String desc;
  const ProductOverviewScreen({
    super.key,
    required this.name,
    required this.price,
    required this.rating,
    required this.image, required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: mainScreenAppBar(),
      body: ProductOverviewBody(
        name: name,
        price: price,
        rating: rating,
        image: image,
        desc: desc,
      ),
      backgroundColor: Colors.white,
    );
  }

  // Reuse your AppBar style but with a custom title
  AppBar mainScreenAppBar() {
    return AppBar(
      title: const Text(
        'Product Overview',
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.white,
      
    );
  }
}

class ProductOverviewBody extends StatefulWidget {
  final String name;
  final String price;
  final String rating;
  final String image;
    final String desc;
  const ProductOverviewBody({
    super.key,
    required this.name,
    required this.price,
    required this.rating,
    required this.image, 
    required this.desc,
  });

  @override
  State<ProductOverviewBody> createState() => _ProductOverviewBodyState();
}

class _ProductOverviewBodyState extends State<ProductOverviewBody> {
  final PageController _pageController = PageController(viewportFraction: 0.7);
  double _currentPage = 0.0;

  final List<String> images = [
    'assets/images/tshirt.jpg', // replace with real images
    'assets/images/tshirt.jpg', // replace with real images
    'assets/images/tshirt.jpg', // replace with real images
    'assets/images/tshirt.jpg', // replace with real images
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page ?? 0.0;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // IMAGE CARD SECTION
          SizedBox(
            height: 300,
            child: PageView.builder(
              controller: _pageController,
              itemCount: 4,
              itemBuilder: (context, index) {
                // Scale effect
                double scale = 1.0 - ((_currentPage - index).abs() * 0.2);
                if (scale < 0.8) scale = 0.8;

                return Transform.scale(
                  scale: scale,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: Colors.pink.shade50,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        widget.image,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              4,
              (index) => Container(
                height: 8,
                width: 8,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentPage.round() == index
                      ? Colors.pink
                      : Colors.grey.shade300,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // TITLE & PRICE
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:  [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.name,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '${widget.name} Child',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
              Text(
                '\$${widget.price}',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // STARS
          Row(
            children: const [
              Icon(Icons.star, color: Colors.amber),
              Icon(Icons.star, color: Colors.amber),
              Icon(Icons.star, color: Colors.amber),
              Icon(Icons.star_border, color: Colors.grey),
              Icon(Icons.star_border, color: Colors.grey),
            ],
          ),

          const SizedBox(height: 8),

          // DESCRIPTION
           Text(
            widget.desc,
            style: TextStyle(color: Colors.grey),
          ),

          const Spacer(),

          // BUTTONS
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(50),
                ),
                padding: const EdgeInsets.all(12),
                child: const Icon(Icons.shopping_cart, color: Colors.red),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text(
                    'Buy Now',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
