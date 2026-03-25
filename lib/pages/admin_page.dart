import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

/// Design system constants (same as login).
const _kGradientColors = [
  Color(0xFF6A0DAD),
  Color(0xFF9B59B6),
  Color(0xFF3498DB),
  Color(0xFF1ABC9C),
];

const _kPillGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFF9B59B6), Color(0xFF3498DB)],
);

const _kLoginGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [
    Color(0xFFF5F5FA),
    Color(0xFFEAEAF5),
    Color(0xFFF0EDF8),
  ],
);

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  int _selectedIndex = 0;
  bool _isAuthorized = false;

  @override
  void initState() {
    super.initState();
    _checkAdminAccess();
  }

  Future<void> _checkAdminAccess() async {
    try {
      if (Firebase.apps.isEmpty) {
        if (mounted) Navigator.pushReplacementNamed(context, '/login');
        return;
      }
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        if (mounted) Navigator.pushReplacementNamed(context, '/login');
        return;
      }

      final userEmail = user.email?.toLowerCase() ?? '';
      const authorizedEmail = 'murena@damanhur.org';

      if (userEmail != authorizedEmail) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Access denied. Admin only.'),
              backgroundColor: Colors.red,
            ),
          );
          Navigator.pushReplacementNamed(context, '/home');
        }
        return;
      }

      if (mounted) setState(() => _isAuthorized = true);
    } catch (e) {
      debugPrint('AdminPage _checkAdminAccess error: $e');
      if (mounted) Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isAuthorized) {
      return const Scaffold(
        backgroundColor: Color(0xFFF5F5FA),
        body: Center(
          child: CircularProgressIndicator(
            color: Color(0xFF9B59B6),
          ),
        ),
      );
    }
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F5),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: _kLoginGradient),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _AdminSidebar(
              selectedIndex: _selectedIndex,
              onSelect: (i) => setState(() => _selectedIndex = i),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: _buildContent(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    switch (_selectedIndex) {
      case 0:
        return const _DashboardView();
      case 1:
        return const _UsersView();
      case 2:
        return const _CommunityView();
      case 3:
        return const _ConsultationsView();
      case 4:
        return const _AppointmentsView();
      case 5:
        return const _SettingsView();
      default:
        return const _DashboardView();
    }
  }
}

// --- Sidebar ---

class _AdminSidebar extends StatelessWidget {
  const _AdminSidebar({
    required this.selectedIndex,
    required this.onSelect,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelect;

  static const _items = [
    (icon: '📊', label: 'Dashboard'),
    (icon: '👥', label: 'Users'),
    (icon: '💬', label: 'Community'),
    (icon: '🔮', label: 'Consultations'),
    (icon: '📅', label: 'Appointments'),
    (icon: '⚙️', label: 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 30,
            spreadRadius: 2,
            offset: const Offset(12, 16),
          ),
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.95),
            blurRadius: 20,
            spreadRadius: 2,
            offset: const Offset(-8, -8),
          ),
          BoxShadow(
            color: const Color(0xFF9B59B6).withValues(alpha: 0.08),
            blurRadius: 40,
            spreadRadius: 5,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.9),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 24),
          Center(
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () {
                  Future.delayed(const Duration(milliseconds: 150), () {
                    if (context.mounted) {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/home',
                        (route) => false,
                      );
                    }
                  });
                },
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF9B59B6),
                        Color(0xFF3498DB),
                        Color(0xFF1ABC9C),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF9B59B6).withValues(alpha: 0.4),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Icon(
                      Icons.auto_awesome, color: Colors.white, size: 30),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: (bounds) => const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: _kGradientColors,
              ).createShader(bounds),
              child: const Text(
                'Admin Panel',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(_items.length, (i) {
                  final item = _items[i];
                  final active = i == selectedIndex;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => onSelect(i),
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            gradient: active ? _kPillGradient : null,
                          ),
                          child: Row(
                            children: [
                              Text(item.icon, style: const TextStyle(fontSize: 18)),
                              const SizedBox(width: 10),
                              Text(
                                item.label,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: active ? Colors.white : Colors.grey.shade700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- Shared card and title ---

Widget _sectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: _kGradientColors,
      ).createShader(bounds),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 26,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}

BoxDecoration get _whiteCardDecoration => BoxDecoration(
      borderRadius: BorderRadius.circular(28),
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Colors.grey.shade300,
          blurRadius: 30,
          spreadRadius: 2,
          offset: const Offset(12, 16),
        ),
        BoxShadow(
          color: Colors.white.withValues(alpha: 0.95),
          blurRadius: 20,
          spreadRadius: 2,
          offset: const Offset(-8, -8),
        ),
        BoxShadow(
          color: const Color(0xFF9B59B6).withValues(alpha: 0.08),
          blurRadius: 40,
          spreadRadius: 5,
          offset: const Offset(0, 10),
        ),
      ],
      border: Border.all(
        color: Colors.white.withValues(alpha: 0.9),
        width: 1.5,
      ),
    );

// --- [0] Dashboard ---

class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Dashboard'),
        _DashboardStats(),
      ],
    );
  }
}

