import 'package:flutter/material.dart';

class ConfirmPage extends StatelessWidget {
  final String chosenPlan;
  const ConfirmPage({super.key, required this.chosenPlan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm'),
        backgroundColor: const Color(0xFF6E3EFF),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('You chose: $chosenPlan', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 14),
              const Text('This is a demo confirmation page. Integrate payment flow here.'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // close back to root
                  Navigator.of(context).popUntil((route) => route.isFirst);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$chosenPlan selected — proceed to payment (demo).')),
                  );
                },
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6E3EFF)),
                child: const Text('Done'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
