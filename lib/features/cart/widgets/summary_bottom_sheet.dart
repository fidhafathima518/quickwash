import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../routes/app_routes.dart';
import '../../../providers/cart_provider.dart';

class SummaryBottomSheet extends ConsumerWidget {
  final double totalAmount;

  const SummaryBottomSheet({
    super.key,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// ADDRESS ROW
          Row(
            children: const [
              Icon(Icons.home_outlined, size: 22),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  "Home - Koratty Infopark, Kochi",
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(Icons.more_vert),
            ],
          ),

          const SizedBox(height: 15),

          /// DATE & TIME ROW
          Row(
            children: const [
              Icon(Icons.access_time, size: 22),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  "Mon - Sep 18 - 1:00 PM",
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(Icons.more_vert),
            ],
          ),

          const SizedBox(height: 30),

          /// CUSTOM BUTTON HERE
          CustomButton(
            text: "Proceed to Pay",
            onPressed: () {

              /// 1 Clear cart
              ref.read(cartProvider.notifier).clearCart();

              /// 2⃣ Close bottom sheet
              Navigator.pop(context);

              /// Show Snackbar
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Order placed successfully"),
                  backgroundColor: Colors.green,
                ),
              );

              ///  Navigate to Home
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.home,
                    (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}