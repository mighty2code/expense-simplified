// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:expense_simplified/core/theme/app_colors.dart';
import 'package:expense_simplified/core/constants/strings.dart';
import 'package:expense_simplified/core/theme/app_text_theme.dart';
import 'package:expense_simplified/core/theme/app_theme.dart';
import 'package:expense_simplified/core/utils/extensions.dart';

class AppDatePicker extends StatefulWidget {
  final DateTime? selectedDate;
  final DateTime? minimumDate;
  final DateTime? maximumDate;
  final void Function(DateTime selectedDate)? onInit;
  final void Function(DateTime selectedDate)? onChange;
  final Color highlightColor;

  const AppDatePicker({
    super.key,
    this.selectedDate,
    this.minimumDate,
    this.maximumDate,
    this.onInit,
    this.onChange,
    this.highlightColor = AppColors.primaryLight,
  });

  @override
  State<AppDatePicker> createState() => _AppDatePickerState();
}

class _AppDatePickerState extends State<AppDatePicker> {
  DateTime selectedDate = DateTime.now().date;
  DateTime minimumDate = DateTime(1900).date;
  DateTime maximumDate = DateTime.now().date;
  late FixedExtentScrollController _dayController;
  late FixedExtentScrollController _monthController;
  late FixedExtentScrollController _yearController;

  int get minDayValue => selectedDate.hasSameMonth(minimumDate) && selectedDate.hasSameYear(minimumDate) ? minimumDate.day : 1;

  int get minMonthValue => selectedDate.hasSameYear(minimumDate) ? minimumDate.month : 1;

  @override
  void initState() {
    super.initState();
    if (widget.minimumDate != null) {
      minimumDate = widget.minimumDate!.date;
    }
    if (widget.maximumDate != null) {
      maximumDate = widget.maximumDate!.date;
    }

    if (widget.selectedDate != null) {
      final date = widget.selectedDate!.date;
      // Ensure it's within the range
      if (date.isBefore(minimumDate) || date.isAfter(maximumDate)) {
        // Out of range → fallback to minimumDate, maximumDate, or today
        selectedDate = maximumDate;
      } else {
        selectedDate = date;
      }
    }

    _dayController = FixedExtentScrollController(initialItem: selectedDate.day - 1);
    _monthController = FixedExtentScrollController(initialItem: selectedDate.month - 1);
    _yearController = FixedExtentScrollController(initialItem: selectedDate.year - minimumDate.year);

    widget.onInit?.call(selectedDate);
  }

  @override
  void dispose() {
    _dayController.dispose();
    _monthController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  void _animateControllerTo(FixedExtentScrollController controller, int target) {
    if (controller.hasClients) {
      controller.animateToItem(target, duration: const Duration(milliseconds: 200), curve: Curves.easeOut);
    }
  }

  Widget _buildPicker({
    required int selectedValue,
    required int minValue,
    required int maxValue,
    required ValueChanged<int> onChanged,
    required FixedExtentScrollController scrollController,
  }) {
    final theme = Theme.of(context);
    return SizedBox(
      height: Dimensions.h(300),
      width: Dimensions.w(80),
      child: ListWheelScrollView.useDelegate(
        itemExtent: 40,
        perspective: 0.002,
        physics: FixedExtentScrollPhysics(),
        onSelectedItemChanged: (index) {
          onChanged(minValue + index);
        },
        controller: scrollController,
        childDelegate: ListWheelChildBuilderDelegate(
          builder: (context, index) {
            int value = minValue + index;
            if (value < minValue || value > maxValue) return null;

            bool isSelected = value == selectedValue;
            int distance = (value - selectedValue).abs();

            double opacity = 1.0 - (distance * 0.25);
            if (opacity < 0.2) opacity = 0.2;

            return Center(
              child: Text(
                value.toString().padLeft(2, '0'),
                style: TextStyle(
                  fontSize: isSelected ? 22 : 18,
                  color: isSelected ? widget.highlightColor : theme.colorScheme.onSurface.withOpacity(opacity),
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  DateTime _clampDate(DateTime date) {
    // Fix overflow days (like Feb 30)
    final daysInMonth = DateTime(date.year, date.month + 1, 0).day;
    final safeDay = date.day.clamp(1, daysInMonth);

    final safeDate = DateTime(date.year, date.month, safeDay);

    // Clamp within min/max range
    if (safeDate.isBefore(minimumDate)) {
      // ensure scroll stays valid if clamped
      if (selectedDate.day != minimumDate.day) {
        _animateControllerTo(_dayController, minimumDate.day);
      }
      if (selectedDate.month != minimumDate.month) {
        _animateControllerTo(_monthController, minimumDate.month);
      }
      if (selectedDate.year != minimumDate.year) {
        _animateControllerTo(_yearController, minimumDate.year);
      }
      return minimumDate;
    }
    if (safeDate.isAfter(maximumDate)) {
      // ensure scroll stays valid if clamped
      if (selectedDate.day != maximumDate.day) {
        _animateControllerTo(_dayController, maximumDate.day);
      }
      if (selectedDate.month != maximumDate.month) {
        _animateControllerTo(_monthController, maximumDate.month);
      }
      if (selectedDate.year != maximumDate.year) {
        _animateControllerTo(_yearController, maximumDate.year);
      }
      return maximumDate;
    }
    return safeDate;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final headerStyle = AppTextStyle.afacad500(fontSize: 20.sp, color: theme.colorScheme.onSurface.withAlpha(125));

    return Column(
      children: [
        // Header Row
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(AppStrings.date.capitalizeAll, style: headerStyle),
              Text(AppStrings.month.capitalizeAll, style: headerStyle),
              Text(AppStrings.year.capitalizeAll, style: headerStyle),
            ],
          ),
        ),
        Stack(
          alignment: Alignment.center,
          children: [
            // Highlight lines
            Container(
              height: Dimensions.h(50),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    theme.colorScheme.background, // 0%
                    AppThemes.isLightTheme(context) ? theme.colorScheme.primary : theme.colorScheme.onSurface, // 52%
                    theme.colorScheme.background, // 100%
                  ],
                  stops: [0.0, 0.52, 1.0],
                ),
              ),
              child: Container(
                margin: EdgeInsets.symmetric(vertical: Dimensions.h(2)),
                color: theme.colorScheme.background,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildPicker(
                  scrollController: _dayController,
                  selectedValue: selectedDate.day,
                  minValue: minDayValue,
                  maxValue: selectedDate.hasSameMonth(maximumDate) && selectedDate.hasSameYear(maximumDate)
                      ? maximumDate.day
                      : selectedDate.daysInMonth,
                  onChanged: (day) {
                    final newDate = _clampDate(selectedDate.copyWith(day: day));
                    setState(() => selectedDate = newDate);
                    widget.onChange?.call(newDate);
                  },
                ),
                _buildPicker(
                  scrollController: _monthController,
                  selectedValue: selectedDate.month,
                  minValue: minMonthValue,
                  maxValue: selectedDate.hasSameYear(maximumDate) ? maximumDate.month : 12,
                  onChanged: (month) {
                    final newDate = _clampDate(selectedDate.copyWith(month: month));
                    setState(() => selectedDate = newDate);
                    widget.onChange?.call(newDate);
                  },
                ),
                _buildPicker(
                  scrollController: _yearController,
                  selectedValue: selectedDate.year,
                  minValue: minimumDate.year,
                  maxValue: maximumDate.year,
                  onChanged: (year) {
                    final newDate = _clampDate(selectedDate.copyWith(year: year));
                    setState(() => selectedDate = newDate);
                    widget.onChange?.call(newDate);
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
