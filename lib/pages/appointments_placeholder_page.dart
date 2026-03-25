import 'package:flutter/material.dart';

import '../widgets/galaxy_background.dart';

/// Placeholder for Phase 3 appointments booking.
class AppointmentsPlaceholderPage extends StatelessWidget {
  const AppointmentsPlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0a0a1a),
      appBar: AppBar(
        title: const Text('Prenota'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: GalaxyBackground(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              'Prenotazione consulenze in arrivo.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.9),
                fontSize: 18,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
