class DataManager {
  static final DataManager _instance = DataManager._internal();

  factory DataManager() {
    return _instance;
  }

  DataManager._internal();

  final List<Map<String, String>> acceptedOffers = [];

  void addOffer(Map<String, String> offer) {
    acceptedOffers.add(offer);
  }
}
