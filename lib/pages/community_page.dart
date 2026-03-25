import 'dart:math';
import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

const _kGradientColors = [
  Color(0xFF6A0DAD),
  Color(0xFF9B59B6),
  Color(0xFF3498DB),
  Color(0xFF1ABC9C),
];

class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Community'),
      ),
      body: const Stack(
        children: [
          _CommunityBackground(),
          _CommunityBody(),
        ],
      ),
    );
  }
}

class _CommunityBody extends StatefulWidget {
  const _CommunityBody();

  @override
  State<_CommunityBody> createState() => _CommunityBodyState();
}

class _CommunityBodyState extends State<_CommunityBody> {
  final _inputController = TextEditingController();
  static const int _maxLength = 500;
  bool _submitting = false;

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final text = _inputController.text.trim();
    if (text.isEmpty || text.length > _maxLength) return;

    setState(() {
      _submitting = true;
    });

    try {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      final data = userDoc.data() ?? {};
      final username =
          (data['name'] as String?)?.trim().isNotEmpty == true ? data['name'] : user.email;
      final avatar = data['avatarUrl'] as String? ?? '';
      final zodiac = data['zodiacSign'] as String? ?? '';

      await FirebaseFirestore.instance.collection('comments').add({
        'userId': user.uid,
        'username': username ?? 'Anon',
        'userAvatar': avatar,
        'userZodiac': zodiac,
        'text': text,
        'timestamp': FieldValue.serverTimestamp(),
        'likesCount': 0,
        'repliesCount': 0,
      });

      _inputController.clear();
    } finally {
      if (mounted) {
        setState(() {
          _submitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final avatarLetter =
        (user?.email?.isNotEmpty == true ? user!.email![0].toUpperCase() : 'A');

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.15),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF9B59B6).withValues(alpha: 0.2),
                      blurRadius: 30,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: const Color(0xFF0EA5E9),
                      child: Text(
                        avatarLetter,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            controller: _inputController,
                            maxLines: 3,
                            maxLength: _maxLength,
                            decoration: InputDecoration(
                              hintText: 'Share your cosmic thoughts... ✨',
                              hintStyle: TextStyle(
                                color: Colors.white.withValues(alpha: 0.5),
                              ),
                              filled: true,
                              fillColor: Colors.white.withValues(alpha: 0.06),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: BorderSide(
                                  color: Colors.white.withValues(alpha: 0.15),
                                ),
                              ),
                            ),
                            style: const TextStyle(color: Colors.white),
                          ),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerRight,
                            child: GestureDetector(
                              onTap: _submitting ? null : _submit,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 24, vertical: 12),
                                decoration: BoxDecoration(
                                  gradient: _submitting
                                      ? null
                                      : const LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: _kGradientColors,
                                        ),
                                  color: _submitting
                                      ? Colors.white.withValues(alpha: 0.2)
                                      : null,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: _submitting
                                    ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : const Text(
                                        'Post',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: FirebaseFirestore.instance
                  .collection('comments')
                  .orderBy('timestamp', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return Center(
                    child: Text(
                      'Be the first to share your thoughts.',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                      ),
                    ),
                  );
                }
                final docs = snapshot.data!.docs;
                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final doc = docs[index];
                    return _CommentCard(
                      commentId: doc.id,
                      data: doc.data(),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CommentCard extends StatefulWidget {
  const _CommentCard({required this.commentId, required this.data});

  final String commentId;
  final Map<String, dynamic> data;

  @override
  State<_CommentCard> createState() => _CommentCardState();
}

class _CommentCardState extends State<_CommentCard> {
  bool _liked = false;
  int _likesCount = 0;
  bool _showReplies = false;

  @override
  void initState() {
    super.initState();
    _likesCount = (widget.data['likesCount'] as int?) ?? 0;
  }

  Future<void> _toggleLike() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final likeRef = FirebaseFirestore.instance
        .collection('likes')
        .doc('${widget.commentId}_${user.uid}');

    setState(() {
      if (_liked) {
        _liked = false;
        _likesCount = (_likesCount - 1).clamp(0, 1 << 31);
      } else {
        _liked = true;
        _likesCount++;
      }
    });

    final likeSnap = await likeRef.get();
    if (likeSnap.exists) {
      await likeRef.delete();
      await FirebaseFirestore.instance
          .collection('comments')
          .doc(widget.commentId)
          .update({'likesCount': FieldValue.increment(-1)});
    } else {
      await likeRef.set({
        'commentId': widget.commentId,
        'userId': user.uid,
        'timestamp': FieldValue.serverTimestamp(),
      });
      await FirebaseFirestore.instance
          .collection('comments')
          .doc(widget.commentId)
          .update({'likesCount': FieldValue.increment(1)});
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    final username = data['username']?.toString() ?? 'Anon';
    final text = data['text']?.toString() ?? '';
    final zodiac = data['userZodiac']?.toString() ?? '';
    final ts = data['timestamp'];

    String timeLabel = '';
    if (ts is Timestamp) {
      final dt = ts.toDate();
      final diff = DateTime.now().difference(dt);
      if (diff.inMinutes < 60) {
        timeLabel = '${diff.inMinutes} min ago';
      } else if (diff.inHours < 24) {
        timeLabel = '${diff.inHours} h ago';
      } else {
        timeLabel = '${diff.inDays} d ago';
      }
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.15),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF9B59B6).withValues(alpha: 0.2),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: const Color(0xFF0891B2),
                      child: Text(
                        username.isNotEmpty ? username[0].toUpperCase() : '?',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                username,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 6),
                              if (zodiac.isNotEmpty)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: _kGradientColors,
                                    ),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    zodiac,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                              const Spacer(),
                              if (timeLabel.isNotEmpty)
                                Text(
                                  timeLabel,
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.6),
                                    fontSize: 11,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            text,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    GestureDetector(
                      onTap: _toggleLike,
                      child: AnimatedScale(
                        scale: _liked ? 1.2 : 1.0,
                        duration: const Duration(milliseconds: 150),
                        child: _liked
                            ? ShaderMask(
                                blendMode: BlendMode.srcIn,
                                shaderCallback: (bounds) =>
                                    const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: _kGradientColors,
                                ).createShader(bounds),
                                child: const Icon(
                                  Icons.favorite,
                                  size: 18,
                                  color: Colors.white,
                                ),
                              )
                            : Icon(
                                Icons.favorite_border,
                                size: 18,
                                color: Colors.white.withValues(alpha: 0.6),
                              ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '$_likesCount',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 16),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _showReplies = !_showReplies;
                        });
                      },
                      child: ShaderMask(
                        blendMode: BlendMode.srcIn,
                        shaderCallback: (bounds) => const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: _kGradientColors,
                        ).createShader(bounds),
                        child: const Icon(
                          Icons.chat_bubble_outline,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                if (_showReplies)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, left: 32),
                    child: _RepliesSection(commentId: widget.commentId),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RepliesSection extends StatelessWidget {
  const _RepliesSection({required this.commentId});

  final String commentId;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('replies')
          .where('parentCommentId', isEqualTo: commentId)
          .orderBy('timestamp', descending: false)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const SizedBox.shrink();
        }
        final docs = snapshot.data!.docs;
        return Column(
          children: docs
              .map(
                (doc) => _ReplyCard(data: doc.data()),
              )
              .toList(),
        );
      },
    );
  }
}

