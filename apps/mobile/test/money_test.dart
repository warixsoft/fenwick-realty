import 'package:flutter_test/flutter_test.dart';
import 'package:fenwick/money.dart';

void main() {
  test('parse', () {
    expect(parseDollarsToCents('45'), 4500);
  });
}
