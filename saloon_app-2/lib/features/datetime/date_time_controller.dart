import 'package:get/get.dart';

class DateTimeController extends GetxController {
  int? selectedDateIndex;
  int? selectedTimeIndex;

  List<Map<String, dynamic>> times = [];

  void selectDate(int index) {
    selectedDateIndex = index;
    // Reset time selection
    selectedTimeIndex = null;
    
    // Populate times dynamically when a date is selected matching the user specs
    times = [
      {"time": "9:00 AM", "discount": "20% Off"},
      {"time": "9:30 AM", "discount": "20% Off"},
      {"time": "10:00 AM"},
      {"time": "10:30 AM"},
      {"time": "11:00 AM"},
      {"time": "11:30 AM"},
      {"time": "12:00 PM"},
      {"time": "12:30 PM"},
    ];
    update();
  }

  void selectTime(int index) {
    selectedTimeIndex = index;
    update();
  }

  final List<String> _monthNames = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
  final List<String> _weekdayNames = ["MON", "TUE", "WED", "THU", "FRI", "SAT", "SUN"];

  void addCustomDate(DateTime date) {
    String dayStr = _weekdayNames[date.weekday - 1];
    String dateStr = "${_monthNames[date.month - 1]} ${date.day}";

    // Insert the picked date right before the trailing 'More dates' card natively
    dates.insert(dates.length - 1, {
      "day": dayStr,
      "date": dateStr,
      "duration": "40 mins"
    });
    
    // Automatically select the newly inserted custom date
    selectDate(dates.length - 2); 
  }

  List<Map<String, dynamic>> dates = [
    {"day": "TUE", "date": "Sep 9", "duration": "40 mins"},
    {"day": "WED", "date": "Sep 10", "duration": "40 mins"},
    {"day": "THU", "date": "Sep 11", "duration": "40 mins"},
    {"isMore": true, "title": "More\ndates"}, // Special trailing item
  ];
}
