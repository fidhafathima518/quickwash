class PriceUtils {
  PriceUtils._();

  static String formatPrice(double amount) {
    return "₹${amount.toStringAsFixed(0)}";
  }
}