class _DashboardStats extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return StreamBuilder<Map<String, int>>(
          stream: _dashboardStatsStream(),
          builder: (context, snapshot) {
            final stats = snapshot.data ?? {};
            final items = [
              (icon: Icons.people, value: '${stats['users'] ?? 0}', label: 'Total Users'),
              (icon: Icons.comment, value: '${stats['comments'] ?? 0}', label: 'Total Comments'),
              (icon: Icons.event_available, value: '${stats['appointments'] ?? 0}', label: 'Consultations Booked'),
              (icon: Icons.today, value: '${stats['activeToday'] ?? 0}', label: 'Active Users Today'),
            ];
            return GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.4,
              children: items
                  .map((s) => _StatCard(
                        icon: s.icon,
                        value: s.value,
                        label: s.label,
                      ))
                  .toList(),
            );
          },
        );
      },
    );
  }

  Stream<Map<String, int>> _dashboardStatsStream() async* {
    yield await _fetchDashboardStats();
    await for (final _ in Stream.periodic(const Duration(seconds: 10))) {
      yield await _fetchDashboardStats();
    }
  }

  Future<Map<String, int>> _fetchDashboardStats() async {
    try {
      final now = DateTime.now();
      final todayStart = DateTime(now.year, now.month, now.day);
      final usersSnap = await FirebaseFirestore.instance.collection('users').get();
      final commentsSnap = await FirebaseFirestore.instance.collection('comments').get();
      final appointmentsSnap = await FirebaseFirestore.instance.collection('appointments').get();

      int activeToday = 0;
      for (final doc in usersSnap.docs) {
        final lastSeen = doc.data()['lastSeen'];
        if (lastSeen is Timestamp) {
          final dt = lastSeen.toDate();
          if (dt.isAfter(todayStart) || (dt.year == todayStart.year && dt.month == todayStart.month && dt.day == todayStart.day)) {
            activeToday++;
          }
        }
      }

      return {
        'users': usersSnap.docs.length,
        'comments': commentsSnap.docs.length,
        'appointments': appointmentsSnap.docs.length,
        'activeToday': activeToday,
      };
    } catch (_) {
      return {'users': 0, 'comments': 0, 'appointments': 0, 'activeToday': 0};
    }
  }

}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _whiteCardDecoration,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF9B59B6),
                  Color(0xFF3498DB),
                  Color(0xFF1ABC9C),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF9B59B6).withValues(alpha: 0.35),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 26),
          ),
          const SizedBox(height: 12),
          ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (bounds) => const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: _kGradientColors,
            ).createShader(bounds),
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}

// --- [1] Users ---

class _UsersView extends StatefulWidget {
  const _UsersView();

