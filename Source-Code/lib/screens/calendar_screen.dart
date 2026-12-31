import 'package:material_ui/material_ui.dart';

import '../models/project.dart';
import '../services/project_service.dart';
import '../theme/app_theme.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late DateTime _focusedMonth;
  late DateTime _selectedDay;

  final List<_CalendarEvent> _events = [
    _CalendarEvent(date: DateTime(2026, 4, 5), title: 'Mural Painting Day', type: 'Event', detail: 'Riverside Community Wall', color: AppColors.purple),
    _CalendarEvent(date: DateTime(2026, 4, 6), title: 'Kids Chalk Art Jam', type: 'Painting', detail: 'Central Park Wall', color: Color(0xFFE97FA8)),
    _CalendarEvent(date: DateTime(2026, 4, 9), title: 'Street Art Basics Workshop', type: 'Event', detail: 'Youth Center Canvas', color: Color(0xFF4FA8D8)),
    _CalendarEvent(date: DateTime(2026, 4, 12), title: 'Community Wall Clean-Up', type: 'Event', detail: 'Harbor Brick Wall', color: AppColors.purpleDeep),
    _CalendarEvent(date: DateTime(2026, 4, 15), title: 'Downtown Color Lane Deadline', type: 'Deadline', detail: 'Project milestone due', color: Color(0xFFF0A04B)),
    _CalendarEvent(date: DateTime(2026, 4, 20), title: 'Spring Wall Painting', type: 'Painting', detail: 'Market Street mural session', color: Color(0xFFE97FA8)),
  ];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _focusedMonth = DateTime(now.year, now.month);
    _selectedDay = DateTime(now.year, now.month, now.day);
  }

  List<_CalendarEvent> _eventsFor(DateTime day, List<Project> projects) {
    final items = [..._events];
    for (final p in projects) {
      if (p.status != ProjectStatuses.completed) {
        final deadline = DateTime(p.updatedAt.year, p.updatedAt.month, p.updatedAt.day).add(const Duration(days: 14));
        items.add(_CalendarEvent(date: deadline, title: '${p.title} deadline', type: 'Deadline', detail: p.location, color: const Color(0xFFF0A04B)));
      }
    }
    return items.where((e) => e.date.year == day.year && e.date.month == day.month && e.date.day == day.day).toList();
  }

  bool _hasEvent(DateTime day, List<Project> projects) => _eventsFor(day, projects).isNotEmpty;

  void _changeMonth(int delta) {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + delta);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final monthLabel = '${_monthName(_focusedMonth.month)} ${_focusedMonth.year}';
    final daysInMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 0).day;
    final firstWeekday = DateTime(_focusedMonth.year, _focusedMonth.month, 1).weekday % 7; // Sun=0
    final totalCells = ((firstWeekday + daysInMonth) <= 35) ? 35 : 42;

    return Scaffold(
      appBar: AppBar(title: const Text('Calendar')),
      body: SafeArea(
        child: ValueListenableBuilder<List<Project>>(
          valueListenable: ProjectService.instance.projects,
          builder: (context, projects, _) {
            final selectedEvents = _eventsFor(_selectedDay, projects);
            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                Text('Community calendar', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                const SizedBox(height: 6),
                Text('Upcoming art events, project deadlines, and painting sessions.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: AppColors.line)),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          IconButton(onPressed: () => _changeMonth(-1), icon: const Icon(Icons.chevron_left_rounded)),
                          Expanded(child: Center(child: Text(monthLabel, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)))),
                          IconButton(onPressed: () => _changeMonth(1), icon: const Icon(Icons.chevron_right_rounded)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: const [
                          _Weekday('Sun'), _Weekday('Mon'), _Weekday('Tue'), _Weekday('Wed'), _Weekday('Thu'), _Weekday('Fri'), _Weekday('Sat'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: totalCells,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, mainAxisSpacing: 6, crossAxisSpacing: 6),
                        itemBuilder: (context, index) {
                          final dayNum = index - firstWeekday + 1;
                          if (dayNum < 1 || dayNum > daysInMonth) return const SizedBox();
                          final day = DateTime(_focusedMonth.year, _focusedMonth.month, dayNum);
                          final selected = day.year == _selectedDay.year && day.month == _selectedDay.month && day.day == _selectedDay.day;
                          final hasEvent = _hasEvent(day, projects);
                          return GestureDetector(
                            onTap: () => setState(() => _selectedDay = day),
                            child: Container(
                              decoration: BoxDecoration(
                                color: selected ? AppColors.purple : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text('$dayNum', style: TextStyle(fontWeight: FontWeight.w700, color: selected ? Colors.white : AppColors.ink)),
                                  const SizedBox(height: 4),
                                  Container(width: 5, height: 5, decoration: BoxDecoration(color: hasEvent ? (selected ? Colors.white : AppColors.pink) : Colors.transparent, shape: BoxShape.circle)),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text('On ${_monthName(_selectedDay.month)} ${_selectedDay.day}, ${_selectedDay.year}', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink)),
                const SizedBox(height: 12),
                if (selectedEvents.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.line)),
                    child: Text('No events, deadlines, or painting sessions on this day.', style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
                  )
                else
                  for (final event in selectedEvents) ...[
                    _EventTile(event: event),
                    const SizedBox(height: 10),
                  ],
                const SizedBox(height: 18),
                const Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    _Legend(color: AppColors.purple, label: 'Event'),
                    _Legend(color: Color(0xFFE97FA8), label: 'Painting'),
                    _Legend(color: Color(0xFFF0A04B), label: 'Deadline'),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  static String _monthName(int month) {
    const names = ['January','February','March','April','May','June','July','August','September','October','November','December'];
    return names[month - 1];
  }
}

class _CalendarEvent {
  const _CalendarEvent({required this.date, required this.title, required this.type, required this.detail, required this.color});
  final DateTime date;
  final String title;
  final String type;
  final String detail;
  final Color color;
}

class _Weekday extends StatelessWidget {
  const _Weekday(this.label);
  final String label;
  @override
  Widget build(BuildContext context) {
    return Expanded(child: Center(child: Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.muted))));
  }
}

class _EventTile extends StatelessWidget {
  const _EventTile({required this.event});
  final _CalendarEvent event;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: AppColors.line)),
      child: Row(
        children: [
          Container(width: 10, height: 42, decoration: BoxDecoration(color: event.color, borderRadius: BorderRadius.circular(999))),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(event.title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink)),
                const SizedBox(height: 2),
                Text(event.detail, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(color: event.color.withOpacity(0.1), borderRadius: BorderRadius.circular(999)),
            child: Text(event.type, style: TextStyle(color: event.color, fontSize: 11, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label});
  final Color color;
  final String label;
  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)), const SizedBox(width: 6), Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 12, fontWeight: FontWeight.w600))]);
  }
}
