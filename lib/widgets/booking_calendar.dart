import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

const _kGradientColors = [
  Color(0xFF9B59B6),
  Color(0xFF3498DB),
];

class BookingCalendar extends StatefulWidget {
  const BookingCalendar({super.key});

  @override
  State<BookingCalendar> createState() => _BookingCalendarState();
}

class _BookingCalendarState extends State<BookingCalendar> {
  late DateTime _currentMonth;
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _currentMonth = DateTime(now.year, now.month);
    _selectedDay = null;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white.withValues(alpha: 0.08),
        border: Border.all(
          color: const Color(0xFF9B59B6).withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _MonthNavigation(
            month: _currentMonth,
            onPrev: () => setState(() {
              _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1);
              _selectedDay = null;
            }),
            onNext: () => setState(() {
              _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1);
              _selectedDay = null;
            }),
          ),
          const SizedBox(height: 16),
          _CalendarGrid(
            month: _currentMonth,
            selectedDay: _selectedDay,
            onDaySelected: (day) {
              if (day == null) return;
              final d = DateTime(day.year, day.month, day.day);
              final today = DateTime.now();
              final todayStart = DateTime(today.year, today.month, today.day);
              if (d.isBefore(todayStart)) return;
              setState(() => _selectedDay = d);
            },
          ),
          const SizedBox(height: 20),
          if (_selectedDay != null) _TimeSlotsForDay(selectedDay: _selectedDay!),
        ],
      ),
    );
  }
}

class _MonthNavigation extends StatelessWidget {
  const _MonthNavigation({
    required this.month,
    required this.onPrev,
    required this.onNext,
  });

  final DateTime month;
  final VoidCallback onPrev;
  final VoidCallback onNext;

  static const _months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  @override
  Widget build(BuildContext context) {
    final monthName = '${_months[month.month - 1]} ${month.year}';
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: onPrev,
          icon: ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (bounds) => const LinearGradient(
              colors: _kGradientColors,
            ).createShader(bounds),
            child: const Icon(Icons.chevron_left, size: 28),
          ),
        ),
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => const LinearGradient(
            colors: _kGradientColors,
          ).createShader(bounds),
          child: Text(
            monthName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        IconButton(
          onPressed: onNext,
          icon: ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (bounds) => const LinearGradient(
              colors: _kGradientColors,
            ).createShader(bounds),
            child: const Icon(Icons.chevron_right, size: 28),
          ),
        ),
      ],
    );
  }
}

class _CalendarGrid extends StatelessWidget {
  const _CalendarGrid({
    required this.month,
    required this.selectedDay,
    required this.onDaySelected,
  });

  final DateTime month;
  final DateTime? selectedDay;
  final ValueChanged<DateTime?> onDaySelected;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('available_slots')
          .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(_monthStart))
          .where('date', isLessThan: Timestamp.fromDate(_monthEnd))
          .snapshots(),
      builder: (context, snapshot) {
        final slots = snapshot.data?.docs ?? [];
        final daysWithSlots = <int>{};
        for (final doc in slots) {
          final date = doc.data()['date'];
          if (date is Timestamp) {
            final dt = date.toDate();
            if (dt.year == month.year && dt.month == month.month) {
              daysWithSlots.add(dt.day);
            }
          }
        }

        final firstWeekday = DateTime(month.year, month.month).weekday;
        final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
        final today = DateTime.now();
        final todayStart = DateTime(today.year, today.month, today.day);

        final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: weekdays.map((w) => SizedBox(
                width: 36,
                child: Text(
                  w,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 11,
                  ),
                ),
              )).toList(),
            ),
            const SizedBox(height: 8),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 7,
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
              childAspectRatio: 1,
              children: List.generate(7 * 6, (index) {
                final col = index % 7;
                final row = index ~/ 7;
                final dayOffset = (row * 7) + col - (firstWeekday - 1);
                if (dayOffset < 0 || dayOffset >= daysInMonth) {
                  return const SizedBox.shrink();
                }
                final day = dayOffset + 1;
                final cellDate = DateTime(month.year, month.month, day);
                final isPast = cellDate.isBefore(todayStart);
                final hasSlots = daysWithSlots.contains(day);
                final isSelected = selectedDay != null &&
                    selectedDay!.year == month.year &&
                    selectedDay!.month == month.month &&
                    selectedDay!.day == day;

                return GestureDetector(
                  onTap: isPast
                      ? null
                      : () => onDaySelected(DateTime(month.year, month.month, day)),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected
                          ? null
                          : Colors.transparent,
                      gradient: isSelected
                          ? const LinearGradient(
                              colors: _kGradientColors,
                            )
                          : null,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '$day',
                          style: TextStyle(
                            color: isPast
                                ? Colors.white.withValues(alpha: 0.3)
                                : isSelected
                                    ? Colors.white
                                    : Colors.white,
                            fontSize: 14,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),
                        if (hasSlots && !isSelected)
                          Container(
                            margin: const EdgeInsets.only(top: 2),
                            width: 4,
                            height: 4,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: _kGradientColors,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ],
        );
      },
    );
  }

  DateTime get _monthStart => DateTime(month.year, month.month);
  DateTime get _monthEnd => DateTime(month.year, month.month + 1);
}

