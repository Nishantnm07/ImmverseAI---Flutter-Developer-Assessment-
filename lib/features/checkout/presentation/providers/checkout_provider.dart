import 'package:flutter/foundation.dart';

class CheckoutProvider extends ChangeNotifier {
  String paymentMethod = 'Cash on Delivery';
  void setPaymentMethod(String value) {
    paymentMethod = value;
    notifyListeners();
  }
}
