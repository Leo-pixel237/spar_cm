import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/spar_theme.dart';

class FideliteScreen extends StatelessWidget {
  const FideliteScreen({super.key});

  static const _magasins = [
    {
      'nom': 'SPAR AKWA',
      'image': 'https://images.unsplash.com/photo-1542838132-92c53300491e?w=100&h=100&fit=crop',
    },
    {
      'nom': 'SPAR BASTOS',
      'image': 'https://images.unsplash.com/photo-1604719312566-8912e9227c6a?w=100&h=100&fit=crop',
    },
    {
      'nom': 'SPAR BERTOUA',
      'image': 'https://images.unsplash.com/photo-1578916171728-46686eac8d58?w=100&h=100&fit=crop',
    },
    {
      'nom': 'SPAR BONABERI',
      'image': 'https://images.unsplash.com/photo-1588964895597-cfccd6e2dbf9?w=100&h=100&fit=crop',
    },
    {
      'nom': 'SPAR BONANJO',
      'image': 'https://images.unsplash.com/photo-1542838132-92c53300491e?w=100&h=100&fit=crop',
    },
    {
      'nom': 'SPAR EXPRESS BONAMOUSSA',
      'image': 'https://images.unsplash.com/photo-1604719312566-8912e9227c6a?w=100&h=100&fit=crop',
    },
    {
      'nom': 'SPAR NDOKOTI',
      'image': 'https://images.unsplash.com/photo-1578916171728-46686eac8d58?w=100&h=100&fit=crop',
    },
    {
      'nom': 'SPAR YASSA',
      'image': 'https://images.unsplash.com/photo-1588964895597-cfccd6e2dbf9?w=100&h=100&fit=crop',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: Container(
            decoration: BoxDecoration(
              color: SparTheme.red,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Center(
              child: Text('SP',
                  style: GoogleFonts.manrope(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 11)),
            ),
          ),
        ),
        title: Text('Fidélité',
            style: GoogleFonts.manrope(
                color: SparTheme.green, fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
              icon: const Icon(Icons.share_outlined, color: SparTheme.textGrey),
              onPressed: () {}),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFF0EDED),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.manrope(
                    fontSize: 14, color: SparTheme.textDark),
                children: [
                  const TextSpan(text: 'Total des points : '),
                  TextSpan(
                    text: '0PTS',
                    style: GoogleFonts.manrope(
                        color: SparTheme.red, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: _magasins.length,
              itemBuilder: (_, i) => _FideliteRow(
                nom: _magasins[i]['nom']!,
                image: _magasins[i]['image']!,
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'qr',
            backgroundColor: SparTheme.red,
            onPressed: () {},
            child: const Icon(Icons.qr_code_scanner, color: Colors.white),
          ),
          const SizedBox(width: 12),
          FloatingActionButton(
            heroTag: 'wallet',
            backgroundColor: SparTheme.green,
            onPressed: () {},
            child: const Icon(Icons.account_balance_wallet_outlined,
                color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _FideliteRow extends StatelessWidget {
  final String nom;
  final String image;
  const _FideliteRow({required this.nom, required this.image});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => HistoriqueScreen(magasin: nom),
        ),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE0E0E0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                image,
                width: 48,
                height: 48,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 48,
                  height: 48,
                  color: SparTheme.green.withOpacity(0.1),
                  child: const Icon(Icons.store_outlined,
                      color: SparTheme.green, size: 24),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(nom,
                      style: GoogleFonts.manrope(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          color: SparTheme.textDark)),
                  const SizedBox(height: 2),
                  Text('0PTS',
                      style: GoogleFonts.manrope(
                          color: SparTheme.red,
                          fontWeight: FontWeight.w700,
                          fontSize: 14)),
                ],
              ),
            ),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: SparTheme.green.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.chevron_right,
                  color: SparTheme.green, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}

// ── PAGE HISTORIQUE ──
class HistoriqueScreen extends StatelessWidget {
  final String magasin;
  const HistoriqueScreen({super.key, required this.magasin});

  // Données de test
  static const _historique = [
    {
      'date': '15 Mai 2026',
      'montant': '12 500 FCFA',
      'points': '+25 PTS',
      'articles': '8 articles',
    },
    {
      'date': '10 Mai 2026',
      'montant': '8 200 FCFA',
      'points': '+16 PTS',
      'articles': '5 articles',
    },
    {
      'date': '02 Mai 2026',
      'montant': '25 000 FCFA',
      'points': '+50 PTS',
      'articles': '14 articles',
    },
    {
      'date': '28 Avril 2026',
      'montant': '5 600 FCFA',
      'points': '+11 PTS',
      'articles': '3 articles',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(magasin,
            style: GoogleFonts.manrope(
                color: SparTheme.green,
                fontWeight: FontWeight.w700,
                fontSize: 16)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: SparTheme.green),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      backgroundColor: const Color(0xFFF0EDED),
      body: Column(
        children: [
          // Carte points totaux
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF00552C), Color(0xFF007A3D)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Mes points',
                        style: GoogleFonts.manrope(
                            color: Colors.white70, fontSize: 12)),
                    const SizedBox(height: 4),
                    Text('0 PTS',
                        style: GoogleFonts.manrope(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.qr_code,
                      color: Colors.white, size: 36),
                ),
              ],
            ),
          ),
          // Titre historique
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(
              children: [
                Container(
                  width: 3,
                  height: 18,
                  decoration: BoxDecoration(
                    color: SparTheme.green,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 8),
                Text('Historique des achats',
                    style: GoogleFonts.manrope(
                        color: SparTheme.green,
                        fontWeight: FontWeight.w700,
                        fontSize: 16)),
              ],
            ),
          ),
          // Liste historique
          Expanded(
            child: _historique.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.receipt_long_outlined,
                            size: 64, color: Colors.grey[300]),
                        const SizedBox(height: 12),
                        Text('Aucun achat pour le moment',
                            style: GoogleFonts.manrope(
                                color: Colors.grey, fontSize: 14)),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _historique.length,
                    itemBuilder: (_, i) => _HistoriqueCard(
                      achat: _historique[i],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _HistoriqueCard extends StatelessWidget {
  final Map<String, String> achat;
  const _HistoriqueCard({required this.achat});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0E0E0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: SparTheme.green.withOpacity(0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.receipt_outlined,
                color: SparTheme.green, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(achat['date']!,
                    style: GoogleFonts.manrope(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: SparTheme.textDark)),
                const SizedBox(height: 2),
                Text(achat['articles']!,
                    style: GoogleFonts.manrope(
                        fontSize: 11, color: SparTheme.textGrey)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(achat['montant']!,
                  style: GoogleFonts.manrope(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: SparTheme.textDark)),
              const SizedBox(height: 2),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: SparTheme.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(achat['points']!,
                    style: GoogleFonts.manrope(
                        color: SparTheme.green,
                        fontWeight: FontWeight.w700,
                        fontSize: 11)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}