import 'package:flutter/material.dart';

class DeliveryProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _acceptedOffers = [];

  List<Map<String, dynamic>> get acceptedOffers => _acceptedOffers;

  void addDelivery(Map<String, dynamic> offer) {
    _acceptedOffers.add(offer);
    notifyListeners();
  }

  void removeDelivery(int index) {
    _acceptedOffers.removeAt(index);
    notifyListeners();
  }
}