  @override
  State<_UsersView> createState() => _UsersViewState();
}

class _UsersViewState extends State<_UsersView> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Users Management'),
        _NeumorphicSearchBar(
          controller: _searchController,
          hint: 'Search by name or email...',
          onChanged: (v) => setState(() => _query = v),
        ),
        const SizedBox(height: 16),
        _UsersTable(query: _query),
      ],
    );
  }
}

class _NeumorphicSearchBar extends StatelessWidget {
  const _NeumorphicSearchBar({
    required this.controller,
    required this.hint,
    required this.onChanged,
  });

  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade400,
            blurRadius: 8,
            offset: const Offset(4, 4),
          ),
          const BoxShadow(
            color: Colors.white,
            blurRadius: 8,
            offset: Offset(-4, -4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          icon: Icon(Icons.search, color: Colors.grey.shade600),
        ),
      ),
    );
  }
}

class _UsersTable extends StatelessWidget {
  const _UsersTable({required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance.collection('users').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: Padding(padding: EdgeInsets.all(48), child: CircularProgressIndicator()));
        }
        final docs = snapshot.data?.docs ?? [];
        final filtered = query.isEmpty
            ? docs
            : docs.where((d) {
                final data = d.data();
                final name = (data['name'] ?? data['fullName'] ?? '').toString().toLowerCase();
                final email = (data['email'] ?? '').toString().toLowerCase();
                final q = query.toLowerCase();
                return name.contains(q) || email.contains(q);
              }).toList();

        return Container(
          decoration: _whiteCardDecoration,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columnSpacing: 24,
                columns: const [
                  DataColumn(label: Text('Avatar')),
                  DataColumn(label: Text('Name')),
                  DataColumn(label: Text('Email')),
                  DataColumn(label: Text('Zodiac')),
                  DataColumn(label: Text('Join Date')),
                  DataColumn(label: Text('Actions')),
                ],
                rows: filtered.map((doc) {
                  final d = doc.data();
                  final uid = doc.id;
                  final name = (d['name'] ?? d['fullName'] ?? '—').toString();
                  final email = (d['email'] ?? '—').toString();
                  final zodiac = (d['zodiacSign'] ?? d['zodiac'] ?? '—').toString();
                  final createdAt = d['createdAt'];
                  String joinDate = '—';
                  if (createdAt is Timestamp) {
                    joinDate = '${createdAt.toDate().day}/${createdAt.toDate().month}/${createdAt.toDate().year}';
                  }
                  final avatarUrl = d['avatarUrl'] ?? d['photoURL'] as String?;
                  return DataRow(
                    cells: [
                      DataCell(CircleAvatar(
                        radius: 20,
                        backgroundImage: avatarUrl != null && avatarUrl.toString().isNotEmpty
                            ? NetworkImage(avatarUrl.toString())
                            : null,
                        child: avatarUrl == null || avatarUrl.toString().isEmpty
                            ? Text((name.isNotEmpty ? name[0] : '?').toUpperCase())
                            : null,
                      )),
                      DataCell(Text(name)),
                      DataCell(Text(email)),
                      DataCell(Text(zodiac)),
                      DataCell(Text(joinDate)),
                      DataCell(Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _ActionIcon(icon: Icons.visibility, onTap: () => _showUserProfile(context, uid, d)),
                          const SizedBox(width: 8),
                          _ActionIcon(icon: Icons.block, onTap: () => _suspendUser(context, uid)),
                          const SizedBox(width: 8),
                          _ActionIcon(icon: Icons.delete, onTap: () => _deleteUser(context, uid)),
                          const SizedBox(width: 8),
                          _ActionIcon(icon: Icons.star, onTap: () => _makeAdmin(context, email)),
                        ],
                      )),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        );
      },
    );
  }
}

