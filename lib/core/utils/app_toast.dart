import 'package:fluttertoast/fluttertoast.dart';

class AppToast {
  AppToast._();

  static Future<bool?> showToast(String message) {
    return Fluttertoast.showToast(msg: message);
  }
}
