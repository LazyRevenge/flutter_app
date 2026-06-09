import 'package:flutter/material.dart';

import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/profile_switcher.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  bool _monthView = false;

  @override
  Widget build(BuildContext context) {
    return _monthView
        ? _MonthCalendarView(onBack: () => setState(() => _monthView = false))
        : _EventsView(onOpenCalendar: () => setState(() => _monthView = true));
  }
}

class _EventsView extends StatelessWidget {
  final VoidCallback onOpenCalendar;

  const _EventsView({required this.onOpenCalendar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(26, 14, 26, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Мероприятия2',
                style: TextStyle(fontSize: 14, color: Colors.white),
              ),
              const SizedBox(height: 28),
              Row(
                children: [
                  const Expanded(child: ProfileSwitcher()),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.notifications,
                      color: AppColors.primary,
                      size: 23,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Expanded(
                    child: Text(
                      'Мероприятия',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: onOpenCalendar,
                    icon: const Icon(
                      Icons.calendar_month,
                      color: AppColors.primary,
                      size: 28,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const _DateStrip(),
              const SizedBox(height: 24),
              const _EventCard(
                title: 'Флюорография',
                policy: 'ОМС',
                time: '12:00',
                icon: Icons.local_hospital_outlined,
              ),
              const SizedBox(height: 12),
              const _EventCard(
                title: 'УЗИ',
                policy: 'ДМС',
                time: '15:00',
                icon: Icons.monitor_heart_outlined,
              ),
              const Spacer(),
              Center(
                child: Column(
                  children: [
                    const Text(
                      'Добавить события',
                      style: TextStyle(fontSize: 14, color: Colors.black),
                    ),
                    const SizedBox(height: 4),
                    FilledButton(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(106, 26),
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      child: const Text(
                        'Запись ко врачу',
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }
}

class _DateStrip extends StatelessWidget {
  const _DateStrip();

  @override
  Widget build(BuildContext context) {
    const dates = [
      ('15', 'ВС', false),
      ('16', 'ПН', false),
      ('17', 'ВТ', true),
      ('18', 'СР', false),
      ('19', 'ЧТ', false),
      ('20', 'ПТ', false),
    ];

    return Row(
      children: dates
          .map(
            (date) => Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 6),
                child: _DatePill(
                  day: date.$1,
                  weekday: date.$2,
                  selected: date.$3,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _DatePill extends StatelessWidget {
  final String day;
  final String weekday;
  final bool selected;

  const _DatePill({
    required this.day,
    required this.weekday,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : const Color(0xFFE3E3EA),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            day,
            style: TextStyle(
              fontSize: 29,
              height: 0.9,
              fontWeight: FontWeight.w900,
              color: selected ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            weekday,
            style: TextStyle(
              fontSize: 14,
              height: 1,
              color: selected ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  final String title;
  final String policy;
  final String time;
  final IconData icon;

  const _EventCard({
    required this.title,
    required this.policy,
    required this.time,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 106,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 90,
            height: 86,
            decoration: BoxDecoration(
              color: const Color(0xFFE7F3FF),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.primary, size: 46),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                  ),
                ),
                Text(policy, style: const TextStyle(fontSize: 14)),
                const SizedBox(height: 7),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFBFE0FF),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(time, style: const TextStyle(fontSize: 14)),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Запланированно',
                  style: TextStyle(fontSize: 13, color: Colors.black),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthCalendarView extends StatelessWidget {
  final VoidCallback onBack;

  const _MonthCalendarView({required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(26, 14, 26, 18),
              color: const Color(0xFFE3E3E6),
              child: const Text(
                'Мероприятия2',
                style: TextStyle(fontSize: 14, color: Colors.white),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(26, 14, 26, 0),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: onBack,
                        icon: const Icon(
                          Icons.arrow_back_ios_new,
                          color: AppColors.primary,
                          size: 36,
                        ),
                      ),
                      const Spacer(),
                      const _SegmentedPeriod(),
                      const Spacer(),
                      const SizedBox(width: 48),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const _MonthBlock(
                    title: 'Февраль',
                    days: 28,
                    firstWeekdayIndex: 6,
                    selectedDays: {17, 26},
                  ),
                  const Divider(height: 30, color: Colors.black54),
                  const _MonthBlock(
                    title: 'Март',
                    days: 31,
                    firstWeekdayIndex: 6,
                    selectedDays: {2, 13},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SegmentedPeriod extends StatelessWidget {
  const _SegmentedPeriod();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 162,
      height: 18,
      decoration: BoxDecoration(
        color: const Color(0xFF84BDF4),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text('Месяц', style: TextStyle(fontSize: 8)),
              ),
            ),
          ),
          const Expanded(
            child: Center(
              child: Text(
                'Год',
                style: TextStyle(fontSize: 8, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthBlock extends StatelessWidget {
  final String title;
  final int days;
  final int firstWeekdayIndex;
  final Set<int> selectedDays;

  const _MonthBlock({
    required this.title,
    required this.days,
    required this.firstWeekdayIndex,
    required this.selectedDays,
  });

  @override
  Widget build(BuildContext context) {
    const weekdays = ['ПН', 'ВТ', 'СР', 'ЧТ', 'ПТ', 'СБ', 'ВС'];
    final cells = <int?>[
      ...List<int?>.filled(firstWeekdayIndex, null),
      ...List<int>.generate(days, (index) => index + 1),
    ];

    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 7,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.35,
          children: weekdays
              .map(
                (day) => Center(
                  child: Text(
                    day,
                    style: TextStyle(
                      fontSize: 15,
                      color: day == 'СБ' || day == 'ВС'
                          ? Colors.red
                          : Colors.black,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        GridView.count(
          crossAxisCount: 7,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.3,
          children: cells
              .map(
                (day) => Center(
                  child: day == null
                      ? const SizedBox.shrink()
                      : _CalendarDay(
                          day: day,
                          selected: selectedDays.contains(day),
                          weekend: _isWeekend(cells.indexOf(day)),
                        ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  bool _isWeekend(int cellIndex) {
    final weekdayIndex = cellIndex % 7;
    return weekdayIndex == 5 || weekdayIndex == 6;
  }
}

class _CalendarDay extends StatelessWidget {
  final int day;
  final bool selected;
  final bool weekend;

  const _CalendarDay({
    required this.day,
    required this.selected,
    required this.weekend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 27,
      height: 27,
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : Colors.transparent,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          '$day',
          style: TextStyle(
            fontSize: 16,
            color: selected
                ? Colors.white
                : weekend
                    ? Colors.red
                    : Colors.black,
          ),
        ),
      ),
    );
  }
}