class _TimeSlotsForDay extends StatelessWidget {
  const _TimeSlotsForDay({required this.selectedDay});

  final DateTime selectedDay;

  @override
  Widget build(BuildContext context) {
    final startOfDay = DateTime(selectedDay.year, selectedDay.month, selectedDay.day);
    final endOfDay = DateTime(selectedDay.year, selectedDay.month, selectedDay.day + 1);

    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('available_slots')
          .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where('date', isLessThan: Timestamp.fromDate(endOfDay))
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox(
            height: 60,
            child: Center(
              child: CircularProgressIndicator(color: Colors.white54),
            ),
          );
        }
        final docs = snapshot.data?.docs ?? [];
        if (docs.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(
              'Nessuno slot disponibile per questa data.',
              style: TextStyle(color: Colors.white.withValues(alpha: 0.7)),
              textAlign: TextAlign.center,
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Orari disponibili',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.9),
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            ...docs.map((doc) => _SlotCard(
                  doc: doc,
                  selectedDateStr:
                      '${selectedDay.year}-${selectedDay.month.toString().padLeft(2, '0')}-${selectedDay.day.toString().padLeft(2, '0')}',
                )),
          ],
        );
      },
    );
  }
}

class _SlotCard extends StatelessWidget {
  const _SlotCard({
    required this.doc,
    required this.selectedDateStr,
  });

  final QueryDocumentSnapshot<Map<String, dynamic>> doc;
  final String selectedDateStr;

