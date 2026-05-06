import 'package:flutter_test/flutter_test.dart';
import 'package:nook/money.dart';
void main() {
  test('formatCents', () { expect(formatCents(18420), contains('184')); });
}