void _showUserProfile(BuildContext context, String uid, Map<String, dynamic> d) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('User Profile'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final e in d.entries)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text('${e.key}: ${e.value}'),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
      ],
    ),
  );
}

Future<void> _suspendUser(BuildContext context, String uid) async {
  try {
    await FirebaseFirestore.instance.collection('users').doc(uid).update({'suspended': true});
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('User suspended')));
  } catch (e) {
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
  }
}

Future<void> _deleteUser(BuildContext context, String uid) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Delete user?'),
      content: const Text('This will remove the user document from Firestore.'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
        TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
      ],
    ),
  );
  if (ok != true) return;
  try {
    await FirebaseFirestore.instance.collection('users').doc(uid).delete();
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('User deleted')));
  } catch (e) {
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
  }
}

Future<void> _makeAdmin(BuildContext context, String email) async {
  if (email.isEmpty || email == '—') {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No email to add')));
    return;
  }
  try {
    final ref = FirebaseFirestore.instance.collection('config').doc('admins');
    final doc = await ref.get();
    final List<dynamic> emails = doc.data()?['emails'] is List ? List.from(doc.data()!['emails']!) : [];
    if (!emails.contains(email)) {
      emails.add(email);
      await ref.set({'emails': emails}, SetOptions(merge: true));
    }
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Admin added')));
  } catch (e) {
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
  }
}

class _ActionIcon extends StatelessWidget {
  const _ActionIcon({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Icon(icon, size: 20, color: Colors.grey.shade700),
      ),
    );
  }
}

// --- [2] Community ---

class _CommunityView extends StatefulWidget {
  const _CommunityView();

  @override
  State<_CommunityView> createState() => _CommunityViewState();
}

class _CommunityViewState extends State<_CommunityView> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Community Moderation'),
        _NeumorphicSearchBar(
          controller: _searchController,
          hint: 'Search by keyword or username...',
          onChanged: (v) => setState(() => _query = v),
        ),
        const SizedBox(height: 16),
        _CommentsTable(query: _query),
      ],
    );
  }
}

class _CommentsTable extends StatelessWidget {
  const _CommentsTable({required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('comments')
          .orderBy('timestamp', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: Padding(padding: EdgeInsets.all(48), child: CircularProgressIndicator()));
        }
        final docs = snapshot.data?.docs ?? [];
        final filtered = query.isEmpty
            ? docs
            : docs.where((d) {
                final data = d.data();
                final text = (data['text'] ?? '').toString().toLowerCase();
                final user = (data['username'] ?? '').toString().toLowerCase();
                final q = query.toLowerCase();
                return text.contains(q) || user.contains(q);
              }).toList();

        return Container(
          decoration: _whiteCardDecoration,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columnSpacing: 24,
                columns: const [
                  DataColumn(label: Text('User')),
                  DataColumn(label: Text('Comment')),
                  DataColumn(label: Text('Date')),
                  DataColumn(label: Text('Likes')),
                  DataColumn(label: Text('Actions')),
                ],
                rows: filtered.map((doc) {
                  final d = doc.data();
                  final username = (d['username'] ?? 'Anon').toString();
                  final text = (d['text'] ?? '').toString();
                  final ts = d['timestamp'];
                  String date = '—';
                  if (ts is Timestamp) date = '${ts.toDate().day}/${ts.toDate().month}/${ts.toDate().year}';
                  final likes = (d['likesCount'] as int?) ?? 0;
                  final userId = d['userId'] as String?;
                  return DataRow(
                    cells: [
                      DataCell(Text(username)),
                      DataCell(ConstrainedBox(constraints: const BoxConstraints(maxWidth: 200), child: Text(text, maxLines: 2, overflow: TextOverflow.ellipsis))),
                      DataCell(Text(date)),
                      DataCell(Text('$likes')),
                      DataCell(Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _ActionIcon(icon: Icons.delete, onTap: () => _deleteComment(context, doc.id)),
                          if (userId != null) ...[
                            const SizedBox(width: 8),
                            _ActionIcon(icon: Icons.block, onTap: () => _banFromCommunity(context, userId)),
                          ],
                        ],
                      )),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        );
      },
    );
  }
}

