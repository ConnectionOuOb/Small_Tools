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

class _DayCounterState extends State<DayCounter> with WidgetsBindingObserver {
  DateTime? from;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      setState(() {});
    }
  }

  Future<void> _pick() async {
    final now = DateTime.now();
    final today = localDateOnly(now);
    final picked = await pickDate(
      context,
      initial: from ?? today,
      first: DateTime(1970),
      last: today,
    );
    if (picked == null || !mounted) return;
    setState(() => from = localDateOnly(picked));
  }

  @override
  Widget build(BuildContext context) {
    final strings = widget.strings;
    final today = localDateOnly(DateTime.now());
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final futureStart = from != null && from!.isAfter(today);

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          children: [
            Text(strings.dayCounter, style: textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(strings.emptyHint, style: textTheme.bodyLarge),
            const SizedBox(height: 24),
            Align(
              alignment: Alignment.centerLeft,
              child: FilledButton.icon(
                onPressed: _pick,
                icon: const Icon(Icons.event),
                label: Text(strings.pickStart),
              ),
            ),
            const SizedBox(height: 24),
            if (from == null)
              _EmptyCard(message: strings.emptyResult)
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
                        Text('${strings.startDate}: ${_fmt(from!)}'),
                        const SizedBox(height: 8),
                        Text('${strings.today}: ${_fmt(today)}'),
                        const SizedBox(height: 16),
                        if (futureStart)
                          Text(
                            strings.futureStart,
                            style: textTheme.titleMedium?.copyWith(
                              color: scheme.error,
                            ),
                          )
                        else ...[
                          Text(
                            '${strings.daysSince}: ${calendarDaysBetween(from!, today)}',
                            style: textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${strings.inclusiveDays}: ${inclusiveDaysBetween(from!, today)}',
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

class _EmptyCard extends StatelessWidget {
  const _EmptyCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(message, style: Theme.of(context).textTheme.bodyLarge),
      ),
    );
  }
}
