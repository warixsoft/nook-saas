import 'package:flutter_test/flutter_test.dart';
import 'package:nook/money.dart';
void main() {
  test('parse', () { expect(parseDollarsToCents('12.50'), 1250); });
}