Future<void> _deleteComment(BuildContext context, String commentId) async {
  try {
    await FirebaseFirestore.instance.collection('comments').doc(commentId).delete();
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Comment deleted')));
  } catch (e) {
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
  }
}

Future<void> _banFromCommunity(BuildContext context, String uid) async {
  try {
    await FirebaseFirestore.instance.collection('users').doc(uid).update({'communityBanned': true});
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('User banned from community')));
  } catch (e) {
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
  }
}

// --- [3] Consultations ---

class _ConsultationsView extends StatelessWidget {
  const _ConsultationsView();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Consultations Manager'),
        StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance.collection('consultations').snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: Padding(padding: EdgeInsets.all(48), child: CircularProgressIndicator()));
            }
            final docs = snapshot.data?.docs ?? [];
            return Container(
              decoration: _whiteCardDecoration,
              padding: const EdgeInsets.all(20),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: docs.length,
                separatorBuilder: (context, index) => const Divider(),
                itemBuilder: (context, i) {
                  final doc = docs[i];
                  final d = doc.data();
                  final name = (d['name'] ?? d['title'] ?? '—').toString();
                  final desc = (d['description'] ?? '').toString();
                  return ListTile(
                    title: Text(name),
                    subtitle: Text(desc.isEmpty ? 'No description' : desc, maxLines: 2, overflow: TextOverflow.ellipsis),
                    trailing: TextButton.icon(
                      onPressed: () => _editConsultation(context, doc.id, name, desc),
                      icon: const Icon(Icons.edit, size: 18),
                      label: const Text('Edit'),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }
}

Future<void> _editConsultation(BuildContext context, String id, String currentName, String currentDesc) async {
  final nameController = TextEditingController(text: currentName);
  final descController = TextEditingController(text: currentDesc);
  await showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Edit consultation'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: 'Description'),
              maxLines: 3,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
        TextButton(
          onPressed: () async {
            await FirebaseFirestore.instance.collection('consultations').doc(id).update({
              'name': nameController.text.trim().isEmpty ? currentName : nameController.text.trim(),
              'description': descController.text,
            });
            if (context.mounted) Navigator.pop(ctx);
          },
          child: const Text('Save'),
        ),
      ],
    ),
  );
}

// --- [4] Appointments ---

class _AppointmentsView extends StatelessWidget {
  const _AppointmentsView();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Appointments'),
        StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance.collection('appointments').snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: Padding(padding: EdgeInsets.all(24), child: CircularProgressIndicator()));
            }
            final docs = snapshot.data?.docs ?? [];
            return Container(
              decoration: _whiteCardDecoration,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columnSpacing: 20,
                    columns: const [
                      DataColumn(label: Text('User')),
                      DataColumn(label: Text('Date')),
                      DataColumn(label: Text('Time')),
                      DataColumn(label: Text('Type')),
                      DataColumn(label: Text('Status')),
                      DataColumn(label: Text('Actions')),
                    ],
                    rows: docs.map((doc) {
                      final d = doc.data();
                      final user = (d['userName'] ?? d['userEmail'] ?? '—').toString();
                      final date = (d['date'] ?? '—').toString();
                      final time = (d['time'] ?? '—').toString();
                      final type = (d['type'] ?? '—').toString();
                      final status = (d['status'] ?? 'PENDING').toString().toUpperCase();
                      Color statusColor = Colors.orange;
                      if (status == 'CONFIRMED') statusColor = Colors.green;
                      if (status == 'CANCELLED') statusColor = Colors.red;
                      return DataRow(
                        cells: [
                          DataCell(Text(user)),
                          DataCell(Text(date)),
                          DataCell(Text(time)),
                          DataCell(Text(type)),
                          DataCell(Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: statusColor.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(status, style: TextStyle(color: statusColor, fontWeight: FontWeight.w600)),
                          )),
                          DataCell(Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (status == 'PENDING') ...[
                                _ActionIcon(icon: Icons.check, onTap: () => _confirmAppointment(context, doc.id)),
                                const SizedBox(width: 8),
                              ],
                              _ActionIcon(icon: Icons.cancel, onTap: () => _cancelAppointment(context, doc.id)),
                            ],
                          )),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 24),
        const Text('Available Slots', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        const _AvailableSlotsForm(),
        const SizedBox(height: 16),
        const _AvailableSlotsList(),
      ],
    );
  }
}

