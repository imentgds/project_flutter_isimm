import 'package:flutter/material.dart';
import 'package:tp1/counter_page.dart';
import 'package:tp1/models/plan.dart';
import 'package:tp1/plan_provider.dart';
import 'package:tp1/quiz_page.dart';
import 'package:tp1/Weather.dart';
import './views/plan_screen.dart';

void main() => runApp(const MasterPlanApp());

class MasterPlanApp extends StatelessWidget {
  const MasterPlanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return PlanProvider(
      notifier: ValueNotifier<Plan>(const Plan()),
      child: MaterialApp(
        routes: {
          '/': (context) => const HomePage(),
          "/master_plan": (context) => const PlanScreen(),
          "/counter": (context) => const CounterPage(),
          "/quiz": (context) => const QuizPage(),
          "/weather": (context) => const Weather(),
        },
        initialRoute: '/',
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('First App'),
        backgroundColor: const Color.fromARGB(255, 136, 255, 0),
      ),
      drawer: Drawer(
        child: ListView(
          children: <Widget>[
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.white, Colors.lightGreen]
                )
              ),
              child: Center(
                child: CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage('images/isimm.png'),
                ),
              ),
            ),
            ListTile(
              title: const Text('Quiz'),
              onTap: () {
                Navigator.pushNamed(context, '/quiz');
              },
            ),
            ListTile(
              title: const Text('Weather'),
              onTap: () {
                Navigator.pushNamed(context, '/weather');
              },
            ),
            ListTile(
              title: const Text('Master Plan'),
              onTap: () {
                Navigator.pushNamed(context, '/master_plan');
              },
            ),
            ListTile(
              title: const Text('Counter'),
              onTap: () {
                Navigator.pushNamed(context, '/counter');
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Hello world',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Image.asset(
              "assets/images/computer.png",
              width: 120,
              height: 120,
            ),
          ],
        ),
      ),
    );
  }
}