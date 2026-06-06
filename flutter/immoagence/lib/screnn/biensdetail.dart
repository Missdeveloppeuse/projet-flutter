import 'package:flutter/material.dart';
import '../models/biens.dart';
import '../service/biens.dart';
import 'demande_sheet.dart'; // adapte le chemin selon ton projet

const kNavy = Color(0xFF1A3C5E);
const kGold = Color(0xFFD4A843);
const kCream = Color(0xFFF8F5F0);
const kDark = Color(0xFF1C1C1E);
const kGrey = Color(0xFF8A8A8E);
const kLightGrey = Color(0xFFE5E5EA);

class BienDetailPage extends StatelessWidget {
  final String bienId;

  const BienDetailPage({super.key, required this.bienId});

  @override
  Widget build(BuildContext context) {
    final BienService bienService = BienService();

    return FutureBuilder<Bien>(
      future: bienService.getBienById(bienId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: kCream,
            body: Center(child: CircularProgressIndicator(color: kNavy)),
          );
        }
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text(snapshot.error.toString())),
          );
        }

        final bien = snapshot.data!;
        return _BienDetailView(bien: bien);
      },
    );
  }
}

class _BienDetailView extends StatelessWidget {
  final Bien bien;
  const _BienDetailView({required this.bien});

  void _openSheet(BuildContext context, String type) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => DemandeSheet(bien: bien, type: type),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kCream,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              _buildSliverAppBar(context),
              SliverToBoxAdapter(child: _buildContent(context)),
            ],
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildActionButtons(context),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 320,
      pinned: true,
      backgroundColor: kNavy,
      leading: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black38,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 22),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              bien.image,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: kLightGrey,
                child: const Icon(Icons.home_outlined, size: 80, color: kGrey),
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black54],
                  stops: [0.5, 1.0],
                ),
              ),
            ),
            Positioned(
              bottom: 16,
              left: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: kGold,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  bien.type,
                  style: const TextStyle(
                    color: kNavy,
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 120), // 120 pour laisser place aux 3 boutons
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  bien.titre,
                  style: const TextStyle(
                    color: kDark,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${bien.prix} FCFA',
                    style: const TextStyle(
                      color: kNavy,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Text('/ mois', style: TextStyle(color: kGrey, fontSize: 12)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: bien.statut.toLowerCase() == 'disponible'
                  ? Colors.green.withOpacity(0.1)
                  : Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: bien.statut.toLowerCase() == 'disponible'
                    ? Colors.green
                    : Colors.orange,
              ),
            ),
            child: Text(
              bien.statut,
              style: TextStyle(
                color: bien.statut.toLowerCase() == 'disponible'
                    ? Colors.green
                    : Colors.orange,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
          const SizedBox(height: 24),

          _SectionTitle(title: 'Description'),
          const SizedBox(height: 10),
          Text(
            bien.description,
            style: const TextStyle(color: Color(0xFF444444), fontSize: 14, height: 1.7),
          ),
          const SizedBox(height: 24),

          _SectionTitle(title: 'Informations'),
          const SizedBox(height: 12),
          _InfoRow(icon: Icons.home_work_outlined, label: 'Type', value: bien.type),
          _InfoRow(icon: Icons.euro_rounded, label: 'Loyer mensuel', value: '${bien.prix} FCFA'),
          _InfoRow(icon: Icons.info_outline, label: 'Statut', value: bien.statut),
          _InfoRow(icon: Icons.calendar_today_outlined, label: 'Disponibilité', value: 'Immédiate'),
        ],
      ),
    );
  }

  /// ── 3 BOUTONS : VISITE | LOCATION | ACHAT ────────────────────────────────
  Widget _buildActionButtons(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      decoration: const BoxDecoration(
        color: kCream,
        border: Border(top: BorderSide(color: kLightGrey)),
      ),
      child: Row(
        children: [
          // Bouton Visite
          Expanded(
            child: _ActionButton(
              label: 'Visite',
              icon: Icons.calendar_month_rounded,
              backgroundColor: kNavy,
              foregroundColor: Colors.white,
              onTap: () => _openSheet(context, 'visite'),
            ),
          ),
          const SizedBox(width: 8),

          // Bouton Location
          Expanded(
            child: _ActionButton(
              label: 'Location',
              icon: Icons.home_rounded,
              backgroundColor: const Color(0xFF2E7D32),
              foregroundColor: Colors.white,
              onTap: () => _openSheet(context, 'location'),
            ),
          ),
          const SizedBox(width: 8),

          // Bouton Achat
          Expanded(
            child: _ActionButton(
              label: 'Achat',
              icon: Icons.handshake_rounded,
              backgroundColor: kGold,
              foregroundColor: kNavy,
              onTap: () => _openSheet(context, 'achat'),
            ),
          ),
        ],
      ),
    );
  }
}

// ── BOUTON ACTION RÉUTILISABLE ────────────────────────────────────────────────
class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color foregroundColor;
  final VoidCallback onTap;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        padding: const EdgeInsets.symmetric(vertical: 13),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

// ── WIDGETS HELPER ────────────────────────────────────────────────────────────
class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 4, height: 20, color: kGold, margin: const EdgeInsets.only(right: 10)),
        Text(title,
            style: const TextStyle(color: kDark, fontSize: 17, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: kGold),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(color: kGrey, fontSize: 13)),
          const Spacer(),
          Text(value,
              style: const TextStyle(color: kDark, fontSize: 13, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}