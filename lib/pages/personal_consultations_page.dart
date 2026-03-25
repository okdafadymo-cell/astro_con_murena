import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../widgets/booking_calendar.dart';
import '../widgets/galaxy_background.dart';

const _kGradientColors = [
  Color(0xFF6A0DAD),
  Color(0xFF9B59B6),
  Color(0xFF3498DB),
  Color(0xFF1ABC9C),
];

class PersonalConsultationsPage extends StatelessWidget {
  const PersonalConsultationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0a0a1a),
      body: GalaxyBackground(
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 4),
                  child: ShaderMask(
                    blendMode: BlendMode.srcIn,
                    shaderCallback: (bounds) => const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: _kGradientColors,
                    ).createShader(bounds),
                    child: const Text(
                      'Consulenze con Murena',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(24, 0, 24, 20),
                  child: Text(
                    'Un viaggio personale guidato dalle stelle',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: _ConsultationTypesSection()),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'Calendario disponibilità',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: BookingCalendar(),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 32)),
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'Le mie prenotazioni',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
              const SliverToBoxAdapter(
                child: _MyAppointmentsSection(),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 40)),
            ],
          ),
        ),
      ),
    );
  }
}

class _ConsultationTypesSection extends StatelessWidget {
  const _ConsultationTypesSection();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('config')
          .doc('consultation_prices')
          .snapshots(),
      builder: (context, snapshot) {
        final data = snapshot.data?.data() ?? {};
        final individualVideo = (data['individualVideo'] is num)
            ? (data['individualVideo'] as num).toDouble()
            : 50.0;
        final individualPresence = (data['individualPresence'] is num)
            ? (data['individualPresence'] as num).toDouble()
            : 60.0;
        final groupVideo = (data['groupVideo'] is num)
            ? (data['groupVideo'] as num).toDouble()
            : 25.0;
        final maxGroup = (data['maxGroupParticipants'] is num)
            ? (data['maxGroupParticipants'] as num).toInt()
            : 8;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              _ConsultationTypeCard(
                icon: '👤',
                title: 'Consulenza Individuale',
                description:
                    'Un incontro dedicato solo a te. '
                    'Murena ti guiderà attraverso il tuo percorso cosmico '
                    'in modo completamente personalizzato.',
                modes: [
                  ('🎥 Video Call', '€${individualVideo.toStringAsFixed(0)}'),
                  ('👤 In Presenza', '€${individualPresence.toStringAsFixed(0)}'),
                ],
              ),
              const SizedBox(height: 16),
              _ConsultationTypeCard(
                icon: '👥',
                title: 'Consulenza di Gruppo',
                description:
                    'Condividi l\'esperienza cosmica con altri cercatori. '
                    'Un\'energia collettiva che amplifica la connessione con l\'universo.',
                modes: [
                  ('🎥 Video Call', '€${groupVideo.toStringAsFixed(0)} per person'),
                  ('👥 Max participants', '$maxGroup'),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ConsultationTypeCard extends StatelessWidget {
  const _ConsultationTypeCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.modes,
  });

  final String icon;
  final String title;
  final String description;
  final List<(String, String)> modes;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white.withValues(alpha: 0.08),
        border: Border.all(
          color: const Color(0xFF9B59B6).withValues(alpha: 0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF9B59B6).withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(icon, style: const TextStyle(fontSize: 32)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.8),
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          ...modes.map(
            (m) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  Text(
                    m.$1,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    m.$2,
                    style: const TextStyle(
                      color: Color(0xFF9B59B6),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MyAppointmentsSection extends StatelessWidget {
  const _MyAppointmentsSection();

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Text(
          'Accedi per vedere le tue prenotazioni.',
          style: TextStyle(color: Colors.white.withValues(alpha: 0.7)),
        ),
      );
    }

    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('appointments')
          .where('userId', isEqualTo: user.uid)
          .orderBy('date', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator(color: Colors.white54)),
          );
        }
        final docs = snapshot.data?.docs ?? [];
        if (docs.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Nessuna prenotazione.',
              style: TextStyle(color: Colors.white.withValues(alpha: 0.7)),
            ),
          );
        }
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: docs.map((doc) => _AppointmentCard(doc: doc)).toList(),
          ),
        );
      },
    );
  }
}

class _AppointmentCard extends StatelessWidget {
  const _AppointmentCard({required this.doc});

  final QueryDocumentSnapshot<Map<String, dynamic>> doc;

  @override
  Widget build(BuildContext context) {
    final d = doc.data();
    final dateStr = (d['date'] ?? '').toString();
    final time = (d['time'] ?? '—').toString();
    final type = (d['type'] ?? '—').toString();
    final mode = (d['mode'] ?? '—').toString();
    final status = (d['status'] ?? 'PENDING').toString().toUpperCase();
    final price = d['price'];
    final priceStr = price is num ? '€${price.toStringAsFixed(0)}' : '—';

    Color statusColor = Colors.orange;
    if (status == 'CONFIRMED') statusColor = Colors.green;
    if (status == 'CANCELLED') statusColor = Colors.red;

    final slotId = d['slotId'] as String?;
    final appointmentDate = _parseDate(dateStr);
    final canCancel = status == 'PENDING' &&
        slotId != null &&
        appointmentDate != null &&
        appointmentDate.isAfter(DateTime.now());

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white.withValues(alpha: 0.08),
        border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '$dateStr · $time',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '$type · ${mode == 'video' ? 'Video Call' : mode == 'presence' ? 'In Presenza' : mode}',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.8),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Text(
                priceStr,
                style: const TextStyle(
                  color: Color(0xFF9B59B6),
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (canCancel) ...[
                const Spacer(),
                TextButton(
                  onPressed: () => _cancelAppointment(context, doc),
                  child: const Text('Annulla'),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  DateTime? _parseDate(String s) {
    if (s.isEmpty) return null;
    final parsed = DateTime.tryParse(s);
    if (parsed != null) return parsed;
    final parts = s.split(RegExp(r'[-/]'));
    if (parts.length >= 3) {
      final y = int.tryParse(parts[0]);
      final m = int.tryParse(parts[1]);
      final d = int.tryParse(parts[2]);
      if (y != null && m != null && d != null) return DateTime(y, m, d);
    }
    return null;
  }
}

Future<void> _cancelAppointment(
  BuildContext context,
  QueryDocumentSnapshot<Map<String, dynamic>> doc,
) async {
  final slotId = doc.data()['slotId'] as String?;
  if (slotId == null) return;

  try {
    await FirebaseFirestore.instance.collection('appointments').doc(doc.id).update({
      'status': 'cancelled',
    });
    final slotRef =
        FirebaseFirestore.instance.collection('available_slots').doc(slotId);
    final slotSnap = await slotRef.get();
    if (slotSnap.exists) {
      final current = (slotSnap.data()?['currentBookings'] as num?)?.toInt() ?? 0;
      final newBookings = (current - 1).clamp(0, 999);
      await slotRef.update({
        'currentBookings': newBookings,
        'isAvailable': true,
      });
    }
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Prenotazione annullata')),
      );
    }
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Errore: $e')),
      );
    }
  }
}
