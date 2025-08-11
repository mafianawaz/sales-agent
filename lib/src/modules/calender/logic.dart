import 'package:flutter/material.dart';
import 'package:get/get.dart';


class CalenderLogic extends GetxController {
  var selectedView = 'Monthly'.obs;

  // Separate state for each view
  var selectedDateMonthly = DateTime.now().obs;
  var selectedFollowUpsMonthly = <FollowUp>[].obs;

  var selectedDateWeekly = DateTime.now().obs;
  var selectedFollowUpsWeekly = <FollowUp>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Set today's date for both views by default
    Future.delayed(Duration.zero, () {
      selectDateForMonthly(DateTime.now());
      selectDateForWeekly(DateTime.now());
    });
  }

  // Monthly View: date select
  void selectDateForMonthly(DateTime date) {
    selectedDateMonthly.value = date;
    selectedFollowUpsMonthly.value = _getFollowUpsFor(date);
  }

  // Weekly View: date select
  void selectDateForWeekly(DateTime date) {
    selectedDateWeekly.value = date;
    selectedFollowUpsWeekly.value = _getFollowUpsFor(date);
  }

  // Reusable follow-up filter logic
  List<FollowUp> _getFollowUpsFor(DateTime date) {
    return followUps.where((f) =>
    f.start.year == date.year &&
        f.start.month == date.month &&
        f.start.day == date.day
    ).toList();
  }

  bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  void toggleView(String view) {
    selectedView.value = view;
  }

  // Sample data
  List<FollowUp> get followUps => [
    FollowUp(
      start: DateTime.now().copyWith(hour: 11, minute: 0),
      end: DateTime.now().copyWith(hour: 13, minute: 0),
      title: 'Disponible',
      color: Colors.green.shade100,
    ),
    FollowUp(
      start: DateTime.now().copyWith(hour: 11, minute: 0),
      end: DateTime.now().copyWith(hour: 13, minute: 0),
      title: '1 Follow up due',
      color: Colors.red.shade100,
    ),
    FollowUp(
      start: DateTime.now().copyWith(hour: 13, minute: 1),
      end: DateTime.now().copyWith(hour: 19, minute: 0),
      title: 'No Follow up',
      color: Colors.blue.shade100,
    ),
    FollowUp(
      start: DateTime.now().copyWith(hour: 19, minute: 0),
      end: DateTime.now().copyWith(hour: 20, minute: 0),
      title: '1 Follow up due',
      color: Colors.yellow.shade100,
    ),
  ];
}

class FollowUp {
  final DateTime start;
  final DateTime end;
  final String title;
  final String? description;
  final Color color;
  final String? name;
  final String? avatarUrl;

  FollowUp({
    required this.start,
    required this.end,
    required this.title,
     this.description,
    required this.color,
     this.name,
     this.avatarUrl,
  });
}
