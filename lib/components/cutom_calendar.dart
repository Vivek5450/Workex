import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomCalendar extends StatelessWidget {
  final Rxn<DateTime> startDate;
  final Rxn<DateTime> endDate;

  const CustomCalendar({Key? key, required this.startDate, required this.endDate}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    DateTime firstDayOfMonth = DateTime(now.year, now.month, 1);
    DateTime lastDayOfMonth = DateTime(now.year, now.month + 1, 0);

    List<DateTime> days = List.generate(
      lastDayOfMonth.day,
          (index) => DateTime(now.year, now.month, index + 1),
    );

    return Padding(
      padding: const EdgeInsets.all(15),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7, // 7 Days a week
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
        ),
        itemCount: days.length,
        itemBuilder: (context, index) {
          DateTime day = days[index];
          bool isSelected = (startDate.value != null &&
              endDate.value != null &&
              (day.isAfter(startDate.value!) || day.isAtSameMomentAs(startDate.value!)) &&
              (day.isBefore(endDate.value!) || day.isAtSameMomentAs(endDate.value!)));
          bool isStart = startDate.value != null && day.isAtSameMomentAs(startDate.value!);
          bool isEnd = endDate.value != null && day.isAtSameMomentAs(endDate.value!);

          return GestureDetector(
            onTap: () {
              if (startDate.value == null || (startDate.value != null && endDate.value != null)) {
                startDate.value = day;
                endDate.value = null;
              } else if (endDate.value == null) {
                if (day.isAfter(startDate.value!)) {
                  endDate.value = day;
                } else {
                  startDate.value = day;
                }
              }
            },
            child: Container(
              decoration: BoxDecoration(
                color: isSelected ? Colors.blue.withOpacity(0.3) : Colors.white,
                shape: BoxShape.circle,
                border: isStart || isEnd
                    ? Border.all(color: Colors.blue, width: 2)
                    : Border.all(color: Colors.grey.shade300),
              ),

              alignment: Alignment.center,
              child: Text(
                "${day.day}",
                style: TextStyle(
                  color: isStart || isEnd ? Colors.white : Colors.black,
                  fontWeight: isStart || isEnd ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
