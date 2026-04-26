import '../models/kebab_place.dart';

class KebabService {
  // Nasza tymczasowa baza danych (mock)
  List<KebabPlace> getMockKebabs() {
    return [
      KebabPlace(id: '1', name: 'Alaturka', rating: 4.8, studentDiscount: true, lat: 50.291, lng: 18.667),
      KebabPlace(id: '2', name: 'Się Kręci', rating: 4.6, studentDiscount: true, lat: 50.293, lng: 18.662),
      KebabPlace(id: '3', name: 'Złoty Osioł', rating: 4.2, studentDiscount: false, lat: 50.295, lng: 18.669),
    ];
  }

  // Funkcja szukająca najlepszego dopasowania
  KebabPlace? findBestMatch({required bool isStudent, required int hungerLevel}) {
    final allKebabs = getMockKebabs();
    
    if (isStudent) {
      // Jeśli student, szuka kebaba ze zniżką
      return allKebabs.firstWhere(
        (kebab) => kebab.studentDiscount, 
        orElse: () => allKebabs.first
      );
    }
    
    return allKebabs.first;
  }
}