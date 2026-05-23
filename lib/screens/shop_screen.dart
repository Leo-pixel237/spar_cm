import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/spar_theme.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  static const _magasins = [
    {
      'nom': 'SPAR YASSA',
      'adresse': 'Douala Yassa, avant tradex',
      'image': 'https://picsum.photos/seed/sparyassa/300/150',
    },
    {
      'nom': 'SPAR NDOKOTI',
      'adresse': 'Ndokoti',
      'image': 'https://picsum.photos/seed/sparndokoti/300/150',
    },
    {
      'nom': 'SPAR AKWA',
      'adresse': 'Akwa, Douala',
      'image': 'https://picsum.photos/seed/sparakwa/300/150',
    },
    {
      'nom': 'SPAR BONANJO',
      'adresse': 'Bonanjo, Douala',
      'image': 'https://picsum.photos/seed/sparbonanjo/300/150',
    },
  ];

  static const _categories = [
    {
      'label': 'Alimentaires',
      'image': 'https://images.unsplash.com/photo-1607623814075-e51df1bdc82f?w=150&h=150&fit=crop',
    },
    {
      'label': 'Boissons',
      'image': 'https://images.unsplash.com/photo-1527661591475-527312dd65f5?w=150&h=150&fit=crop',
    },
    {
      'label': 'Fruits & Légumes',
      'image': 'https://images.unsplash.com/photo-1610832958506-aa56368176cf?w=150&h=150&fit=crop',
    },
    {
      'label': 'Hygiène',
      'image': 'https://images.unsplash.com/photo-1556228578-8c89e6adf883?w=150&h=150&fit=crop',
    },
    {
      'label': 'Maison',
      'image': 'https://images.unsplash.com/photo-1583947215259-38e31be8751f?w=150&h=150&fit=crop',
    },
    {
      'label': 'Électronique',
      'image': 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=150&h=150&fit=crop',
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
        title: Text('Shop',
            style: GoogleFonts.manrope(
                color: SparTheme.green, fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: SparTheme.red),
            onPressed: () {},
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      backgroundColor: const Color(0xFFEFF7F2),
      body: ListView(
        children: [
          _SectionHeader(title: 'Nouveautés'),
          const _EmptyState(message: 'Aucune nouveauté disponible pour le moment.'),
          _SectionHeader(title: 'Nos Magasins'),
          SizedBox(
            height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _magasins.length,
              itemBuilder: (_, i) => _StoreCard(store: _magasins[i]),
            ),
          ),
          const SizedBox(height: 8),
          _SectionHeader(title: 'Nos Catégories'),
          SizedBox(
            height: 110,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              itemBuilder: (_, i) => _CategoryChip(
                label: _categories[i]['label']!,
                image: _categories[i]['image']!,
              ),
            ),
          ),
          const SizedBox(height: 8),
          _SectionHeader(title: 'Dernières Promotions'),
          const _EmptyState(message: 'Aucune promo en cours pour le moment.'),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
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
          Text(title,
              style: GoogleFonts.manrope(
                  color: SparTheme.green,
                  fontWeight: FontWeight.w700,
                  fontSize: 16)),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String message;
  const _EmptyState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(Icons.image_not_supported_outlined,
              size: 48, color: Colors.grey[300]),
          const SizedBox(height: 8),
          Text(message,
              style: GoogleFonts.manrope(color: Colors.grey, fontSize: 13),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _StoreCard extends StatelessWidget {
  final Map<String, String> store;
  const _StoreCard({required this.store});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 12),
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
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(12)),
            child: CachedNetworkImage(
              imageUrl: store['image']!,
              height: 75,
              width: double.infinity,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(
                height: 75,
                color: SparTheme.green.withOpacity(0.08),
                child: const Center(
                  child: CircularProgressIndicator(
                      color: SparTheme.green, strokeWidth: 2),
                ),
              ),
              errorWidget: (_, __, ___) => Container(
                height: 75,
                color: SparTheme.green.withOpacity(0.08),
                child: const Center(
                  child: Icon(Icons.store_outlined,
                      color: SparTheme.green, size: 30),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(store['nom']!,
                    style: GoogleFonts.manrope(
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                        color: SparTheme.textDark),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(store['adresse']!,
                    style: GoogleFonts.manrope(
                        fontSize: 9, color: SparTheme.textGrey),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final String image;
  const _CategoryChip({required this.label, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 85,
      margin: const EdgeInsets.only(right: 10),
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
      child: Column(
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(12)),
            child: CachedNetworkImage(
              imageUrl: image,
              height: 65,
              width: double.infinity,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(
                height: 65,
                color: SparTheme.green.withOpacity(0.08),
              ),
              errorWidget: (_, __, ___) => Container(
                height: 65,
                color: SparTheme.green.withOpacity(0.08),
                child: const Icon(Icons.category_outlined,
                    color: SparTheme.green),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            child: Text(label,
                style: GoogleFonts.manrope(
                    fontSize: 9,
                    color: SparTheme.textDark,
                    fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
                maxLines: 2),
          ),
        ],
      ),
    );
  }
}