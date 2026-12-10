import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:mohe_center/widgets/date_picker/choice_box.dart';
import 'package:mohe_center/widgets/date_picker/date_box_tile.dart';

class BoxedDatePicker extends HookWidget {
  const BoxedDatePicker({
    super.key,
    required this.selectedDate,
    required this.onChanged,
    this.startYear = 2020,
    this.endYear = 2100,
    this.header,
  });

  final DateTime selectedDate;
  final ValueChanged<DateTime> onChanged;
  final int startYear;
  final int endYear;
  final String? header;

  static const List<String> _monthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  int _daysInMonth(int year, int month) {
    // Day 0 of the next month is the last day of the target month.
    return DateTime(year, month + 1, 0).day;
  }

  void _updateDate({
    int? day,
    int? month,
    int? year,
    required ValueChanged<DateTime> onChanged,
  }) {
    final targetYear = year ?? selectedDate.year;
    final targetMonth = month ?? selectedDate.month;
    final maxDay = _daysInMonth(targetYear, targetMonth);
    final targetDay = (day ?? selectedDate.day).clamp(1, maxDay);

    onChanged(DateTime(targetYear, targetMonth, targetDay));
  }

  @override
  Widget build(BuildContext context) {
    final dayController = useMemoized(FlyoutController.new);
    final monthController = useMemoized(FlyoutController.new);
    final yearController = useMemoized(FlyoutController.new);
    useEffect(() {
      return () {
        dayController.dispose();
        monthController.dispose();
        yearController.dispose();
      };
    }, [dayController, monthController, yearController]);

    final theme = FluentTheme.of(context);
    final date = selectedDate;
    final maxDays = _daysInMonth(date.year, date.month);
    final years = [for (int y = startYear; y <= endYear; y++) y];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (header != null) ...[
          Text(header!, style: theme.typography.bodyStrong),
          const SizedBox(height: 6),
        ],
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FlyoutTarget(
              controller: dayController,
              child: DateBoxTile(
                label: 'Day',
                value: date.day.toString().padLeft(2, '0'),
                onTap: () => _openSelectorFlyout(
                  context: context,
                  controller: dayController,
                  crossAxisCount: 7,
                  children: [
                    for (int d = 1; d <= maxDays; d++)
                      ChoiceBox(
                        text: '$d',
                        selected: d == date.day,
                        onTap: () {
                          _updateDate(day: d, onChanged: onChanged);
                          dayController.close();
                        },
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            FlyoutTarget(
              controller: monthController,
              child: DateBoxTile(
                label: 'Month',
                value: _monthNames[date.month - 1],
                onTap: () => _openSelectorFlyout(
                  context: context,
                  controller: monthController,
                  crossAxisCount: 4,
                  children: [
                    for (int m = 1; m <= 12; m++)
                      ChoiceBox(
                        text: _monthNames[m - 1],
                        selected: m == date.month,
                        onTap: () {
                          _updateDate(month: m, onChanged: onChanged);
                          monthController.close();
                        },
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            FlyoutTarget(
              controller: yearController,
              child: DateBoxTile(
                label: 'Year',
                value: '${date.year}',
                onTap: () => _openSelectorFlyout(
                  context: context,
                  controller: yearController,
                  crossAxisCount: 4,
                  children: [
                    for (final y in years)
                      ChoiceBox(
                        text: '$y',
                        selected: y == date.year,
                        onTap: () {
                          _updateDate(year: y, onChanged: onChanged);
                          yearController.close();
                        },
                      ),
                  ],
                ),
              ),
            ),
          ].reversed.toList(),
        ),
      ],
    );
  }

  void _openSelectorFlyout({
    required BuildContext context,
    required FlyoutController controller,
    required int crossAxisCount,
    required List<Widget> children,
  }) {
    controller.showFlyout(
      builder: (context) => FlyoutContent(
        child: SizedBox(
          width: crossAxisCount * 56.0 + 24,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 240),
            child: SingleChildScrollView(
              child: Wrap(spacing: 6, runSpacing: 6, children: children),
            ),
          ),
        ),
      ),
    );
  }
}