Future<void> _confirmAppointment(BuildContext context, String id) async {
  try {
    await FirebaseFirestore.instance.collection('appointments').doc(id).update({'status': 'CONFIRMED'});
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Appointment confirmed')));
  } catch (e) {
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
  }
}

Future<void> _cancelAppointment(BuildContext context, String id) async {
  try {
    await FirebaseFirestore.instance.collection('appointments').doc(id).update({'status': 'CANCELLED'});
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Appointment cancelled')));
  } catch (e) {
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
  }
}

class _AvailableSlotsForm extends StatefulWidget {
  const _AvailableSlotsForm();

  @override
  State<_AvailableSlotsForm> createState() => _AvailableSlotsFormState();
}

class _AvailableSlotsFormState extends State<_AvailableSlotsForm> {
  DateTime? _date;
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;
  String _slotType = 'Individual';
  int _maxParticipants = 5;
  String _priceIndividual = '';
  String _priceGroup = '';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _whiteCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TextButton(
                onPressed: () async {
                  final d = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                  );
                  if (d != null) setState(() => _date = d);
                },
                child: Text(_date == null ? 'Pick date' : '${_date!.day}/${_date!.month}/${_date!.year}'),
              ),
              const SizedBox(width: 16),
              TextButton(
                onPressed: () async {
                  final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                  if (t != null) setState(() => _startTime = t);
                },
                child: Text(_startTime == null ? 'Start' : _startTime!.format(context)),
              ),
              const SizedBox(width: 16),
              TextButton(
                onPressed: () async {
                  final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                  if (t != null) setState(() => _endTime = t);
                },
                child: Text(_endTime == null ? 'End' : _endTime!.format(context)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text('Slot type: '),
              DropdownButton<String>(
                value: _slotType,
                items: const [
                  DropdownMenuItem(value: 'Individual', child: Text('Individual')),
                  DropdownMenuItem(value: 'Group', child: Text('Group')),
                ],
                onChanged: (v) => setState(() => _slotType = v ?? 'Individual'),
              ),
              if (_slotType == 'Group') ...[
                const SizedBox(width: 16),
                SizedBox(
                  width: 80,
                  child: TextField(
                    keyboardType: TextInputType.number,
                    onChanged: (v) => _maxParticipants = int.tryParse(v) ?? 5,
                    decoration: const InputDecoration(labelText: 'Max'),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              SizedBox(
                width: 100,
                child: TextField(
                  onChanged: (v) => _priceIndividual = v,
                  decoration: const InputDecoration(labelText: 'Price (Individual)'),
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 16),
              SizedBox(
                width: 100,
                child: TextField(
                  onChanged: (v) => _priceGroup = v,
                  decoration: const InputDecoration(labelText: 'Price (Group)'),
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () async {
              if (_date == null || _startTime == null || _endTime == null) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Set date and times')));
                return;
              }
              try {
                final dateAtMidnight = DateTime(_date!.year, _date!.month, _date!.day);
                final type = _slotType.toLowerCase() == 'group' ? 'group' : 'individual';
                final priceVal = type == 'group'
                    ? (double.tryParse(_priceGroup) ?? 0.0)
                    : (double.tryParse(_priceIndividual) ?? 0.0);
                await FirebaseFirestore.instance.collection('available_slots').add({
                  'date': Timestamp.fromDate(dateAtMidnight),
                  'startTime': '${_startTime!.hour.toString().padLeft(2, '0')}:${_startTime!.minute.toString().padLeft(2, '0')}',
                  'endTime': '${_endTime!.hour.toString().padLeft(2, '0')}:${_endTime!.minute.toString().padLeft(2, '0')}',
                  'type': type,
                  'maxParticipants': _maxParticipants,
                  'currentBookings': 0,
                  'isAvailable': true,
                  'price': priceVal,
                });
                if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Slot saved')));
              } catch (e) {
                if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
              }
            },
            child: const Text('Save slot'),
          ),
        ],
      ),
    );
  }
}

class _AvailableSlotsList extends StatelessWidget {
  const _AvailableSlotsList();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance.collection('available_slots').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox(height: 40, child: Center(child: CircularProgressIndicator()));
        }
        final docs = snapshot.data?.docs ?? [];
        return Container(
          decoration: _whiteCardDecoration,
          padding: const EdgeInsets.all(16),
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: docs.length,
            separatorBuilder: (context, index) => const Divider(),
            itemBuilder: (context, i) {
              final doc = docs[i];
              final d = doc.data();
              final date = d['date'] ?? '—';
              final start = d['startTime'] ?? '—';
              final end = d['endTime'] ?? '—';
              final type = d['slotType'] ?? '—';
              return ListTile(
                title: Text('$date $start–$end ($type)'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => doc.reference.delete(),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

// --- [5] Settings ---

class _SettingsView extends StatelessWidget {
  const _SettingsView();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('App Settings'),
        StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance.collection('config').doc('settings').snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: Padding(padding: EdgeInsets.all(48), child: CircularProgressIndicator()));
            }
            final data = snapshot.data?.data() ?? {};
            return _SettingsForm(initial: data);
          },
        ),
      ],
    );
  }
}

