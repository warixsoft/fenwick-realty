import 'package:flutter_test/flutter_test.dart';
import 'package:fenwick/money.dart';

void main() {
  test('formatCents', () {
    expect(formatCents(8500), contains('85'));
  });
}
