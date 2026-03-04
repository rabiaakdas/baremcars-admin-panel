import '../models/dashboard_model.dart';

class DashboardService {
  Future<DashboardModel> fetchDashboard() async {
    await Future.delayed(const Duration(seconds: 1));

    return DashboardModel(
      stats: {
        "Gelen Teklifler": 332,
        "Atama Yapılmayanlar": 20,
        "Arandı": 78,
        "Olumlu": 11,
        "Olumsuz": 16,
        "Alındı": 0,
        "Tekrar Aranacak": 13,
        "Paslama": 0,
        "Toplam Araç (Ekspertiz)": 1,
        "Toplam Rapor (Ekspertiz)": 3,
      },
      cars: [
        CarModel(
          tarih: "02.03.2026",
          personel: "Esra Akyol",
          kaynak: "G",
          marka: "Volkswagen Scirocco",
          plaka: "07BRJ631",
        ),
        CarModel(
          tarih: "28.02.2026",
          personel: "Esra Akyol",
          kaynak: "Facebook",
          marka: "BYD Seal",
          plaka: "06FFS421",
        ),
      ],
    );
  }
}