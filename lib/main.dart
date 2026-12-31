import 'Pages/day_counter.dart';
import 'Pages/day_duration.dart';
import 'l10n/strings.dart';
import 'theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const SmallTools());
}

class SmallTools extends StatefulWidget {
  const SmallTools({super.key});

  @override
  State<SmallTools> createState() => _SmallToolsState();
}

class _SmallToolsState extends State<SmallTools> {
  Locale _locale = const Locale('zh', 'TW');

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings(_locale);
    return MaterialApp(
      title: strings.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      locale: _locale,
      home: HomePage(
        strings: strings,
        locale: _locale,
        onLocaleChanged: (locale) => setState(() => _locale = locale),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.strings,
    required this.locale,
    required this.onLocaleChanged,
  });

  final AppStrings strings;
  final Locale locale;
  final ValueChanged<Locale> onLocaleChanged;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final strings = widget.strings;
    final pages = <Widget>[
      DayCounter(strings: strings),
      DayDuration(strings: strings),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.appTitle),
        actions: [
          IconButton(
            tooltip: strings.language,
            onPressed: () {
              widget.onLocaleChanged(
                widget.locale.languageCode == 'zh'
                    ? const Locale('en', 'US')
                    : const Locale('zh', 'TW'),
              );
            },
            icon: const Icon(Icons.language),
          ),
        ],
      ),
      body: SafeArea(child: pages[currentIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) => setState(() => currentIndex = index),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.today_outlined),
            selectedIcon: const Icon(Icons.today),
            label: strings.dayCounter,
          ),
          NavigationDestination(
            icon: const Icon(Icons.date_range_outlined),
            selectedIcon: const Icon(Icons.date_range),
            label: strings.dayDuration,
          ),
        ],
      ),
    );
  }
}
