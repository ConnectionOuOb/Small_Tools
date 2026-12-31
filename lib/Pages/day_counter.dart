import '../Components/date.dart';
import '../l10n/strings.dart';
import '../logic/dates.dart';
import 'package:flutter/material.dart';

class DayCounter extends StatefulWidget {
  const DayCounter({super.key, required this.strings});

  final AppStrings strings;

  @override
  State<DayCounter> createState() => _DayCounterState();
}

class _DayCounterState extends State<DayCounter> {
  DateTime? from;

  Future<void> _pick() async {
    final now = DateTime.now();
    final picked = await pickDate(
      context,
      initial: from ?? now,
      first: DateTime(1970),
      last: DateTime(now.year + 20, 12, 31),
    );
    if (picked == null || !mounted) return;
    setState(() => from = dateOnly(picked));
  }

  @override
  Widget build(BuildContext context) {
    final strings = widget.strings;
    final today = dateOnly(DateTime.now());
    final textTheme = Theme.of(context).textTheme;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(strings.dayCounter, style: textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(strings.emptyHint, style: textTheme.bodyLarge),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _pick,
              icon: const Icon(Icons.event),
              label: Text(strings.pickStart),
            ),
            const SizedBox(height: 24),
            if (from != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${strings.startDate}: ${_fmt(from!)}'),
                      const SizedBox(height: 8),
                      Text('${strings.today}: ${_fmt(today)}'),
                      const SizedBox(height: 16),
                      Text(
                        '${strings.daysSince}: ${calendarDaysBetween(from!, today)}',
                        style: textTheme.headlineSmall,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _fmt(DateTime value) =>
      '${value.year.toString().padLeft(4, '0')}-${value.month.toString().padLeft(2, '0')}-${value.day.toString().padLeft(2, '0')}';
}
