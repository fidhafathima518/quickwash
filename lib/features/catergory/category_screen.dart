import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quickwash/core/widgets/custom_back_arrow.dart';
import '../../models/service_model.dart';
import '../../providers/cart_provider.dart';
import '../../providers/category_provider.dart';
import '../../routes/app_routes.dart';

class CategoryScreen extends ConsumerWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final cartNotifier = ref.read(cartProvider.notifier);

    final selectedIndex = ref.watch(selectedCategoryProvider);

    final items = [
      ServiceModel(id: "1", name: "Shirt", price: 40),
      ServiceModel(id: "2", name: "T-Shirt", price: 40),
      ServiceModel(id: "3", name: "Blouse", price: 40),
      ServiceModel(id: "4", name: "Sweatshirt / Hoodie", price: 40),
      ServiceModel(id: "5", name: "Vest / Tank top", price: 40),
      ServiceModel(id: "6", name: "Scarf / Stole", price: 40),
    ];

    final totalItems =
    cart.fold<int>(0, (sum, item) => sum + item.quantity);

    final totalPrice = cart.fold<double>(
      0.0,
          (sum, item) =>
      sum + (item.service.price * item.quantity),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Wash & Fold"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const CustomBackButton(),
      ),
      body: SafeArea(
        child: Column(
          children: [

            /// 🔹 Category Tabs
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _categoryTab(ref, "Top", 0, selectedIndex),
                  _categoryTab(ref, "Bottoms", 1, selectedIndex),
                  _categoryTab(ref, "Undergarments", 2, selectedIndex),
                  _categoryTab(ref, "Formals", 3, selectedIndex),
                ],
              ),
            ),

            const Divider(height: 1),

            /// 🔹 Items List
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (_, index) {
                  final item = items[index];

                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 16),
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [

                            /// Name + Price
                            Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "₹${item.price}/piece",
                                  style: const TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),

                            /// Add Button
                            OutlinedButton(
                              onPressed: () {
                                cartNotifier.addItem(item);
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.teal,
                                side: const BorderSide(
                                    color: Colors.teal),
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(30),
                                ),
                                padding:
                                const EdgeInsets.symmetric(
                                  horizontal: 28,
                                  vertical: 10,
                                ),
                              ),
                              child: const Text(
                                "Add",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1),
                    ],
                  );
                },
              ),
            ),

            /// 🔹 Bottom Cart Section
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade200,
                    blurRadius: 8,
                  )
                ],
              ),
              child: Row(
                children: [

                  /// Left Side
                  Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        "$totalItems items",
                        style:
                        const TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Total ₹ $totalPrice",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  /// Go To Cart Button
                  SizedBox(
                    height: 50,
                    width: 180,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: totalItems > 0
                          ? () {
                        Navigator.pushNamed(
                            context, AppRoutes.cart);
                      }
                          : null,
                      child: const Text(
                        "Go to cart",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight:
                          FontWeight.w600,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 Category Tab Widget
  Widget _categoryTab(
      WidgetRef ref,
      String title,
      int index,
      int selectedIndex,
      ) {
    final isSelected = index == selectedIndex;

    return GestureDetector(
      onTap: () {
        ref.read(selectedCategoryProvider.notifier).state = index;
      },
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight:
              isSelected ? FontWeight.w600 : FontWeight.w400,
              color:
              isSelected ? Colors.teal:Colors.grey,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: 3,
            width: 30,
            decoration: BoxDecoration(
              color: isSelected
                  ? Colors.blue
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "0 items",
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}