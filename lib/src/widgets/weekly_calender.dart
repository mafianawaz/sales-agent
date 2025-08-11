import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sales_agent/src/utils/constants.dart';
import '../modules/calender/logic.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'followup_calender_event.dart';


class WeeklyCalendarGridView extends StatelessWidget {
  final CalenderLogic controller = Get.put(CalenderLogic());

  WeeklyCalendarGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
      children: [
        Container(
          height: mQ.height * 0.65,
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: SfCalendar(
            view: CalendarView.day,
            initialDisplayDate: controller.selectedDateWeekly.value,
            onTap: (details) {
              if (details.date != null) {
                controller.selectDateForWeekly(details.date!);
              }
            },
            dataSource: FollowUpDataSource(controller.followUps),
            timeSlotViewSettings: const TimeSlotViewSettings(
              startHour: 9,
              endHour: 22,
              timeIntervalHeight: 30,
              timeFormat: 'HH:mm',
            ),
            todayHighlightColor: primaryColor,
            selectionDecoration: const BoxDecoration(),
            headerStyle: CalendarHeaderStyle(
              backgroundColor: primaryColor,
              textStyle: const TextStyle(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 10),

        /// Agenda Section
        Obx(() {
          final selectedDate = controller.selectedDateWeekly.value;
          final followUps = controller.selectedFollowUpsWeekly;

          if (followUps.isEmpty) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Text(
                DateFormat("d MMMM yyyy").format(selectedDate),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            );
          }

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormat("d MMMM yyyy").format(selectedDate),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                ...followUps.map((f) => FollowUpCardExpandable(
                  name: f.name ?? 'Mariano',
                  avatarUrl: logo,
                  title: f.title,
                  description: f.description ?? 'Card Description',
                  date: f.start,
                )),
              ],
            ),
          );
        }),
        /// Agenda Section
        // Obx(() {
        //   final selectedDate = controller.selectedDate.value;
        //   final isToday = controller.isSameDay(selectedDate, DateTime.now());
        //   final followUps = controller.selectedFollowUps;
        //
        //   // ✅ Only show agenda if selected date is today or user tapped any date
        //   if (!isToday && followUps.isEmpty) {
        //     return const SizedBox.shrink(); // Hide agenda for non-today empty dates
        //   }
        //
        //   return Container(
        //     margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
        //     padding: const EdgeInsets.all(12),
        //     decoration: BoxDecoration(
        //       color: Colors.white,
        //       borderRadius: BorderRadius.circular(14),
        //       border: Border.all(color: Colors.grey.shade200),
        //     ),
        //     child: Column(
        //       crossAxisAlignment: CrossAxisAlignment.start,
        //       children: [
        //         Text(
        //           DateFormat("d MMMM yyyy").format(selectedDate),
        //           style: const TextStyle(fontWeight: FontWeight.w600),
        //         ),
        //         const SizedBox(height: 8),
        //         if (followUps.isEmpty)
        //           const Text("No follow-ups", style: TextStyle(color: Colors.grey)),
        //         ...followUps.map((f) => FollowUpCardExpandable(
        //           name: f.name ?? 'Mariano',
        //           avatarUrl: logo,
        //           title: f.title,
        //           description: f.description ?? 'Card Description',
        //           date: f.start,
        //         )),
        //       ],
        //     ),
        //   );
        // }),

      ],
    ));
  }
}
class FollowUpDataSource extends CalendarDataSource {
  FollowUpDataSource(List<FollowUp> source) {
    appointments = source
        .map((f) => Appointment(
      startTime: f.start,
      endTime: f.end,
      subject: f.title,
      color: f.color,
    ))
        .toList();
  }
}



class FollowUpMonthlyDataSource extends CalendarDataSource {
  FollowUpMonthlyDataSource(List<FollowUp> source) {
    appointments = source
        .map((f) => Appointment(
      startTime: f.start,
      endTime: f.end,
      subject: f.title,
      color: f.color,
    )).toList();
  }
}

class MonthlyCalendarGridView extends StatelessWidget {
  final CalenderLogic controller = Get.put(CalenderLogic());

  MonthlyCalendarGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
      children: [
        Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: SfCalendar(
            view: CalendarView.month,
            initialDisplayDate: controller.selectedDateMonthly.value,
            onTap: (details) {
              if (details.date != null) {
                controller.selectDateForMonthly(details.date!);
              }
            },
            dataSource: FollowUpMonthlyDataSource(controller.followUps),
            todayHighlightColor: primaryColor,
            headerStyle: CalendarHeaderStyle(
              backgroundColor: primaryColor,
              textStyle: const TextStyle(color: Colors.white),
            ),
            selectionDecoration: const BoxDecoration(
            ),
            monthCellBuilder: (context, details) {
              final date = details.date;
              final cellFollowUps = controller.followUps
                  .where((f) =>
              f.start.year == date.year &&
                  f.start.month == date.month &&
                  f.start.day == date.day)
                  .toList();

              final isSelected = controller.isSameDay(date, controller.selectedDateMonthly.value);

              return Container(
                decoration: BoxDecoration(
                  color: isSelected ? Colors.blue.shade50 : Colors.transparent,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      '${date.day}',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        color: isSelected ? primaryColor : Colors.black,
                      ),
                    ),

                    const SizedBox(height: 1),

                    if (cellFollowUps.isNotEmpty)
                      Wrap(
                        spacing: 4,
                        runSpacing: 2,
                        children: [
                          ...cellFollowUps.take(2).map((f) => Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: f.color,
                              shape: BoxShape.circle,
                            ),
                          )),
                          if (cellFollowUps.length > 2)
                            Text(
                              '+${cellFollowUps.length - 2}',
                              style: const TextStyle(fontSize: 8, color: Colors.grey),
                            ),
                        ],
                      ),
                  ],
                ),
              );
            },

            monthViewSettings: const MonthViewSettings(
              appointmentDisplayMode: MonthAppointmentDisplayMode.none,
            ),
          ),
        ),
        SizedBox(height: 10,),
        /// Agenda Section
        Obx(() {
          final selectedDate = controller.selectedDateMonthly.value;
          final followUps = controller.selectedFollowUpsMonthly;

          if (followUps.isEmpty) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal:0, vertical: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Text(
                DateFormat("d MMMM yyyy").format(selectedDate),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            );
          }

          return Container(
            margin: const EdgeInsets.symmetric(horizontal:0, vertical: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormat("d MMMM yyyy").format(selectedDate),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                ...followUps.map((f) => FollowUpCardExpandable(
                  name: f.name ?? 'Mariano',
                  avatarUrl: logo,
                  title: f.title,
                  description: f.description ?? 'Card Description',
                  date: f.start,
                )),
              ],
            ),
          );
        }),
      ],
    ));
  }
}