class _SettingsForm extends StatefulWidget {
  const _SettingsForm({required this.initial});

  final Map<String, dynamic> initial;

  @override
  State<_SettingsForm> createState() => _SettingsFormState();
}

class _SettingsFormState extends State<_SettingsForm> {
  late TextEditingController _appNameController;
  late TextEditingController _welcomeController;
  late bool _maintenanceMode;
  late bool _communityEnabled;
  late bool _horoscopeEnabled;

  @override
  void initState() {
    super.initState();
    _appNameController = TextEditingController(text: (widget.initial['appName'] ?? 'Astro Con Murena').toString());
    _welcomeController = TextEditingController(text: (widget.initial['welcomeMessage'] ?? '').toString());
    _maintenanceMode = widget.initial['maintenanceMode'] == true;
    _communityEnabled = widget.initial['communityEnabled'] != false;
    _horoscopeEnabled = widget.initial['horoscopeEnabled'] != false;
  }

  @override
  void didUpdateWidget(covariant _SettingsForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initial != widget.initial) {
      _appNameController.text = (widget.initial['appName'] ?? 'Astro Con Murena').toString();
      _welcomeController.text = (widget.initial['welcomeMessage'] ?? '').toString();
      _maintenanceMode = widget.initial['maintenanceMode'] == true;
      _communityEnabled = widget.initial['communityEnabled'] != false;
      _horoscopeEnabled = widget.initial['horoscopeEnabled'] != false;
    }
  }

  @override
  void dispose() {
    _appNameController.dispose();
    _welcomeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: _whiteCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _appNameController,
            decoration: const InputDecoration(labelText: 'App Name'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _welcomeController,
            decoration: const InputDecoration(labelText: 'Welcome Message'),
            maxLines: 3,
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Maintenance Mode'),
            value: _maintenanceMode,
            onChanged: (v) => setState(() => _maintenanceMode = v),
          ),
          SwitchListTile(
            title: const Text('Community Enabled'),
            value: _communityEnabled,
            onChanged: (v) => setState(() => _communityEnabled = v),
          ),
          SwitchListTile(
            title: const Text('Horoscope Enabled'),
            value: _horoscopeEnabled,
            onChanged: (v) => setState(() => _horoscopeEnabled = v),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () async {
              try {
                await FirebaseFirestore.instance.collection('config').doc('settings').set({
                  'appName': _appNameController.text.trim(),
                  'welcomeMessage': _welcomeController.text,
                  'maintenanceMode': _maintenanceMode,
                  'communityEnabled': _communityEnabled,
                  'horoscopeEnabled': _horoscopeEnabled,
                }, SetOptions(merge: true));
                if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Settings saved')));
              } catch (e) {
                if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
              }
            },
            child: const Text('Save Settings'),
          ),
          const SizedBox(height: 32),
          const Divider(),
          const SizedBox(height: 16),
          const Text('Consultation prices', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
            stream: FirebaseFirestore.instance.collection('config').doc('consultation_prices').snapshots(),
            builder: (context, snap) => _ConsultationPricesForm(initial: snap.data?.data()),
          ),
        ],
      ),
    );
  }
}

