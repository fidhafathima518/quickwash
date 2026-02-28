import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quickwash/features/cart/widgets/delivery_card.dart';
import 'package:quickwash/features/cart/widgets/address_bottom_sheet.dart';
import '../../core/widgets/custom_back_arrow.dart';
import '../../core/widgets/custom_button.dart';
import '../../providers/cart_provider.dart';
import '../../providers/delivery_provider.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  int _getDeliveryCharge(int selectedDay) {
    switch (selectedDay) {
      case 2:
        return 50;
      case 1:
        return 70;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartProvider);
    final cartNotifier = ref.read(cartProvider.notifier);
    final selectedDelivery = ref.watch(deliverySpeedProvider);

    final double itemsTotal = cartNotifier.totalPrice.toDouble();
    final double deliveryCharge =
    _getDeliveryCharge(selectedDelivery).toDouble();
    final double grandTotal = itemsTotal + deliveryCharge;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Cart"),
        centerTitle: true,
        leading: const CustomBackButton(),
      ),
      body: cartItems.isEmpty
          ? const Center(child: Text("Cart is empty"))
          : Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  "Your Basket",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                ...cartItems.map((item) {
                  final double itemTotal =
                  (item.service.price * item.quantity).toDouble();

                  return Container(
                    padding:
                    const EdgeInsets.symmetric(vertical: 12),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom:
                        BorderSide(color: Colors.grey),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${item.service.name} x ${item.quantity}",
                          style: const TextStyle(fontSize: 16),
                        ),
                        Text(
                          "₹${itemTotal.toStringAsFixed(0)}",
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  );
                }).toList(),

                const SizedBox(height: 20),

                const Text(
                  "When do you need your Delivery?",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 12),

                const Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    DeliveryCard(day: 3, extraCost: 0),
                    DeliveryCard(
                        day: 2,
                        extraCost: 50,
                        isPopular: true),
                    DeliveryCard(day: 1, extraCost: 70),
                  ],
                ),

                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.teal.shade50,
                    borderRadius:
                    BorderRadius.circular(10),
                  ),
                  child: const Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Coupons and offers"),
                      Text(
                        "4 offers",
                        style:
                        TextStyle(color: Colors.teal),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Payment Summary",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                _summaryRow("Items Total", itemsTotal),
                _summaryRow("Taxes and Fee", deliveryCharge),

                const Divider(),

                _summaryRow(
                  "Total Amount to Pay",
                  grandTotal,
                  isBold: true,
                  isTeal: true,
                ),

                const SizedBox(height: 20),

                const Text(
                  "Cancellation Policy",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Free cancellation if done more than 2 hrs before the service "
                      "or delivery agent is arrived. A fee will be charged otherwise.",
                  style: TextStyle(
                    color: Colors.grey,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  "Read full policy",
                  style: TextStyle(
                    color: Colors.teal,
                    decoration:
                    TextDecoration.underline,
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  "Add a tip to the Professional",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    _tipButton("₹50"),
                    _tipButton("₹70", isPopular: true),
                    _tipButton("₹100"),
                    _tipButton("Custom"),
                  ],
                ),

                const SizedBox(height: 10),

                const Text(
                  "100% of the tip goes to the professional.",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 100),
              ],
            ),
          ),

          ///  CUSTOM BOTTOM BUTTON (Only changed part)
          Container(
            padding: const EdgeInsets.all(16),
            child: CustomButton(
              text: "Add Address & Slot",
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  shape:
                  const RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.vertical(
                      top: Radius.circular(25),
                    ),
                  ),
                  builder: (_) =>
                      AddressBottomSheet(
                          totalAmount:
                          grandTotal),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(
      String title,
      double amount, {
        bool isBold = false,
        bool isTeal = false,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight:
              isBold ? FontWeight.bold : FontWeight.normal,
              color: isTeal ? Colors.teal : Colors.black,
            ),
          ),
          Text(
            "₹${amount.toStringAsFixed(0)}",
            style: TextStyle(
              fontWeight:
              isBold ? FontWeight.bold : FontWeight.normal,
              color: isTeal ? Colors.teal : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _tipButton(String text,
      {bool isPopular = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        border:
        Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(
            text,
            style:
            const TextStyle(fontSize: 14),
          ),
          if (isPopular)
            const Text(
              "Popular",
              style: TextStyle(
                fontSize: 10,
                color: Colors.teal,
              ),
            ),
        ],
      ),
    );
  }
}