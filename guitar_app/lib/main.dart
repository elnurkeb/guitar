import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(home: ChordTrainer(), debugShowCheckedModeBanner: false),
  );
}

class ChordTrainer extends StatefulWidget {
  const ChordTrainer({super.key});

  @override
  State<ChordTrainer> createState() => _ChordTrainerState();
}

class _ChordTrainerState extends State<ChordTrainer> {
  final List<String> _chords = ["A", "Am", "E", "Em", "D", "Dm", "C", "G"];
  final TextEditingController _controller = TextEditingController();

  String _currentChord = '';
  Timer? _timer;
  final Random _random = Random();

  void _start(int seconds) {
    _timer?.cancel();
    _currentChord = _chords[_random.nextInt(_chords.length)];

    _timer = Timer.periodic(Duration(seconds: seconds), (timer) {
      setState(() {
        _currentChord = _chords[_random.nextInt(_chords.length)];
      });
    });

    setState(() {});
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      hintText: "Interval (seconds)",
                      hintStyle: TextStyle(color: Colors.white54),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white30),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    final seconds = int.tryParse(_controller.text);
                    if (seconds != null && seconds > 0) {
                      _start(seconds);
                    }
                  },
                  child: const Text("Start"),
                ),
              ],
            ),
          ),
          const Spacer(),
          Center(
            child: Text(
              _currentChord,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 120,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
