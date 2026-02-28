import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../providers/delivery_provider.dart';
import 'summary_bottom_sheet.dart';

class PickupBottomSheet extends ConsumerStatefulWidget {
  final double totalAmount;

  const PickupBottomSheet({
    super.key,
    required this.totalAmount,
  });

  @override
  ConsumerState<PickupBottomSheet> createState() =>
      _PickupBottomSheetState();
}

class _PickupBottomSheetState
    extends ConsumerState<PickupBottomSheet> {

  DateTime? selectedDate;
  String? selectedTime;

  bool isSameDay(DateTime d1, DateTime d2) {
    return d1.year == d2.year &&
        d1.month == d2.month &&
        d1.day == d2.day;
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final List<DateTime> next7Days = List.generate(
      7,
          (index) => DateTime(
        now.year,
        now.month,
        now.day + index,
      ),
    );

    final List<String> timeSlots = [
      "08:00 AM","08:30 AM","09:00 AM","09:30 AM",
      "10:00 AM","10:30 AM","11:00 AM","11:30 AM",
      "12:00 PM","12:30 PM","01:00 PM","01:30 PM",
      "02:00 PM","02:30 PM","03:00 PM","03:30 PM",
      "04:00 PM","04:30 PM","05:00 PM","05:30 PM",
      "06:00 PM","06:30 PM","07:00 PM","07:30 PM",
    ];

    final weekDays = [
      "Mon","Tue","Wed","Thu","Fri","Sat","Sun"
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "When should the order pick up?",
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(),
                GestureDetector(
                  onTap: () =>
                      Navigator.pop(context),
                  child: const Icon(
                    Icons.close,
                    size: 22,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 85,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: next7Days.length,
                itemBuilder: (_, index) {
                  final date = next7Days[index];

                  final isSelected =
                      selectedDate != null &&
                          isSameDay(selectedDate!, date);

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedDate = date;
                        selectedTime = null;
                      });
                    },
                    child: Container(
                      width: 70,
                      margin:
                      const EdgeInsets.only(right: 10),
                      decoration: BoxDecoration(
                        borderRadius:
                        BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? Colors.teal
                              : Colors.grey,
                        ),
                        color: isSelected
                            ? Colors.teal.shade50
                            : Colors.white,
                      ),
                      child: Column(
                        mainAxisAlignment:
                        MainAxisAlignment.center,
                        children: [
                          Text(
                            weekDays[date.weekday - 1],
                            style:
                            const TextStyle(fontSize: 12),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            date.day.toString(),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "When should the order pick up?",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            GridView.builder(
              shrinkWrap: true,
              physics:
              const NeverScrollableScrollPhysics(),
              itemCount: timeSlots.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.5,
              ),
              itemBuilder: (_, index) {
                final slot = timeSlots[index];

                final isSelected =
                    selectedTime == slot;

                return GestureDetector(
                  onTap: selectedDate == null
                      ? null
                      : () {
                    setState(() {
                      selectedTime = slot;
                    });
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius:
                      BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected
                            ? Colors.teal
                            : Colors.grey,
                      ),
                      color: isSelected
                          ? Colors.teal.shade50
                          : Colors.white,
                    ),
                    child: Text(
                      slot,
                      style: TextStyle(
                        fontSize: 11,
                        color: selectedDate == null
                            ? Colors.grey
                            : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 30),

            /// CUSTOM BUTTON HERE
            CustomButton(
              text: "Proceed to Check out",
              onPressed:
              selectedDate != null &&
                  selectedTime != null
                  ? () {
                ref
                    .read(pickupDateProvider
                    .notifier)
                    .state = selectedDate;

                ref
                    .read(pickupTimeProvider
                    .notifier)
                    .state = selectedTime;

                Navigator.pop(context);

                showModalBottomSheet(
                  context: context,
                  shape:
                  const RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.vertical(
                      top: Radius.circular(25),
                    ),
                  ),
                  builder: (_) =>
                      SummaryBottomSheet(
                        totalAmount:
                        widget.totalAmount,
                      ),
                );
              }
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}