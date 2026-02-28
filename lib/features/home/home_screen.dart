import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quickwash/features/home/widgets/banner_widget.dart';
import '../../routes/app_routes.dart';
import '../../providers/navigation_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(bottomNavIndexProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        toolbarHeight: 70,

        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 📍 Location Row
            Row(
              children: const [
                Icon(
                  Icons.location_on,
                  color: Colors.teal,
                  size: 25,
                ),
                SizedBox(width: 4),
                Text(
                  "Hometown",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: 4),
                Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.black,
                  size: 18,
                ),
              ],
            ),

            /// 📍 Address
            Text(
              "Indeevaram Building, Koratty Infopark",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),

        /// 🛒 Right Side Icons
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            color: Colors.black,
            onPressed: () {
              print("Cart clicked");
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none),
            color: Colors.black,
            onPressed: () {
              print("Notification clicked");
            },
          ),
          const SizedBox(width: 8),
        ],
      ),

      ///  SCROLLABLE BODY
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
        
              /// 👋 Greeting
              const Text(
                "Hey Sam!",
                style: TextStyle(
                  color: Colors.teal,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "What would you like to wash today?",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
        
              const SizedBox(height: 20),
        
              /// 🧺 Laundry Services Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _laundryServiceItem(
                    context,
                    "Wash & Fold",
                    "assets/images/wash&fold.png",
                    const Color(0xFFD9F3DB),
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.category);
                    },
                  ),
                  _laundryServiceItem(
                    context,
                    "Wash & Iron",
                    "assets/images/wash&iron.png",
                    const Color(0xFFDCEDED),
                  ),
                  _laundryServiceItem(
                    context,
                    "Dry Clean",
                    "assets/images/drycleaning.png",
        
                    const Color(0xFFE4D7E3),
                  ),
                  _laundryServiceItem(
                    context,
                    "Bed & Bath",
                    "assets/images/bed&bath.png",
                    const Color(0xFFEDD0C9),
                  ),
                ],
              ),
        
              const SizedBox(height: 25),
        
              ///  Banner
              DiscountBanner(
              onOrderNow: (){
                print("Banner Clicked");
              },
              ),
              const SizedBox(height: 25),
        
              /// ⭐ Special Services Title
              const Text(
                "Special Services",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
        
              const SizedBox(height: 16),
        
              /// ⭐ Special Services Grid (3 rows × 4 columns)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: specialServices.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 18,
                  mainAxisExtent: 110,
                ),
                itemBuilder: (context, index) {
                  final item = specialServices[index];
                  return _specialServiceItem(
                    item['name']!,
                    item['image']!,
                  );
                },
              ),
            ],
          ),
        ),
      ),

      /// 📌 Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          ref.read(bottomNavIndexProvider.notifier).state = index;
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal,
        unselectedItemColor:Colors.grey,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: "Orders",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.subscriptions),
            label: "Plans",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }

  /// 🧺 Laundry Service Item (Round Image)
  Widget _laundryServiceItem(
      BuildContext context,
      String title,
      String image,
      Color bgColor, {
        VoidCallback? onTap,
      }) {
    return GestureDetector(
      onTap: onTap ?? () {},
      child: Column(
        children: [
          Container(
            height: 65,
            width: 65,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: bgColor,
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Image.asset(
                image,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 6),
          SizedBox(
            width: 75,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  /// ⭐ Special Service Item (Round Image)
  Widget _specialServiceItem(String title, String image) {
    return GestureDetector(
      onTap: () {},
      child: Column(
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey.shade100,
            ),
                child: Padding(padding: const EdgeInsets.all(10),
                  child: Image.asset(
                    image,
                    fit: BoxFit.contain,
                  ),
                ),
            ),
          const SizedBox(height: 4),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

/// 📦 Special Services Data (12 items → 3 rows × 4)
final List<Map<String, String>> specialServices = [
  {
    "name": "Stain",
    "image":
    "assets/images/stain.png"
  },
  {
    "name": "Hand Wash",
    "image":
    "assets/images/handwash.png"
  },
  {
    "name": "Ironing",
    "image":
    "assets/images/ironing.png"
  },
  {
    "name": "Shoes",
    "image":
    "assets/images/shoes.png"
  },
  {
    "name": "Blankets",
    "image":
    "assets/images/blankets.png"
  },
  {
    "name": "Home Items",
    "image":
    "assets/images/homeiems.png"
  },
  {
    "name": "Ethnic Wears",
    "image":
    "assets/images/ethnicwears.png"
  },
  {
    "name": "Bags",
    "image":
    "assets/images/bag.png"
  },
  {
    "name": "Jackets",
    "image":
    "assets/images/jacket.png"
  },
  {
    "name": "BabyWear",
    "image":
    "assets/images/babywear.png"
  },
  {
    "name": "Eco-Friendly",
    "image":
    "assets/images/ecofriendly.png"
  },
  {
    "name": "Special Care",
    "image":
    "assets/images/specialcare.png"
  },
];