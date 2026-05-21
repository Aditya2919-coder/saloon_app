
enum BookingStatus { upcoming, completed, cancelled }

class BookingModel {
  final String id;
  final String salonName;
  final String location;
  final String imageUrl;
  final List<String> services;
  final String date;
  final String time;
  final String price;
  BookingStatus status;

  BookingModel({
    required this.id,
    required this.salonName,
    required this.location,
    required this.imageUrl,
    required this.services,
    required this.date,
    required this.time,
    required this.price,
    this.status = BookingStatus.upcoming,
  });

  String get servicesString => services.join(', ');
}
