import 'package:counter_app/sharedPrefs/shared_prefrences.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int count = 0;
  void decrementCount() {
    setState(() {
      count--;
    });
  }

  void incrementCount() async {
    setState(() {
      count++;
    });
    Prefs.setCount(count);
  }

  void resetCount() async {
    setState(() {
      count = 0;
    });
    Prefs.setCount(count);
  }

  Color getPercentageColor(double percentage) {
    if (percentage > 0.9) return Colors.redAccent;
    if (percentage > 0.5) return Colors.yellowAccent;
    return Colors.blueAccent;
  }

  @override
  void initState() {
    super.initState();
    loadContent();
  }

  void loadContent() async {
    final value = await Prefs.getCount();
    setState(() {
      count = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Counter ++",
            style: TextStyle(fontWeight: FontWeight(700), fontSize: 30),
          ),
          centerTitle: true,
        ),
        body: Center(
          child: CircularPercentIndicator(
            radius: 80,
            percent: count / 10,
            lineWidth: 10,
            progressColor: getPercentageColor(count / 10),
            circularStrokeCap: CircularStrokeCap.round,
            center: Text(
              '$count',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight(700)),
            ),
          ),
        ),
        floatingActionButton: Padding(
          padding: EdgeInsets.only(left: 40),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              FloatingActionButton.small(
                onPressed: count != 0 ? decrementCount : null,
                child: Icon(Icons.remove),
              ),
              FloatingActionButton.small(
                onPressed: count != 0 ? resetCount : null,
                child: Text(
                  "Reset",
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight(700)),
                ),
              ),
              FloatingActionButton.small(
                onPressed: count != 10 ? incrementCount : null,
                child: Icon(Icons.add),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
