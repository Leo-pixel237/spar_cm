import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/spar_theme.dart';
import 'package:cached_network_image/cached_network_image.dart';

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

  final List<Map> _promos = [
    {
      'nom': 'Fruits & Légumes',
      'prix': '1 200 FCFA',
      'ancien': '1 500 FCFA',
      'remise': '-20%',
      'categorie': 'Fruits et legumes',
      'image': 'https://images.unsplash.com/photo-1610832958506-aa56368176cf?w=300&h=200&fit=crop',
    },
    {
      'nom': 'Boissons fraîches',
      'prix': '850 FCFA',
      'ancien': '1 000 FCFA',
      'remise': '-15%',
      'categorie': 'Boissons',
      'image': 'https://images.unsplash.com/photo-1550583724-b2692b85b150?w=300&h=200&fit=crop',
    },
    {
      'nom': 'Boulangerie',
      'prix': '450 FCFA',
      'ancien': '500 FCFA',
      'remise': '-10%',
      'categorie': 'Alimentaires',
      'image': 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=300&h=200&fit=crop',
    },
    {
      'nom': 'Télévision LED',
      'prix': '45 000 FCFA',
      'ancien': '60 000 FCFA',
      'remise': '-25%',
      'categorie': 'Electronique-Electromenager',
      'image': 'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=300&h=200&fit=crop',
    },
    {
      'nom': 'Viandes fraîches',
      'prix': '3 500 FCFA',
      'ancien': '4 000 FCFA',
      'remise': '-12%',
      'categorie': 'Alimentaires',
      'image': 'https://images.unsplash.com/photo-1607623814075-e51df1bdc82f?w=300&h=200&fit=crop',
    },
    {
      'nom': 'Lait Candia',
      'prix': '650 FCFA',
      'ancien': '750 FCFA',
      'remise': '-13%',
      'categorie': 'Boissons',
      'image': 'https://images.unsplash.com/photo-1563636619-e9143da7973b?w=300&h=200&fit=crop',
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
                      child: Text(_selectedCategory,
                          style: GoogleFonts.manrope(
                              color: SparTheme.green,
                              fontWeight: FontWeight.w500,
                              fontSize: 14)),
                    ),
                    const Icon(Icons.keyboard_arrow_down, color: SparTheme.green),
                  ],
                ),
              ),
            ),
          ),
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
                leading: const Icon(Icons.category_outlined),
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
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12)),
                child: CachedNetworkImage(
                  imageUrl: promo['image'] as String,
                  height: 90,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(
                    height: 90,
                    color: const Color(0xFFE8F5EE),
                  ),
                  errorWidget: (_, __, ___) => Container(
                    height: 90,
                    color: const Color(0xFFE8F5EE),
                    child: const Icon(Icons.image_outlined,
                        color: SparTheme.green),
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 6, vertical: 2),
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