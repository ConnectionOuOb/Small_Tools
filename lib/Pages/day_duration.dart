import '../Components/date.dart';
import '../l10n/strings.dart';
import '../logic/dates.dart';
import 'package:flutter/material.dart';

class DayDuration extends StatefulWidget {
  const DayDuration({super.key, required this.strings});

  final AppStrings strings;

  @override
  State<DayDuration> createState() => _DayDurationState();
}

class _DayDurationState extends State<DayDuration> {
  DateTime? start;
  DateTime? end;

  Future<void> _pick({required bool isStart}) async {
    final now = DateTime.now();
    final today = localDateOnly(now);
    final current = isStart ? start : end;
    final picked = await pickDate(
      context,
      initial: current ?? today,
      first: DateTime(1970),
      last: DateTime(today.year + 20, 12, 31),
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (isStart) {
        start = localDateOnly(picked);
      } else {
        end = localDateOnly(picked);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = widget.strings;
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final rangeInvalid = start != null && end != null && end!.isBefore(start!);
    final waitingForEnd = start != null && end == null;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          children: [
            Text(strings.dayDuration, style: textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(strings.emptyHint, style: textTheme.bodyLarge),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                FilledButton.icon(
                  onPressed: () => _pick(isStart: true),
                  icon: const Icon(Icons.event),
                  label: Text(strings.pickStart),
                ),
                OutlinedButton.icon(
                  onPressed: () => _pick(isStart: false),
                  icon: const Icon(Icons.event_available),
                  label: Text(strings.pickEnd),
                ),
              ],
            ),
            const SizedBox(height: 24),
            if (start == null && end == null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    strings.emptyResult,
                    style: textTheme.bodyLarge,
                  ),
                ),
              )
            else
              Semantics(
                liveRegion: true,
                label: strings.resultSemantics,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${strings.startDate}: ${start == null ? '—' : _fmt(start!)}',
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${strings.endDate}: ${end == null ? '—' : _fmt(end!)}',
                        ),
                        const SizedBox(height: 16),
                        if (rangeInvalid)
                          Text(
                            strings.invalidRange,
                            style: textTheme.titleMedium?.copyWith(
                              color: scheme.error,
                            ),
                          )
                        else if (waitingForEnd)
                          Text(strings.pickEndHint, style: textTheme.bodyLarge)
                        else if (start != null && end != null) ...[
                          Text(
                            '${strings.daysBetween}: ${calendarDaysBetween(start!, end!)}',
                            style: textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${strings.inclusiveDays}: ${inclusiveDaysBetween(start!, end!)}',
                          ),
                        ],
                      ],
                    ),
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
