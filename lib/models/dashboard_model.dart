class DashboardModel {
  final Map<String, int> stats;
  final List<CarModel> cars;

  DashboardModel({
    required this.stats,
    required this.cars,
  });
}

class CarModel {
  final String tarih;
  final String personel;
  final String kaynak;
  final String marka;
  final String plaka;

  CarModel({
    required this.tarih,
    required this.personel,
    required this.kaynak,
    required this.marka,
    required this.plaka,
  });
}