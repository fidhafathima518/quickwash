import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quickwash/models/address_model.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../providers/address_provider.dart';
import 'pickup_bottom_sheet.dart';

class AddressBottomSheet extends ConsumerStatefulWidget {
  final double totalAmount;

  const AddressBottomSheet({
    super.key,
    required this.totalAmount,
  });

  @override
  ConsumerState<AddressBottomSheet> createState() =>
      _AddressBottomSheetState();
}

class _AddressBottomSheetState
    extends ConsumerState<AddressBottomSheet> {

  AddressModel? selectedAddress;

  @override
  Widget build(BuildContext context) {

    final sampleAddress = AddressModel(
      name: "Home",
      fullAddress:
      "Indeevaram Building, Koratty Infopark, Kochi",
      phone: "+91 1234567891",
    );

    selectedAddress ??= sampleAddress;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Saved Address",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(
                  Icons.close,
                  size: 22,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          const Text(
            "+ Add another address",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.teal,
            ),
          ),

          const SizedBox(height: 20),

          RadioListTile<AddressModel>(
            activeColor: Colors.black,
            value: sampleAddress,
            groupValue: selectedAddress,
            onChanged: (value) {
              setState(() {
                selectedAddress = value;
              });
            },
            title: Text(sampleAddress.name),
            subtitle: Text(
              "${sampleAddress.fullAddress}\nPh: ${sampleAddress.phone}",
            ),
          ),

          const SizedBox(height: 20),

          ///CUSTOM BUTTON USED HERE
          CustomButton(
            text: "Proceed to Check out",
            onPressed: selectedAddress == null
                ? null
                : () {

              ref
                  .read(selectedAddressProvider.notifier)
                  .state = selectedAddress;

              Navigator.pop(context);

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
                    PickupBottomSheet(
                      totalAmount:
                      widget.totalAmount,
                    ),
              );
            },
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }
}