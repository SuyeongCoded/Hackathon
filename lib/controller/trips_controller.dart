import 'package:project/data/trip.dart';
import 'package:get/get.dart';

class TripsController extends GetxController {
  var selectedTransport = ''.obs;
  var minDepartureTime = DateTime(
    2026,
    2,
    20,
    0,
    0,
  ).obs; 

  var trips = <Trip>[
    Trip(
      name: 'Mountain Adventure',
      transportMode: 'Bus',
      budget: 50,
      departurePlace: 'Algiers',
      destination: 'Tikjda',
      departureTime: DateTime(2026, 2, 20, 8, 0),
    ),
    Trip(
      name: 'City Tour',
      transportMode: 'Train',
      budget: 30,
      departurePlace: 'Oran',
      destination: 'Tlemcen',
      departureTime: DateTime(2026, 2, 21, 9, 0),
    ),
    Trip(
      name: 'Beach Relaxation',
      transportMode: 'Taxi',
      budget: 40,
      departurePlace: 'Annaba',
      destination: 'El Kala',
      departureTime: DateTime(2026, 2, 22, 7, 0),
    ),
    Trip(
      name: 'Desert Trip',
      transportMode: 'Bus',
      budget: 70,
      departurePlace: 'Ghardaia',
      destination: 'Timimoun',
      departureTime: DateTime(2026, 2, 23, 6, 30),
    ),
    Trip(
      name: 'Historical Tour',
      transportMode: 'Train',
      budget: 35,
      departurePlace: 'Constantine',
      destination: 'Setif',
      departureTime: DateTime(2026, 2, 24, 10, 0),
    ),
    Trip(
      name: 'Coastal Escape',
      transportMode: 'Taxi',
      budget: 45,
      departurePlace: 'Bejaia',
      destination: 'Skikda',
      departureTime: DateTime(2026, 2, 25, 8, 45),
    ),
    Trip(
      name: 'Nature Hike',
      transportMode: 'Bus',
      budget: 55,
      departurePlace: 'Batna',
      destination: 'Djurdjura',
      departureTime: DateTime(2026, 2, 26, 7, 15),
    ),
    Trip(
      name: 'Cultural Visit',
      transportMode: 'Train',
      budget: 25,
      departurePlace: 'Algiers',
      destination: 'Tipaza',
      departureTime: DateTime(2026, 2, 27, 9, 30),
    ),
    Trip(
      name: 'River Cruise',
      transportMode: 'Bus',
      budget: 60,
      departurePlace: 'Setif',
      destination: 'Bordj Bou Arreridj',
      departureTime: DateTime(2026, 2, 28, 6, 0),
    ),
    Trip(
      name: 'Weekend Getaway',
      transportMode: 'Taxi',
      budget: 50,
      departurePlace: 'Oran',
      destination: 'Mostaganem',
      departureTime: DateTime(2026, 2, 29, 7, 45),
    ),
  ].obs;

List<Trip> get filteredTrips => trips.where((t) {
  final transportMatch =
      selectedTransport.value.isEmpty ||
      t.transportMode == selectedTransport.value;

  final timeMatch =
      t.departureTime.hour > minDepartureTime.value.hour ||
      (t.departureTime.hour == minDepartureTime.value.hour &&
          t.departureTime.minute >= minDepartureTime.value.minute);

  return transportMatch && timeMatch;
}).toList();
}
