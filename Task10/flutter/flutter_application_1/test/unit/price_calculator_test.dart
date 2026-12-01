import 'package:flutter_test/flutter_test.dart';

double calculateCartTotal(List<double> prices) {
  return prices.fold(0.0, (sum, price) => sum + price);
}

void main() {
  group('calculateCartTotal', () {
    test('returns 0 for empty list', () {
      expect(calculateCartTotal([]), 0.0);
    });

    test('returns sum of prices', () {
      expect(calculateCartTotal([100.0, 200.0, 300.0]), 600.0);
    });

    test('handles decimal prices', () {
      expect(calculateCartTotal([99.99, 0.01]), 100.0);
    });
  });
}