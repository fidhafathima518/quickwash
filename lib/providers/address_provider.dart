import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../models/address_model.dart';

final selectedAddressProvider =
StateProvider<AddressModel?>((ref) => null);
