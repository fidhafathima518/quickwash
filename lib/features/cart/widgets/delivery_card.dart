import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/delivery_provider.dart';

class DeliveryCard extends ConsumerWidget {
  final int day;
  final int extraCost;
  final bool isPopular;

  const DeliveryCard({
    super.key,
    required this.day,
    required this.extraCost,
    this.isPopular = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(deliverySpeedProvider);
    final isSelected = selected == day;

    return GestureDetector(
      onTap: () {
        ref.read(deliverySpeedProvider.notifier).state = day;
      },
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? Colors.teal
                : Colors.grey.shade300,
          ),
          color: isSelected
              ? Colors.teal.shade50
              : Colors.white,
        ),
        child: Column(
          children: [
            Text(
              "$day Days",
              style: const TextStyle(
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              extraCost == 0
                  ? "Free"
                  : "+₹$extraCost",
            ),
            if (isPopular)
              Container(
                margin:
                const EdgeInsets.only(top: 5),
                padding:
                const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius:
                  BorderRadius.circular(8),
                ),
                child: const Text(
                  "Popular",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 10),
                ),
              ),
          ],
        ),
      ),
    );
  }
}