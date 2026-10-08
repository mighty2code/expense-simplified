import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart'; // removed — not in pubspec
import 'package:expense_simplified/core/theme/app_text_theme.dart';
import 'package:expense_simplified/core/utils/extensions.dart';

class ExpandableCalendar extends StatefulWidget {
  final bool isExpanded;
  final void Function(DateTime date)? onDateSelected;
  final List<DateIndicatorDot> indicatorDots;
  const ExpandableCalendar({super.key, this.isExpanded = false, this.onDateSelected, this.indicatorDots = const []});

  @override
  State<ExpandableCalendar> createState() => _ExpandableCalendarState();
}

class _ExpandableCalendarState extends State<ExpandableCalendar> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return AnimatedCrossFade(
      duration: Duration(milliseconds: 300),
      crossFadeState: widget.isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
      firstChild: WeekCalendar(
        selectedDate: selectedDate,
        onDateSelected: (d) {
          setState(() => selectedDate = d);
          widget.onDateSelected?.call(d);
        },
        indicatorDots: widget.indicatorDots,
      ),
      secondChild: MonthCalendar(
        selectedDate: selectedDate,
        onDateSelected: (d) {
          setState(() => selectedDate = d);
          widget.onDateSelected?.call(d);
        },
      ),
    );
  }
}

class WeekCalendar extends StatefulWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;
  final List<DateIndicatorDot> indicatorDots;

  const WeekCalendar({super.key, required this.selectedDate, required this.onDateSelected, this.indicatorDots = const []});

  @override
  State<WeekCalendar> createState() => _WeekCalendarState();
}

class _WeekCalendarState extends State<WeekCalendar> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    setSelectedScrollPosition();
    super.initState();
  }

  @override
  didUpdateWidget(WeekCalendar oldWidget) {
    if (widget.selectedDate != oldWidget.selectedDate) {
      setSelectedScrollPosition();
    }
    super.didUpdateWidget(oldWidget);
  }

  void setSelectedScrollPosition({int? day}) {
    final offset = 62.w * ((day ?? widget.selectedDate.day) - 4);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.animateTo(offset, duration: Duration(milliseconds: 800), curve: Curves.decelerate);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final startOfWeek = widget.selectedDate.startOfMonth;
    final days = List.generate(startOfWeek.daysInMonth, (i) => startOfWeek.add(Duration(days: i)));

    return SizedBox(
      height: 120.h,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        physics: ClampingScrollPhysics(),
        itemBuilder: (context, index) {
          final day = days[index];
          final isSelected = day.day == widget.selectedDate.day && day.month == widget.selectedDate.month;
          // Find the dot where the date matches
          DateIndicatorDot? dayDot = widget.indicatorDots.firstWhereOrNull(
            (d) => d.date.year == day.year && d.date.month == day.month && d.date.day == day.day,
          );
          return AnimatedContainer(
            duration: Duration(milliseconds: 200),
            width: 62.w,
            margin: EdgeInsets.symmetric(horizontal: 0, vertical: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: isSelected ? Border.all(color: theme.colorScheme.primary.op(0.4), width: 1) : null,
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              splashColor: theme.colorScheme.onSurface.op(0.05),
              highlightColor: theme.colorScheme.onSurface.op(0.1),
              onTap: () {
                widget.onDateSelected(day);
                setSelectedScrollPosition(day: day.day);
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Opacity(
                  opacity: 1,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        day.format('E')[0], // M, T, W
                        style: AppTextStyle.poppins(fontSize: 13.sp),
                      ),
                      SizedBox(height: 6),
                      Text("${day.day}", style: AppTextStyle.poppins(fontSize: 16.sp)),
                      SizedBox(height: 6),
                      // Dot indicator (for status)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: dayDot?.color ?? Colors.transparent, // example
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class MonthCalendar extends StatelessWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  const MonthCalendar({super.key, required this.selectedDate, required this.onDateSelected});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TableCalendar(
      focusedDay: selectedDate,
      firstDay: DateTime(2000),
      lastDay: DateTime(2100),
      calendarStyle: CalendarStyle(
        todayDecoration: BoxDecoration(
          border: Border.all(color: theme.colorScheme.primary, width: 2),
          shape: BoxShape.circle,
        ),
        selectedDecoration: BoxDecoration(color: theme.colorScheme.primary.withValues(alpha: 0.8), shape: BoxShape.circle),
        markersMaxCount: 1,
        markerDecoration: BoxDecoration(color: theme.colorScheme.primary),
      ),
      headerStyle: HeaderStyle(formatButtonVisible: false, titleCentered: true),
      selectedDayPredicate: (day) => isSameDay(day, selectedDate),
      onDaySelected: (day, _) => onDateSelected(day),
    );
  }
}

class DateIndicatorDot {
  final Color color;
  final DateTime date;

  DateIndicatorDot({required this.color, required this.date});
}
