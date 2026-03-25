import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../services/gemini_service.dart';
import '../widgets/galaxy_background.dart';
import 'consultation_detail_page.dart';

const _kGradientColors = [
  Color(0xFF6A0DAD),
  Color(0xFF9B59B6),
  Color(0xFF3498DB),
  Color(0xFF1ABC9C),
];

final List<Map<String, dynamic>> consultations = [
  {
    'id': 'lettura_mano',
    'title': 'Lettura della Mano',
    'subtitle': 'Il tuo destino è scritto nel palmo',
    'teaser': 'Le linee della tua mano raccontano la storia della tua anima. '
        'Ogni segno, ogni curva nasconde un messaggio cosmico '
        'che attende di essere svelato...',
    'themes': ['destiny', 'soul', 'palm reading', 'mystical lines', 'cosmic'],
    'color': const Color(0xFFFF9F43),
    'icon': '🤚',
    'includes': [
      'Analisi delle linee principali (vita, cuore, testa)',
      'Lettura dei segni e dei monti del palmo',
      'Interpretazione personalizzata del tuo percorso',
      'Risposte su talenti e predisposizioni',
    ],
  },
  {
    'id': 'consulenza_astrologica',
    'title': 'Consulenza Astrologica di Nascita',
    'subtitle': 'Le stelle raccontano la tua storia',
    'teaser': 'Il momento esatto della tua nascita ha tracciato una mappa '
        'celeste unica nell\'universo. I pianeti erano in posizioni '
        'perfette per disegnare chi sei destinato a diventare...',
    'themes': ['birth chart', 'astrology', 'planets', 'destiny map', 'stars'],
    'color': const Color(0xFF6C5CE7),
    'icon': '✨',
    'includes': [
      'Carta natale completa e interpretata',
      'Posizioni dei pianeti al momento della nascita',
      'Caratteristiche e talenti innati',
      'Conoscenza di sé e potenziale evolutivo',
    ],
  },
  {
    'id': 'rivoluzione_solare',
    'title': 'Rivoluzione Solare',
    'subtitle': 'Il tuo anno sotto i riflettori cosmici',
    'teaser': 'Ogni anno, il Sole ritorna esattamente dove era '
        'nel momento della tua nascita. Questo istante magico '
        'apre un portale verso il tuo anno più straordinario...',
    'themes': ['solar return', 'yearly forecast', 'sun energy', 'new cycle'],
    'color': const Color(0xFFFF6B6B),
    'icon': '☀️',
    'includes': [
      'Analisi dell\'anno a partire dal tuo compleanno',
      'Periodi favorevoli per progetti e cambiamenti',
      'Energie del Sole nel tuo nuovo ciclo',
      'Suggerimenti per massimizzare l\'anno a venire',
    ],
  },
  {
    'id': 'consulti_gruppo',
    'title': 'Consulti di Gruppo',
    'subtitle': 'Sinergie e carte a confronto',
    'teaser': 'Confronta le carte astrali o le mani per identificare '
        'la miglior sinergia nel team lavorativo o nella relazione familiare.',
    'themes': ['group', 'synergy', 'team', 'family', 'comparison'],
    'color': const Color(0xFF22C55E),
    'icon': '👥',
    'includes': [
      'Confronto carte astrali o letture mano',
      'Sinergia in team lavorativo o famiglia',
      'Dinamiche di coppia o gruppo',
    ],
  },
  {
    'id': 'astropersonalita',
    'title': 'Astropersonalità',
    'subtitle': 'I personaggi interiori sotto le stelle',
    'teaser': 'Scopri i diversi "personaggi interiori", sviluppare talenti '
        'e ridurre conflitti con la guida dell\'astrologia.',
    'themes': ['personality', 'inner self', 'talents', 'moon', 'archetypes'],
    'color': const Color(0xFF38BDF8),
    'icon': '🌙',
    'includes': [
      'Scoperta dei personaggi interiori',
      'Sviluppo dei talenti',
      'Riduzione dei conflitti interiori',
    ],
  },
  {
    'id': 'lettura_elemento',
    'title': 'Lettura dell\'Elemento (traccia d\'anima)',
    'subtitle': 'Origine d\'anima e missione evolutiva',
    'teaser': 'Riconosce la nostra origine d\'anima e la missione evolutiva '
        'attraverso gli elementi e le tracce celesti.',
    'themes': ['soul', 'elements', 'water', 'fire', 'evolution'],
    'color': const Color(0xFF0EA5E9),
    'icon': '🌊',
    'includes': [
      'Origine d\'anima e traccia evolutiva',
      'Elementi e loro influenza',
      'Missione personale',
    ],
  },
  {
    'id': 'lettura_tarocchi',
    'title': 'Lettura Tarocchi',
    'subtitle': 'Risposte e scelte a breve termine',
    'teaser': 'Collegare simbologie per trovare risposte a breve termine '
        'verso le possibili scelte e decisioni.',
    'themes': ['tarot', 'symbols', 'choices', 'guidance', 'cards'],
    'color': const Color(0xFFEC4899),
    'icon': '🃏',
    'includes': [
      'Stese personalizzate',
      'Risposte a breve termine',
      'Supporto nelle scelte e decisioni',
    ],
  },
  {
    'id': 'lettura_mista',
    'title': 'Lettura Mista',
    'subtitle': 'Consulenze personalizzate multi-strumento',
    'teaser': 'Consulenze personalizzate che combinano più strumenti '
        'di lettura per un percorso su misura.',
    'themes': ['mixed', 'personalized', 'multiple tools', 'custom'],
    'color': const Color(0xFF6366F1),
    'icon': '🔮',
    'includes': [
      'Combinazione di più strumenti di lettura',
      'Percorso su misura per te',
      'Consulenza personalizzata',
    ],
  },
  {
    'id': 'workshop',
    'title': 'Workshop Laboratori e Corsi',
    'subtitle': 'Apprendimento base e intuitivo',
    'teaser': 'Apprendimento base con metodi semplici e intuitivi, '
        'anche per bambini.',
    'themes': ['workshop', 'learning', 'courses', 'intuitive'],
    'color': const Color(0xFF4ADE80),
    'icon': '📚',
    'includes': [
      'Metodi semplici e intuitivi',
      'Apprendimento base',
      'Anche per bambini',
    ],
  },
];

