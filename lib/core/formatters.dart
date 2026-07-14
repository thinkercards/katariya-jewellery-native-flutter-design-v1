String money(num value) {
  final text = value.toStringAsFixed(0);
  if (text.length <= 3) return '₹$text';

  final lastThree = text.substring(text.length - 3);
  var rest = text.substring(0, text.length - 3);
  final pieces = <String>[];
  while (rest.length > 2) {
    pieces.insert(0, rest.substring(rest.length - 2));
    rest = rest.substring(0, rest.length - 2);
  }
  if (rest.isNotEmpty) pieces.insert(0, rest);
  return '₹${pieces.join(',')},$lastThree';
}
