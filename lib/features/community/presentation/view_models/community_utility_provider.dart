import 'package:flutter_riverpod/legacy.dart';

final bloodListProvider = StateProvider.autoDispose<String>((ref) {
  return 'A+';
});
final typeListProvider = StateProvider.autoDispose<String>((ref) {
  return 'Donor';
});
