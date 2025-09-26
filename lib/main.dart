import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => MoodModel(),
      child: const MyApp(),
    ),
  );
}

// Mood Model - State Management
class MoodModel with ChangeNotifier {
  String _currentMood = '😊';
  Color _backgroundColor = Colors.yellow;

  // counters
  final Map<String, int> _moodCounts = {
    'Happy': 0,
    'Sad': 0,
    'Excited': 0,
  };

  // history (last 3 moods)
  final List<String> _moodHistory = [];

  String get currentMood => _currentMood;
  Color get backgroundColor => _backgroundColor;
  Map<String, int> get moodCounts => _moodCounts;
  List<String> get moodHistory => _moodHistory;

  void _updateHistory(String mood) {
    _moodHistory.insert(0, mood);
    if (_moodHistory.length > 3) {
      _moodHistory.removeLast();
    }
  }

  void setHappy() {
    _currentMood = '😊';
    _backgroundColor = Colors.yellow;
    _moodCounts['Happy'] = (_moodCounts['Happy'] ?? 0) + 1;
    _updateHistory("😊 Happy");
    notifyListeners();
  }

  void setSad() {
    _currentMood = '😢';
    _backgroundColor = Colors.blue;
    _moodCounts['Sad'] = (_moodCounts['Sad'] ?? 0) + 1;
    _updateHistory("😢 Sad");
    notifyListeners();
  }

  void setExcited() {
    _currentMood = '🎉';
    _backgroundColor = Colors.orange;
    _moodCounts['Excited'] = (_moodCounts['Excited'] ?? 0) + 1;
    _updateHistory("🎉 Excited");
    notifyListeners();
  }

  void setRandomMood() {
    final moods = [setHappy, setSad, setExcited];
    final randomIndex = Random().nextInt(moods.length);
    moods[randomIndex]();
  }
}

// Root App
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood Toggle Challenge',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Home Page
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MoodModel>(
      builder: (context, moodModel, child) {
        return Scaffold(
          appBar: AppBar(title: const Text('Mood Toggle Challenge')),
          backgroundColor: moodModel.backgroundColor,
          body: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text('How are you feeling?',
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 30),
                  MoodDisplay(),
                  SizedBox(height: 40),
                  MoodButtons(),
                  SizedBox(height: 20),
                  RandomMoodButton(),
                  SizedBox(height: 30),
                  MoodCounter(),
                  SizedBox(height: 30),
                  MoodHistory(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// Widget that displays the current mood
class MoodDisplay extends StatelessWidget {
  const MoodDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MoodModel>(
      builder: (context, moodModel, child) {
        return Text(
          moodModel.currentMood,
          style: const TextStyle(fontSize: 100),
        );
      },
    );
  }
}

// Widget with buttons to change the mood
class MoodButtons extends StatelessWidget {
  const MoodButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow),
          onPressed: () {
            Provider.of<MoodModel>(context, listen: false).setHappy();
          },
          child: const Text('Happy'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
          onPressed: () {
            Provider.of<MoodModel>(context, listen: false).setSad();
          },
          child: const Text('Sad'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
          onPressed: () {
            Provider.of<MoodModel>(context, listen: false).setExcited();
          },
          child: const Text('Excited'),
        ),
      ],
    );
  }
}

// Random mood generator button
class RandomMoodButton extends StatelessWidget {
  const RandomMoodButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: const Icon(Icons.shuffle),
      label: const Text("Random Mood"),
      style: ElevatedButton.styleFrom(
          backgroundColor: Colors.purple, foregroundColor: Colors.white),
      onPressed: () {
        Provider.of<MoodModel>(context, listen: false).setRandomMood();
      },
    );
  }
}

// Widget for mood counters
class MoodCounter extends StatelessWidget {
  const MoodCounter({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MoodModel>(
      builder: (context, moodModel, child) {
        return Column(
          children: [
            const Text("Mood Counters",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black)),
            const SizedBox(height: 10),
            Text("😊 Happy: ${moodModel.moodCounts['Happy']}"),
            Text("😢 Sad: ${moodModel.moodCounts['Sad']}"),
            Text("🎉 Excited: ${moodModel.moodCounts['Excited']}"),
          ],
        );
      },
    );
  }
}

// Widget for mood history
class MoodHistory extends StatelessWidget {
  const MoodHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MoodModel>(
      builder: (context, moodModel, child) {
        return Column(
          children: [
            const Text("Mood History (Last 3)",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black)),
            const SizedBox(height: 10),
            if (moodModel.moodHistory.isEmpty)
              const Text("No history yet")
            else
              Column(
                children: moodModel.moodHistory
                    .map((mood) => Text(mood, style: const TextStyle(fontSize: 16)))
                    .toList(),
              ),
          ],
        );
      },
    );
  }
}
