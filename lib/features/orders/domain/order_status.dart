/// Local demo order stages derived from the order's age.
enum OrderStatus {
  placed('Placed'),
  preparing('Preparing'),
  onTheWay('On the way'),
  delivered('Delivered');

  const OrderStatus(this.label);

  final String label;
}

const Duration _preparingAfter = Duration(hours: 1);
const Duration _onTheWayAfter = Duration(hours: 24);
const Duration _deliveredAfter = Duration(hours: 48);

/// Derives a demo stage from [placedAt]: Placed (0-1h), Preparing (1-24h),
/// On the way (24-48h), Delivered (48h+).
OrderStatus deriveOrderStatus(DateTime placedAt, {DateTime? now}) {
  final Duration age = (now ?? DateTime.now()).difference(placedAt);
  if (age >= _deliveredAfter) return OrderStatus.delivered;
  if (age >= _onTheWayAfter) return OrderStatus.onTheWay;
  if (age >= _preparingAfter) return OrderStatus.preparing;
  return OrderStatus.placed;
}
