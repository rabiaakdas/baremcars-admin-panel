import '../models/offer_model.dart';

class OfferService {

  Future<List<OfferModel>> getOffers() async {

    await Future.delayed(const Duration(seconds: 1));

    return [

      OfferModel(
        id: 732305,
        source: "Google",
        customerName: "Özlem Kargılı",
        phone: "0533 224 86 56",
        brand: "Nissan",
        model: "Micra 2019",
        status: "Olumsuz",
        date: "12.02.2026",
        heavyDamage: "-",
        price: 0,
        representative: "Muhammed Şahin",
        branch: "İstanbul",
        lastAssigned: "Muhammed Şahin",
        leader: "Lidere iletildi",
        appointment: "-",
        request: "Satmak istiyorum",
        tradeIn: "-",
        appraisal: "-",
      ),

      OfferModel(
        id: 728674,
        source: "Facebook",
        customerName: "Ümit Yıldız",
        phone: "0537 783 41 89",
        brand: "Fiat",
        model: "Doblo Combi 2013",
        status: "Olumlu",
        date: "10.02.2026",
        heavyDamage: "-",
        price: 468581,
        representative: "Arda Zengin",
        branch: "İstanbul",
        lastAssigned: "Yusuf Topal",
        leader: "Lidere iletildi",
        appointment: "-",
        request: "Satmak istiyorum",
        tradeIn: "-",
        appraisal: "-",
      ),

      OfferModel(
        id: 723832,
        source: "Facebook",
        customerName: "Yiğit Gülay",
        phone: "0532 064 79 14",
        brand: "Ford",
        model: "Transit 2022",
        status: "Olumlu",
        date: "07.02.2026",
        heavyDamage: "-",
        price: 1162594,
        representative: "Yusuf Topal",
        branch: "İstanbul",
        lastAssigned: "Yusuf Topal",
        leader: "Lidere iletildi",
        appointment: "İsteniyor",
        request: "Acil satmak istiyorum",
        tradeIn: "-",
        appraisal: "-",
      ),

      OfferModel(
        id: 729176,
        source: "Google",
        customerName: "Bülent C",
        phone: "0542 432 43 16",
        brand: "Volkswagen",
        model: "Golf 2011",
        status: "Olumlu",
        date: "10.02.2026",
        heavyDamage: "-",
        price: 808336,
        representative: "Yusuf Topal",
        branch: "İstanbul",
        lastAssigned: "Yusuf Topal",
        leader: "Lidere iletildi",
        appointment: "-",
        request: "Satmak istiyorum",
        tradeIn: "-",
        appraisal: "-",
      ),

      OfferModel(
        id: 729143,
        source: "Google",
        customerName: "Ömer Sürücü",
        phone: "0539 644 57 72",
        brand: "Kia",
        model: "Ceed 2015",
        status: "Arandı",
        date: "10.02.2026",
        heavyDamage: "var",
        price: 730970,
        representative: "İsmail Gök",
        branch: "İstanbul",
        lastAssigned: "İsmail Gök",
        leader: "Lidere iletildi",
        appointment: "-",
        request: "Satmak istiyorum",
        tradeIn: "-",
        appraisal: "-",
      ),

    ];
  }
}