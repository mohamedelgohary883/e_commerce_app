/// Formats an amount as US dollars with two decimals, e.g. `$12.50`.
String formatMoney(double amount) => '\$${amount.toStringAsFixed(2)}';