  @override
  Widget build(BuildContext context) {
    final d = doc.data();
    final startTime = (d['startTime'] ?? '—').toString();
    final endTime = (d['endTime'] ?? '—').toString();
    final type = (d['type'] ?? 'individual').toString().toLowerCase();
    final maxParticipants = (d['maxParticipants'] as num?)?.toInt() ?? 1;
    final currentBookings = (d['currentBookings'] as num?)?.toInt() ?? 0;
    final isAvailable = d['isAvailable'] != false;
    final price = (d['price'] is num) ? (d['price'] as num).toDouble() : 0.0;
    final canBook = isAvailable && currentBookings < maxParticipants;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: canBook
            ? () => _showBookingSheet(
                  context,
                  doc: doc,
                  dateStr: selectedDateStr,
                  startTime: startTime,
                  endTime: endTime,
                  type: type,
                  price: price,
                  maxParticipants: maxParticipants,
                  currentBookings: currentBookings,
                )
            : null,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: canBook
                ? const LinearGradient(
                    colors: _kGradientColors,
                  )
                : null,
            color: canBook ? null : Colors.grey.withValues(alpha: 0.3),
          ),
          child: Row(
            children: [
              Text(
                '$startTime - $endTime',
                style: TextStyle(
                  color: canBook ? Colors.white : Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              if (type == 'group')
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Text(
                    '$currentBookings/$maxParticipants',
                    style: TextStyle(
                      color: canBook ? Colors.white : Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ),
              Text(
                canBook ? '€${price.toStringAsFixed(0)}' : 'Completo',
                style: TextStyle(
                  color: canBook ? Colors.white : Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _showBookingSheet(
  BuildContext context, {
  required QueryDocumentSnapshot<Map<String, dynamic>> doc,
  required String dateStr,
  required String startTime,
  required String endTime,
  required String type,
  required double price,
  required int maxParticipants,
  required int currentBookings,
}) {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Accedi per prenotare')),
    );
    return;
  }

  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (ctx) => _BookingSheetContent(
      user: user,
      doc: doc,
      dateStr: dateStr,
      startTime: startTime,
      endTime: endTime,
      type: type,
      price: price,
      maxParticipants: maxParticipants,
      currentBookings: currentBookings,
    ),
  );
}

class _BookingSheetContent extends StatefulWidget {
  const _BookingSheetContent({
    required this.user,
    required this.doc,
    required this.dateStr,
    required this.startTime,
    required this.endTime,
    required this.type,
    required this.price,
    required this.maxParticipants,
    required this.currentBookings,
  });

  final dynamic user; // Firebase User
  final QueryDocumentSnapshot<Map<String, dynamic>> doc;
  final String dateStr;
  final String startTime;
  final String endTime;
  final String type;
  final double price;
  final int maxParticipants;
  final int currentBookings;

  @override
  State<_BookingSheetContent> createState() => _BookingSheetContentState();
}

class _BookingSheetContentState extends State<_BookingSheetContent> {
  String _mode = 'video';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a2e),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border.all(color: const Color(0xFF9B59B6).withValues(alpha: 0.3)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Conferma prenotazione',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '${widget.dateStr} · ${widget.startTime} - ${widget.endTime}',
            style: TextStyle(color: Colors.white.withValues(alpha: 0.9)),
          ),
          Text(
            'Tipo: ${widget.type == 'individual' ? 'Individuale' : 'Gruppo'}',
            style: TextStyle(color: Colors.white.withValues(alpha: 0.9)),
          ),
          const SizedBox(height: 16),
          const Text(
            'Modalità',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              ChoiceChip(
                label: const Text('🎥 Video Call'),
                selected: _mode == 'video',
                onSelected: (_) => setState(() => _mode = 'video'),
                selectedColor: const Color(0xFF9B59B6),
              ),
              const SizedBox(width: 12),
              ChoiceChip(
                label: const Text('👤 In Presenza'),
                selected: _mode == 'presence',
                onSelected: (_) => setState(() => _mode = 'presence'),
                selectedColor: const Color(0xFF9B59B6),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Prezzo: €${widget.price.toStringAsFixed(0)}',
            style: const TextStyle(
              color: Color(0xFF9B59B6),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: () async {
              try {
                final userName = widget.user.displayName ?? widget.user.email ?? 'Utente';
                final userEmail = widget.user.email ?? '';
                await FirebaseFirestore.instance.collection('appointments').add({
                  'userId': widget.user.uid,
                  'userName': userName,
                  'userEmail': userEmail,
                  'slotId': widget.doc.id,
                  'date': widget.dateStr,
                  'time': widget.startTime,
                  'type': widget.type,
                  'mode': _mode,
                  'price': widget.price,
                  'status': 'pending',
                  'createdAt': FieldValue.serverTimestamp(),
                });
                final newBookings = widget.currentBookings + 1;
                await widget.doc.reference.update({
                  'currentBookings': newBookings,
                  'isAvailable': newBookings < widget.maxParticipants,
                });
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Prenotazione confermata! ✨')),
                  );
                  Navigator.pushReplacementNamed(context, '/profile');
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Errore: $e')),
                  );
                }
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  colors: _kGradientColors,
                ),
              ),
              child: const Text(
                'Conferma Prenotazione',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
