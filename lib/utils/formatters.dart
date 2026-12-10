/// Trasforma una data in un testo come "18 dic · 23:30".
String formatDate(DateTime date) {
  const months = [
    'gen', 'feb', 'mar', 'apr', 'mag', 'giu',
    'lug', 'ago', 'set', 'ott', 'nov', 'dic',
  ];
  final hour = date.hour.toString().padLeft(2, '0');
  final minute = date.minute.toString().padLeft(2, '0');
  return '${date.day} ${months[date.month - 1]} · $hour:$minute';
}

/// Trasforma un prezzo in un testo come "€ 15" oppure "Gratis".
String formatPrice(double price) {
  if (price == 0) return 'Gratis';
  return '€ ${price.toStringAsFixed(0)}';
}