class ConMurenaPage extends StatelessWidget {
  const ConMurenaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0a0a1a),
      body: GalaxyBackground(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 4),
                child: ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (bounds) => const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: _kGradientColors,
                  ).createShader(bounds),
                  child: const Text(
                    'Con Murena',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
                child: Text(
                  'Scopri il tuo percorso cosmico',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontSize: 14,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.only(bottom: 24),
                  itemCount: consultations.length,
                  itemBuilder: (context, index) {
                    final item = consultations[index];
                    final color = item['color'] as Color;
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (_) => ConsultationDetailPage(
                              consultation: item,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: Colors.white.withValues(alpha: 0.08),
                          border: Border.all(
                            color: color.withValues(alpha: 0.3),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: color.withValues(alpha: 0.2),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(24),
                              ),
                              child: FutureBuilder<String>(
                                future: GeminiService.getConsultationImageUrl(
                                  item['id'] as String,
                                  List<String>.from(
                                    item['themes'] as List<dynamic>,
                                  ),
                                ),
                                builder: (context, snapshot) {
                                  if (!snapshot.hasData) {
                                    return Container(
                                      height: 200,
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
                                    height: 200,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) => Container(
                                      height: 200,
                                      color: color.withValues(alpha: 0.2),
                                    ),
                                    errorWidget: (context, url, error) =>
                                        Container(
                                      height: 200,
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
                                          item['icon'] as String,
                                          style: const TextStyle(
                                            fontSize: 60,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        item['icon'] as String,
                                        style: const TextStyle(fontSize: 24),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          item['title'] as String,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    item['subtitle'] as String,
                                    style: TextStyle(
                                      color: color,
                                      fontSize: 13,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    item['teaser'] as String,
                                    style: TextStyle(
                                      color: Colors.white
                                          .withValues(alpha: 0.75),
                                      fontSize: 14,
                                      height: 1.6,
                                    ),
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 16),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      gradient: LinearGradient(
                                        colors: [
                                          color,
                                          color.withValues(alpha: 0.6),
                                        ],
                                      ),
                                    ),
                                    child: const Text(
                                      'Scopri di più →',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
