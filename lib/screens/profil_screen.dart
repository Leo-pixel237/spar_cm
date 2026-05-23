import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/spar_theme.dart';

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
                  style: GoogleFonts.manrope(color: Colors.grey, fontSize: 10),
                ),
                const SizedBox(height: 16),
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
          _MenuItem(
            icon: Icons.edit_outlined,
            label: 'Modifier mes informations',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ModifierInfoScreen(),
              ),
            ),
          ),
          _MenuItem(
            icon: Icons.notifications_outlined,
            label: 'Notifications',
            onTap: () {},
          ),
          _MenuItem(
            icon: Icons.help_outline,
            label: 'Suggestions',
            onTap: () {},
          ),
          _MenuItem(
            icon: Icons.info_outline,
            label: 'À Propos',
            onTap: () {},
          ),
          _MenuItem(
            icon: Icons.share_outlined,
            label: 'Partager SPAR CM',
            onTap: () {},
          ),
          const SizedBox(height: 8),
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
              child: Text(label,
                  style: GoogleFonts.manrope(
                      color: isDestructive ? SparTheme.red : SparTheme.textDark,
                      fontWeight: FontWeight.w500,
                      fontSize: 14)),
            ),
            Icon(Icons.chevron_right,
                color: isDestructive ? SparTheme.red : Colors.grey, size: 20),
          ],
        ),
      ),
    );
  }
}

class ModifierInfoScreen extends StatefulWidget {
  const ModifierInfoScreen({super.key});

  @override
  State<ModifierInfoScreen> createState() => _ModifierInfoScreenState();
}

class _ModifierInfoScreenState extends State<ModifierInfoScreen> {
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _phoneController = TextEditingController();
  String? _sexe;
  DateTime? _dateNaissance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Modification Information',
            style: GoogleFonts.manrope(
                color: SparTheme.textDark, fontWeight: FontWeight.w600)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: SparTheme.textDark),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      backgroundColor: const Color(0xFFF0EDED),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel('Numéro de téléphone ou Adresse email *'),
            _buildField(
              controller: _phoneController,
              hint: 'votre.email@privaterelay.appleid.com',
              enabled: false,
            ),
            const SizedBox(height: 16),
            _buildLabel('Nom *'),
            _buildField(
              controller: _nomController,
              hint: 'Entrer votre nom',
            ),
            const SizedBox(height: 16),
            _buildLabel('Prénom *'),
            _buildField(
              controller: _prenomController,
              hint: 'Entrer votre prénom',
            ),
            const SizedBox(height: 16),
            _buildLabel('Sexe'),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFE0E0E0)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: RadioListTile<String>(
                      title: Text('Masculin',
                          style: GoogleFonts.manrope(fontSize: 13)),
                      value: 'M',
                      groupValue: _sexe,
                      onChanged: (v) => setState(() => _sexe = v),
                      activeColor: SparTheme.green,
                    ),
                  ),
                  Expanded(
                    child: RadioListTile<String>(
                      title: Text('Féminin',
                          style: GoogleFonts.manrope(fontSize: 13)),
                      value: 'F',
                      groupValue: _sexe,
                      onChanged: (v) => setState(() => _sexe = v),
                      activeColor: SparTheme.green,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildLabel('Date de naissance'),
            GestureDetector(
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime(1990),
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                  builder: (context, child) => Theme(
                    data: Theme.of(context).copyWith(
                      colorScheme: const ColorScheme.light(
                        primary: SparTheme.green,
                      ),
                    ),
                    child: child!,
                  ),
                );
                if (date != null) setState(() => _dateNaissance = date);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFE0E0E0)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _dateNaissance != null
                          ? '${_dateNaissance!.day}-${_dateNaissance!.month}-${_dateNaissance!.year}'
                          : '30-11-0001',
                      style: GoogleFonts.manrope(
                          fontSize: 14, color: SparTheme.textDark),
                    ),
                    const Icon(Icons.edit,
                        color: SparTheme.textGrey, size: 18),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: SparTheme.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.save, color: Colors.white),
                label: Text('ENREGISTRER',
                    style: GoogleFonts.manrope(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text,
          style: GoogleFonts.manrope(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: SparTheme.textDark)),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String hint,
    bool enabled = true,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      style: GoogleFonts.manrope(fontSize: 14, color: SparTheme.textDark),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.manrope(color: Colors.grey, fontSize: 13),
        filled: true,
        fillColor: enabled ? Colors.white : const Color(0xFFF5F5F5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: SparTheme.green, width: 1.5),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
      ),
    );
  }
}