class _ConsultationPricesForm extends StatefulWidget {
  const _ConsultationPricesForm({this.initial});

  final Map<String, dynamic>? initial;

  @override
  State<_ConsultationPricesForm> createState() => _ConsultationPricesFormState();
}

class _ConsultationPricesFormState extends State<_ConsultationPricesForm> {
  late TextEditingController _individualVideoController;
  late TextEditingController _individualPresenceController;
  late TextEditingController _groupVideoController;
  late TextEditingController _maxGroupController;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _individualVideoController = TextEditingController();
    _individualPresenceController = TextEditingController();
    _groupVideoController = TextEditingController();
    _maxGroupController = TextEditingController();
    _applyInitial(widget.initial);
  }

  @override
  void didUpdateWidget(covariant _ConsultationPricesForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initial != widget.initial) _applyInitial(widget.initial);
  }

  void _applyInitial(Map<String, dynamic>? data) {
    if (data == null || data.isEmpty || _initialized) return;
    _initialized = true;
    _individualVideoController.text = (data['individualVideo'] as num?)?.toString() ?? '50';
    _individualPresenceController.text = (data['individualPresence'] as num?)?.toString() ?? '60';
    _groupVideoController.text = (data['groupVideo'] as num?)?.toString() ?? '25';
    _maxGroupController.text = (data['maxGroupParticipants'] as num?)?.toString() ?? '8';
  }

  @override
  void dispose() {
    _individualVideoController.dispose();
    _individualPresenceController.dispose();
    _groupVideoController.dispose();
    _maxGroupController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _individualVideoController,
          decoration: const InputDecoration(labelText: 'Individual Video Call Price (€)'),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _individualPresenceController,
          decoration: const InputDecoration(labelText: 'Individual In Presenza Price (€)'),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _groupVideoController,
          decoration: const InputDecoration(labelText: 'Group Video Call Price (€) per person'),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _maxGroupController,
          decoration: const InputDecoration(labelText: 'Max Group Participants'),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () async {
            try {
              await FirebaseFirestore.instance.collection('config').doc('consultation_prices').set({
                'individualVideo': double.tryParse(_individualVideoController.text) ?? 50,
                'individualPresence': double.tryParse(_individualPresenceController.text) ?? 60,
                'groupVideo': double.tryParse(_groupVideoController.text) ?? 25,
                'maxGroupParticipants': int.tryParse(_maxGroupController.text) ?? 8,
              }, SetOptions(merge: true));
              if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Consultation prices saved')));
            } catch (e) {
              if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
            }
          },
          child: const Text('Save consultation prices'),
        ),
      ],
    );
  }
}