class _ReplyCard extends StatelessWidget {
  const _ReplyCard({required this.data});

  final Map<String, dynamic> data;

  @override
  Widget build(BuildContext context) {
    final username = data['username']?.toString() ?? 'Anon';
    final text = data['text']?.toString() ?? '';
    final ts = data['timestamp'];

    String timeLabel = '';
    if (ts is Timestamp) {
      final dt = ts.toDate();
      final diff = DateTime.now().difference(dt);
      if (diff.inMinutes < 60) {
        timeLabel = '${diff.inMinutes} min ago';
      } else if (diff.inHours < 24) {
        timeLabel = '${diff.inHours} h ago';
      } else {
        timeLabel = '${diff.inDays} d ago';
      }
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0x12000000),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: const Color(0xFF0369A1),
            child: Text(
              username.isNotEmpty ? username[0].toUpperCase() : '?',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      username,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    if (timeLabel.isNotEmpty)
                      Text(
                        timeLabel,
                        style: const TextStyle(
                          color: Color(0xFF9CA3AF),
                          fontSize: 10,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  text,
                  style: const TextStyle(
                    color: Color(0xFFE5E7EB),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CommunityBackground extends StatelessWidget {
  const _CommunityBackground();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return CustomPaint(
          painter: _CommunityBgPainter(),
          size: Size(constraints.maxWidth, constraints.maxHeight),
        );
      },
    );
  }
}

class _CommunityBgPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    const gradient = LinearGradient(
      colors: [
        Color(0xFF020617),
        Color(0xFF0B1120),
        Color(0xFF111827),
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );
    canvas.drawRect(rect, Paint()..shader = gradient.createShader(rect));

    final nebulaPaint = Paint()..blendMode = BlendMode.plus;
    void drawNebula(Color color, Offset center, double radius) {
      final radial = RadialGradient(
        colors: [
          color.withValues(alpha: 0.0),
          color.withValues(alpha: 0.4),
        ],
      );
      final r = Rect.fromCircle(center: center, radius: radius);
      nebulaPaint.shader = radial.createShader(r);
      canvas.drawCircle(center, radius, nebulaPaint);
    }

    drawNebula(const Color(0xFF4C1D95), Offset(size.width * 0.2, size.height * 0.3),
        size.width * 0.4);
    drawNebula(const Color(0xFF0EA5E9), Offset(size.width * 0.8, size.height * 0.2),
        size.width * 0.35);
    drawNebula(const Color(0xFFEC4899), Offset(size.width * 0.6, size.height * 0.7),
        size.width * 0.45);

    final rand = Random(19);
    final starPaint = Paint()..color = const Color(0xFFFFFFFF);

    for (var layer = 0; layer < 3; layer++) {
      final count = 80 + layer * 40;
      final baseAlpha = 0.1 + layer * 0.1;
      for (var i = 0; i < count; i++) {
        final dx = rand.nextDouble() * size.width;
        final dy = rand.nextDouble() * size.height;
        final r = 0.4 + rand.nextDouble() * (1.2 + layer * 0.3);
        starPaint.color =
            const Color(0xFFFFFFFF).withValues(alpha: baseAlpha + rand.nextDouble() * 0.3);
        canvas.drawCircle(Offset(dx, dy), r, starPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

