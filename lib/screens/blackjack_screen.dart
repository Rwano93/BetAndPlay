import 'package:flutter/material.dart';

class BlackjackScreen extends StatefulWidget {
  final dynamic tableTier;

  const BlackjackScreen({super.key, required this.tableTier});

  @override
  State<BlackjackScreen> createState() => _BlackjackScreenState();
}

class _BlackjackScreenState extends State<BlackjackScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Blackjack',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.casino,
              size: 100,
              color: Color(0xFFFF006E),
            ),
            const SizedBox(height: 20),
            Text(
              'Blackjack Game',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Table: ${widget.tableTier?.name ?? "Unknown"}',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Game coming soon!',
              style: TextStyle(
                color: Color(0xFF00F5FF),
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

