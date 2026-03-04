import 'package:flutter/material.dart';

class DashboardProvider extends ChangeNotifier {

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _selectedBranch = "İstanbul";
  String get selectedBranch => _selectedBranch;

  String _selectedDateLabel = "Bugün";
  String get selectedDateLabel => _selectedDateLabel;

  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now();

  DateTime get startDate => _startDate;
  DateTime get endDate => _endDate;

  String get formattedRange =>
      "${_startDate.day.toString().padLeft(2, '0')}."
          "${_startDate.month.toString().padLeft(2, '0')}."
          "${_startDate.year} - "
          "${_endDate.day.toString().padLeft(2, '0')}."
          "${_endDate.month.toString().padLeft(2, '0')}."
          "${_endDate.year}";

  Map<String, int> _stats = {};
  Map<String, int> get stats => _stats;

  List<CarModel> _cars = [];
  List<CarModel> get cars => _cars;

  List<CarModel> _allCars = [];

  DashboardProvider() {
    _calculateDateRange(_selectedDateLabel);
    fetchDashboardData();
  }

  void changeBranch(String val) {
    _selectedBranch = val;
    fetchDashboardData();
  }

  void changeDateFilter(String label) {
    _selectedDateLabel = label;
    _calculateDateRange(label);
    fetchDashboardData();
  }

  void _calculateDateRange(String label) {
    final now = DateTime.now();

    switch (label) {
      case "Bugün":
        _startDate = DateTime(now.year, now.month, now.day);
        _endDate = now;
        break;

      case "Dün":
        final yesterday = now.subtract(const Duration(days: 1));
        _startDate = DateTime(yesterday.year, yesterday.month, yesterday.day);
        _endDate = DateTime(yesterday.year, yesterday.month, yesterday.day, 23, 59, 59);
        break;

      case "Son 7 gün":
        _startDate = now.subtract(const Duration(days: 7));
        _endDate = now;
        break;

      case "Son 30 gün":
        _startDate = now.subtract(const Duration(days: 30));
        _endDate = now;
        break;

      case "Bu ay":
        _startDate = DateTime(now.year, now.month, 1);
        _endDate = now;
        break;

      case "Geçen ay":
        final firstDayLastMonth = DateTime(now.year, now.month - 1, 1);
        final lastDayLastMonth = DateTime(now.year, now.month, 0);
        _startDate = firstDayLastMonth;
        _endDate = lastDayLastMonth;
        break;
    }
  }

  Future<void> fetchDashboardData() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 300));

    /// Tüm veriler (demo data)
    _allCars = [
      CarModel(DateTime.now().subtract(const Duration(days: 1)), "Muhammed Şahin", "Google", "SWM G01F", "34KDA112", "Olumlu"),
      CarModel(DateTime.now().subtract(const Duration(days: 3)), "Mehmetcan Gözen", "Google", "Kia Sportage", "06FFG783", "Olumsuz"),
      CarModel(DateTime.now().subtract(const Duration(days: 10)), "Mehmetcan Gözen", "Facebook", "Opel Grandland", "34NBY023", "Arandı"),
      CarModel(DateTime.now(), "Ahmet Kaya", "Google", "BMW X1", "34AAA111", "Olumlu"),
      CarModel(DateTime.now().subtract(const Duration(days: 2)), "Ali Veli", "Instagram", "Audi A3", "34BBB222", "Tekrar Aranacak"),
    ];

    /// Tarihe göre filtreleme
    _cars = _allCars.where((car) {
      return car.date.isAfter(_startDate.subtract(const Duration(seconds: 1))) &&
          car.date.isBefore(_endDate.add(const Duration(seconds: 1)));
    }).toList();

    /// Stats hesaplama (ARTIK DİNAMİK)
    _stats = {
      "Gelen Teklifler": _cars.length,
      "Atama Yapılmayanlar": 0,
      "Arandı": _cars.where((e) => e.status == "Arandı").length,
      "Olumlu": _cars.where((e) => e.status == "Olumlu").length,
      "Olumsuz": _cars.where((e) => e.status == "Olumsuz").length,
      "Alındı": _cars.where((e) => e.status == "Alındı").length,
      "Tekrar Aranacak": _cars.where((e) => e.status == "Tekrar Aranacak").length,
      "Paslama": _cars.where((e) => e.status == "Paslama").length,
      "Toplam Araç (Ekspertiz)": _cars.length,
      "Toplam Rapor (Ekspertiz)": _cars.length,
    };

    _isLoading = false;
    notifyListeners();
  }
}

class CarModel {
  final DateTime date;
  final String personel;
  final String kaynak;
  final String marka;
  final String plaka;
  final String status;

  CarModel(
      this.date,
      this.personel,
      this.kaynak,
      this.marka,
      this.plaka,
      this.status,
      );

  String get formattedDate =>
      "${date.day.toString().padLeft(2, '0')}."
          "${date.month.toString().padLeft(2, '0')}."
          "${date.year}";
}