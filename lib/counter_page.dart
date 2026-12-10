import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: CounterPage(),
  ));
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int counter = 0;

  // Add 1
  void incrementCounter() {
    HapticFeedback.lightImpact(); // Realistic vibration click
    setState(() {
      counter++;
    });
  }

  // Subtract 1
  void decrementCounter() {
    if (counter > 0) { // Optional: prevents negative numbers
      HapticFeedback.lightImpact();
      setState(() {
        counter--;
      });
    }
  }

  // Reset to 0
  void resetCounter() {
    HapticFeedback.mediumImpact();
    setState(() {
      counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111827), // Modern deep dark gray
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'CLICKER COUNTER',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w700,
            letterSpacing: 2.0,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'TAP CIRCLE TO ADD (+1)',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 13,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 25),

            // Main Central Tap Circle (+1)
            GestureDetector(
              onTap: incrementCounter,
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const RadialGradient(
                    colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                  ),
                  // FIXED HERE: Using withValues instead of withOpacity
                  border: Border.all(
                    color: Colors.cyanAccent.withValues(alpha: 0.5),
                    width: 3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      // FIXED HERE: Using withValues instead of withOpacity
                      color: Colors.cyanAccent.withValues(alpha: 0.2),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Center(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder: (child, animation) =>
                        ScaleTransition(scale: animation, child: child),
                    child: Text(
                      '$counter',
                      key: ValueKey<int>(counter),
                      style: const TextStyle(
                        fontSize: 80,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 50),

            // Controls Row: -1 Button and Reset Button
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Minus 1 Button
                _buildButton(
                  label: '- 1',
                  icon: Icons.remove,
                  color: Colors.blueGrey.shade800,
                  textColor: Colors.white,
                  onTap: decrementCounter,
                ),

                const SizedBox(width: 30),

                // Reset Button
                _buildButton(
                  label: 'RESET',
                  icon: Icons.refresh,
                  // FIXED HERE: Using withValues instead of withOpacity
                  color: Colors.redAccent.withValues(alpha: 0.25),
                  textColor: Colors.redAccent,
                  onTap: resetCounter,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton({
    required String label,
    required IconData icon,
    required Color color,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, color: textColor, size: 20),
      label: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: 15,
          letterSpacing: 1.0,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    );
  }
}