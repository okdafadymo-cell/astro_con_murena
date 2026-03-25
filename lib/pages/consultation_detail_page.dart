import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:astro_con_murena/l10n/app_localizations.dart';

import '../services/gemini_service.dart';
import '../widgets/galaxy_background.dart';

const _kGradientColors = [
  Color(0xFF6A0DAD),
  Color(0xFF9B59B6),
  Color(0xFF3498DB),
  Color(0xFF1ABC9C),
];

class ConsultationDetailPage extends StatelessWidget {
  const ConsultationDetailPage({
    super.key,
    required this.consultation,
  });

  final Map<String, dynamic> consultation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final color = consultation['color'] as Color;
    final includes = consultation['includes'] as List<dynamic>?;
    final isLetturaElemento = consultation['id'] == 'lettura_elemento';
    final displayTitle = isLetturaElemento
        ? l10n.letturaElementoTitle
        : consultation['title'] as String;
    final displaySubtitle = isLetturaElemento
        ? l10n.letturaElementoSubtitle
        : consultation['subtitle'] as String;
    final displayDescription = isLetturaElemento
        ? l10n.letturaElementoDescription
        : consultation['teaser'] as String;
    final includesTitle = isLetturaElemento
        ? l10n.letturaElementoWhatIncludesTitle
        : 'Cosa include questa consulenza:';

    return Scaffold(
      backgroundColor: const Color(0xFF0a0a1a),
      body: GalaxyBackground(
        child: SafeArea(
          child: Column(
            children: [
              AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ClipRRect(
                        child: FutureBuilder<String>(
                          future: GeminiService.getConsultationImageUrl(
                            consultation['id'] as String,
                            List<String>.from(
                              consultation['themes'] as List<dynamic>,
                            ),
                          ),
                          builder: (context, snapshot) {
                            if (!snapshot.hasData) {
                              return Container(
                                height: 300,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      color.withValues(alpha: 0.3),
                                      Colors.black,
                                    ],
                                  ),
                                ),
                                child: Center(
                                  child: CircularProgressIndicator(
                                    color: color,
                                  ),
                                ),
                              );
                            }
                            return CachedNetworkImage(
                              imageUrl: snapshot.data!,
                              height: 300,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(
                                height: 300,
                                color: color.withValues(alpha: 0.2),
                              ),
                              errorWidget: (context, url, error) => Container(
                                height: 300,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      color.withValues(alpha: 0.4),
                                      Colors.black,
                                    ],
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    consultation['icon'] as String,
                                    style: const TextStyle(fontSize: 80),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  consultation['icon'] as String,
                                  style: const TextStyle(fontSize: 40),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    displayTitle,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 24,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              displaySubtitle,
                              style: TextStyle(
                                color: color,
                                fontSize: 16,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              displayDescription,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.85),
                                fontSize: 16,
                                height: 1.6,
                              ),
                            ),
                            const SizedBox(height: 24),
                            Container(
                              height: 2,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    color.withValues(alpha: 0.8),
                                    color.withValues(alpha: 0.2),
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              includesTitle,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            if (isLetturaElemento)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildBulletPoint(l10n.letturaElementoPoint1),
                                  _buildBulletPoint(l10n.letturaElementoPoint2),
                                ],
                              )
                            else if (consultation['id'] == 'lettura_mano')
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildBulletPoint(l10n.letturaManoPoint1),
                                  _buildBulletPoint(l10n.letturaManoPoint2),
                                  _buildBulletPoint(l10n.letturaManoPoint3),
                                  _buildBulletPoint(l10n.letturaManoPoint4),
                                ],
                              )
                            else if (includes != null && includes.isNotEmpty)
                              ...includes.map<Widget>(
                                (e) => _buildBulletPoint(e.toString()),
                              )
                            else
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Text(
                                  'Consulenza personalizzata basata sui temi: '
                                  '${(consultation['themes'] as List<dynamic>).join(', ')}.',
                                  style: TextStyle(
                                    color: Colors.white
                                        .withValues(alpha: 0.85),
                                    fontSize: 15,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            const SizedBox(height: 32),
                            GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(context, '/appointments');
                              },
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                  horizontal: 24,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                  gradient: const LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: _kGradientColors,
                                    stops: [0.0, 0.35, 0.7, 1.0],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF9B59B6)
                                          .withValues(alpha: 0.45),
                                      blurRadius: 20,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: const Text(
                                  'Prenota una Consulenza',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '• ',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
