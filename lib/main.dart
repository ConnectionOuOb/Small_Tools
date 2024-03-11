import 'Pages/day_counter.dart';
import 'Pages/day_duration.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const SmallTools());
}

class SmallTools extends StatelessWidget {
  const SmallTools({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ToolBox',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;
  final PageController _pageController = PageController();

  // ### Include page here
  final Map<String, Widget> _pages = {
    "DayCounter": const DayCounter(),
    "DayDuration": const DayDuration(),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ToolBox', style: TextStyle(color: Colors.white)),
        backgroundColor: Theme.of(context).colorScheme.primary,
        actions: _pages.keys
            .map(
              (e) => IconButton(
                onPressed: () {
                  _pageController.jumpToPage(_pages.keys.toList().indexOf(e));
                },
                icon: Icon(
                  _pages.keys.toList().indexOf(e) == currentIndex ? Icons.circle : Icons.circle_outlined,
                  color: Colors.white,
                ),
              ),
            )
            .toList(),
      ),
      body: PageView(
        controller: _pageController,
        children: _pages.values.toList(),
        onPageChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
