import 'package:get/get.dart';
import '../model/booking_model.dart';
import '../../booking/controller/booking_summary_controller.dart';
import '../../mens_service_screen/controller/salon_details_controller.dart';
import '../../datetime/date_time_controller.dart';

class BookingsController extends GetxController {
  // Global list of all bookings
  final List<BookingModel> _bookings = [];

  List<BookingModel> get bookings => _bookings;

  // Tab filtering indices
  int selectedTabIndex = 0;

  void selectTab(int index) {
    selectedTabIndex = index;
    update();
  }

  // Filtered lists for each tab
  List<BookingModel> get upcomingBookings =>
      _bookings.where((b) => b.status == BookingStatus.upcoming).toList();
  List<BookingModel> get completedBookings =>
      _bookings.where((b) => b.status == BookingStatus.completed).toList();
  List<BookingModel> get cancelledBookings =>
      _bookings.where((b) => b.status == BookingStatus.cancelled).toList();

  @override
  void onInit() {
    super.onInit();
    _loadInitialMockData(); // Initial mock data as requested for UI layout testing
  }

  void _loadInitialMockData() {
    _bookings.addAll([
      BookingModel(
        id: "BK01",
        salonName: "Hair Avenue",
        location: "Lakewood, California",
        imageUrl: "assets/images/hair-havenue-img.jpg",
        services: ["Hair Cut", "Hair Wash"],
        date: "Sep 10, 2024",
        time: "9:30 AM",
        price: "\$15.00",
        status: BookingStatus.upcoming,
      ),
      BookingModel(
        id: "BK02",
        salonName: "Hair Avenue",
        location: "Lakewood, California",
        imageUrl: "assets/images/hair-havenue-img.jpg",
        services: ["Hair Styling"],
        date: "Sep 28, 2024",
        time: "9:30 AM",
        price: "\$15.00",
        status: BookingStatus.upcoming,
      ),
      BookingModel(
        id: "BK03",
        salonName: "CL Salon",
        location: "Lakewood, California",
        imageUrl: "assets/images/central-salon-img.jpg",
        services: ["Hair Cut", "Hair Wash"],
        date: "Sep 5, 2024",
        time: "11:30 AM",
        price: "\$15.00",
        status: BookingStatus.completed,
      ),
      BookingModel(
        id: "BK04",
        salonName: "Mcolors Beauty Salon",
        location: "Lakewood, California",
        imageUrl: "assets/images/style-studio-img.jpg",
        services: ["Hair Cut", "Hair Wash"],
        date: "Aug 15, 2024",
        time: "9:00 AM",
        price: "\$15.00",
        status: BookingStatus.completed,
      ),
      BookingModel(
        id: "BK05",
        salonName: "Hair Avenue",
        location: "Lakewood, California",
        imageUrl: "assets/images/hair-havenue-img.jpg",
        services: ["Hair Cut", "Hair Wash"],
        date: "Sep 27, 2024",
        time: "11:30 AM",
        price: "\$15.00",
        status: BookingStatus.cancelled,
      ),

    ]);
    update();
  }

  void addBooking(BookingModel booking) {
    _bookings.insert(0, booking); // Add new booking to top
    update();
  }

  void createBookingFromSummary() {
    try {
      final summary = Get.find<BookingSummaryController>();
      final salon = Get.find<SalonDetailsController>();
      final dateTime = Get.find<DateTimeController>();

      final d = dateTime.dates[dateTime.selectedDateIndex!];
      final t = dateTime.times[dateTime.selectedTimeIndex!];

      final List<String> bookedServices = [];
      for (int i in salon.selectedServices) {
        bookedServices.add(salon.availableServices[i]['name']);
      }

      final newBooking = BookingModel(
        id: "BK${DateTime.now().millisecondsSinceEpoch}",
        salonName: summary.salonData['title'] ?? "Hair Avenue",
        location: summary.salonData['location'] ?? "Lakewood, California",
        imageUrl: summary.salonData['imageUrl'] ?? "",
        services: bookedServices,
        date: "${d['day']}, ${d['date']}",
        time: t['time'],
        price: summary.total,
        status: BookingStatus.upcoming,
      );

      addBooking(newBooking);
    } catch (e) {
      print("Error creating booking: $e");
    }
  }

  void cancelBooking(String id) {
    int index = _bookings.indexWhere((b) => b.id == id);
    if (index >= 0) {
      _bookings[index].status = BookingStatus.cancelled;
      update();
    }
  }

  void completeBooking(String id) {
    int index = _bookings.indexWhere((b) => b.id == id);
    if (index >= 0) {
      _bookings[index].status = BookingStatus.completed;
      update();
    }
  }
}
