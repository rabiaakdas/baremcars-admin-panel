import 'package:flutter/material.dart';
import '../models/offer_model.dart';
import '../services/offer_service.dart';

class OfferProvider extends ChangeNotifier {

  final OfferService _service = OfferService();

  List<OfferModel> offers = [];
  List<OfferModel> filteredOffers = [];

  bool isLoading = false;

  String searchText = "";

  Future fetchOffers() async {

    isLoading = true;
    notifyListeners();

    offers = await _service.getOffers();
    filteredOffers = offers;

    isLoading = false;
    notifyListeners();
  }

  void search(String value) {

    searchText = value;

    filteredOffers = offers.where((offer) {

      return offer.customerName
          .toLowerCase()
          .contains(value.toLowerCase());

    }).toList();

    notifyListeners();
  }
}