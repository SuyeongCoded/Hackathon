class Trip {
  final String name;          
  final String transportMode; 
  final double budget;       
  final DateTime departureTime;
  final String departurePlace;
  final String destination;


  Trip({
    required this.name,
    required this.transportMode,
    required this.budget,
    required this.departureTime,
    required this.departurePlace,
    required this.destination,
  });
}
