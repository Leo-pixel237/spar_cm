import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/spar_theme.dart';

// ══════════════════════════════════════════
// PROMOTIONS SCREEN
// ══════════════════════════════════════════
class PromosScreen extends StatefulWidget {
  const PromosScreen({super.key});

  @override
  State<PromosScreen> createState() => _PromosScreenState();
}

class _PromosScreenState extends State<PromosScreen> {
  String _selectedCategory = 'Toutes les categories';

  final List<String> _categories = [
    'Toutes les categories',
    'Alimentaires',
    'Boissons',
    'Electronique-Electromenager',
    'Fruits et legumes',
    'Hygiène',
    'Légumes',
    'Maison',
  ];

  // Données de test promos
  static const _promos = [
    {
      'nom': 'Fruits & Légumes',
      'prix': '1 200 FCFA',
      'ancien': '1 500 FCFA',
      'remise': '-20%',
      'categorie': 'Fruits et legumes',
      'icon': Icons.eco_outlined,
      'color': Color(0xFFE8F5EE),
      'iconColor': Color(0xFF00552C),
    },
    {
      'nom': 'Boissons fraîches',
      'prix': '850 FCFA',
      'ancien': '1 000 FCFA',
      'remise': '-15%',
      'categorie': 'Boissons',
      'icon': Icons.local_drink_outlined,
      'color': Color(0xFFE3F2FD),
      'iconColor': Color(0xFF1565C0),
    },
    {
      'nom': 'Boulangerie',
      'prix': '450 FCFA',
      'ancien': '500 FCFA',
      'remise': '-10%',
      'categorie': 'Alimentaires',
      'icon': Icons.bakery_dining_outlined,
      'color': Color(0xFFFFF8E1),
      'iconColor': Color(0xFFE65100),
    },
    {
      'nom': 'Télévision LED',
      'prix': '45 000 FCFA',
      'ancien': '60 000 FCFA',
      'remise': '-25%',
      'categorie': 'Electronique-Electromenager',
      'icon': Icons.tv_outlined,
      'color': Color(0xFFF3E5F5),
      'iconColor': Color(0xFF6A1B9A),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedCategory == 'Toutes les categories'
        ? _promos
        : _promos.where((p) => p['categorie'] == _selectedCategory).toList();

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
        title: Text('Promotions',
            style: GoogleFonts.manrope(
                color: SparTheme.green, fontWeight: FontWeight.w700)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFF0EDED),
      body: Column(
        children: [
          // Filtre catégorie
          Padding(
            padding: const EdgeInsets.all(16),
            child: GestureDetector(
              onTap: () => _showCategorySheet(context),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: const Color(0xFFD0DDD1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.list, color: SparTheme.green, size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _selectedCategory,
                        style: GoogleFonts.manrope(
                          color: SparTheme.green,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const Icon(Icons.keyboard_arrow_down, color: SparTheme.green),
                  ],
                ),
              ),
            ),
          ),
          // Grille promos
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Text('Aucune promo dans cette catégorie',
                        style: GoogleFonts.manrope(color: Colors.grey)))
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.85,
                    ),
                    itemCount: filtered.length,
                    itemBuilder: (_, i) => _PromoCard(promo: filtered[i]),
                  ),
          ),
        ],
      ),
    );
  }

  void _showCategorySheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: Text('Choisir la catégorie',
                style: GoogleFonts.manrope(
                    fontWeight: FontWeight.w600, fontSize: 16)),
          ),
          ..._categories.map((cat) => ListTile(
                leading: cat == 'Toutes les categories'
                    ? const Icon(Icons.list)
                    : const Icon(Icons.category_outlined),
                title: Text(cat, style: GoogleFonts.manrope(fontSize: 14)),
                onTap: () {
                  setState(() => _selectedCategory = cat);
                  Navigator.pop(context);
                },
              )),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _PromoCard extends StatelessWidget {
  final Map promo;
  const _PromoCard({required this.promo});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 90,
                decoration: BoxDecoration(
                  color: promo['color'] as Color,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: Center(
                    child: Icon(promo['icon'] as IconData,
                        size: 40, color: promo['iconColor'] as Color)),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: SparTheme.red,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(promo['remise'] as String,
                      style: GoogleFonts.manrope(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(promo['nom'] as String,
                    style: GoogleFonts.manrope(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: SparTheme.textDark),
                    maxLines: 2),
                const SizedBox(height: 4),
                Text(promo['prix'] as String,
                    style: GoogleFonts.manrope(
                        color: SparTheme.red,
                        fontWeight: FontWeight.w700,
                        fontSize: 13)),
                Text(promo['ancien'] as String,
                    style: GoogleFonts.manrope(
                        color: Colors.grey,
                        fontSize: 11,
                        decoration: TextDecoration.lineThrough)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════
// FIDÉLITÉ SCREEN
// ══════════════════════════════════════════
class FideliteScreen extends StatelessWidget {
  const FideliteScreen({super.key});

  static const _magasins = [
    'SPAR AKWA', 'SPAR BASTOS', 'SPAR BERTOUA',
    'SPAR BONABERI', 'SPAR BONANJO', 'SPAR EXPRESS BONAMOUSSA',
    'SPAR NDOKOTI', 'SPAR YASSA',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: Container(
            decoration: BoxDecoration(
                color: SparTheme.red, borderRadius: BorderRadius.circular(6)),
            child: Center(
                child: Text('SP',
                    style: GoogleFonts.manrope(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 11))),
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
              itemBuilder: (_, i) => _FideliteRow(nom: _magasins[i]),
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
  const _FideliteRow({required this.nom});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Row(
        children: [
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
              color: Colors.grey[200],
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════
// PROFIL SCREEN
// ══════════════════════════════════════════
class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: Container(
            decoration: BoxDecoration(
                color: SparTheme.red, borderRadius: BorderRadius.circular(6)),
            child: Center(
                child: Text('SP',
                    style: GoogleFonts.manrope(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 11))),
          ),
        ),
        title: Text('Profil',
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
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // QR Code card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE0E0E0)),
            ),
            child: Column(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  color: Colors.black,
                  child: const Icon(Icons.qr_code, size: 80, color: Colors.white),
                ),
                const SizedBox(height: 8),
                Text(
                  'votre.email@privaterelay.appleid.com',
                  style: GoogleFonts.manrope(
                      color: SparTheme.textGrey, fontSize: 11),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  'Créé le 19 mai 2026, 16:35',
                  style: GoogleFonts.manrope(
                      color: Colors.grey, fontSize: 10),
                ),
                const SizedBox(height: 16),
                // Points par magasin
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: ['NDOKOTI', 'BONABERI', 'BERTOUA', 'EXPRESS UNIV.']
                      .map((m) => Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF5F5),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: const Color(0xFFFFE0E0)),
                            ),
                            child: Column(
                              children: [
                                Text('0 PTS',
                                    style: GoogleFonts.manrope(
                                        color: SparTheme.green,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 12)),
                                Text('0 PTS',
                                    style: GoogleFonts.manrope(
                                        color: SparTheme.red,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 11)),
                                Text(m,
                                    style: GoogleFonts.manrope(
                                        color: SparTheme.textGrey,
                                        fontSize: 9)),
                              ],
                            ),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Menu items
          ...[
            {'icon': Icons.edit_outlined, 'label': 'Modifier mes informations'},
            {'icon': Icons.notifications_outlined, 'label': 'Notifications'},
            {'icon': Icons.help_outline, 'label': 'Suggestions'},
            {'icon': Icons.info_outline, 'label': 'À Propos'},
            {'icon': Icons.share_outlined, 'label': 'Partager SPAR CM'},
          ].map((item) => _MenuItem(
                icon: item['icon'] as IconData,
                label: item['label'] as String,
                onTap: () {},
              )),
          const SizedBox(height: 8),
          // Supprimer compte
          _MenuItem(
            icon: Icons.delete_outline,
            label: 'Supprimer mon compte',
            onTap: () {},
            isDestructive: true,
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isDestructive ? const Color(0xFFFFF5F5) : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
              color: isDestructive
                  ? const Color(0xFFFFE0E0)
                  : const Color(0xFFE0E0E0)),
        ),
        child: Row(
          children: [
            Icon(icon,
                color: isDestructive ? SparTheme.red : SparTheme.textGrey,
                size: 20),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.manrope(
                  color: isDestructive ? SparTheme.red : SparTheme.textDark,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
            Icon(Icons.chevron_right,
                color: isDestructive ? SparTheme.red : Colors.grey, size: 20),
          ],
        ),
      ),
    );
  }
}