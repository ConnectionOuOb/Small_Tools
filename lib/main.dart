import 'Pages/day_counter.dart';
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
  // ### Include page here
  final PageController _pageController = PageController();
  final List<Widget> _pages = [
    DayCounter(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        children: _pages,
      ),
    );
  }
}
