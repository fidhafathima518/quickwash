import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

/// Delivery speed (3 / 2 / 1 day)
final deliverySpeedProvider = StateProvider<int>((ref) => 3);

/// Selected pickup date
final pickupDateProvider = StateProvider<DateTime?>((ref) => null);

/// Selected pickup time slot
final pickupTimeProvider = StateProvider<String?>((ref) => null);