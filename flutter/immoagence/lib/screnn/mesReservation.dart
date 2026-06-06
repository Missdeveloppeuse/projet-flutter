import 'package:flutter/material.dart';
import '../service/visite_service.dart';
import '../service/location_service.dart';
import '../service/achat_service.dart';
import '../models/visite.dart';
import '../models/location.dart';
import '../models/achat.dart';

const kNavy = Color(0xFF1A3C5E);
const kGold = Color(0xFFD4A843);
const kCream = Color(0xFFF8F5F0);
const kDark = Color(0xFF1C1C1E);
const kGrey = Color(0xFF8A8A8E);
const kLightGrey = Color(0xFFE5E5EA);

class MesReservationsPage extends StatefulWidget {
  const MesReservationsPage({super.key});

  @override
  State<MesReservationsPage> createState() => _MesReservationsPageState();
}

class _MesReservationsPageState extends State<MesReservationsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kCream,
      appBar: AppBar(
        backgroundColor: kNavy,
        foregroundColor: Colors.white,
        title: const Text(
          'Mes Réservations',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: kGold,
          labelColor: kGold,
          unselectedLabelColor: Colors.white60,
          tabs: const [
            Tab(icon: Icon(Icons.calendar_month_rounded), text: 'Visites'),
            Tab(icon: Icon(Icons.home_rounded), text: 'Locations'),
            Tab(icon: Icon(Icons.handshake_rounded), text: 'Achats'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _VisitesList(),
          _LocationsList(),
          _AchatsList(),
        ],
      ),
    );
  }
}

// ── LISTE VISITES ─────────────────────────────────────────────────────────────
class _VisitesList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Visite>>(
      future: VisiteService().getVisites(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: kNavy));
        }
        if (snapshot.hasError) {
          return _ErrorWidget(message: snapshot.error.toString());
        }
        final list = snapshot.data!;
        if (list.isEmpty) return const _EmptyWidget(label: 'visite');
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: list.length,
          itemBuilder: (_, i) => _ReservationCard(
            icon: Icons.calendar_month_rounded,
            color: kNavy,
            type: 'Visite',
            nom: list[i].nom,
            prenom: list[i].prenom,
            telephone: list[i].telephone,
            bienId: list[i].bienId,
          ),
        );
      },
    );
  }
}

// ── LISTE LOCATIONS ───────────────────────────────────────────────────────────
class _LocationsList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<LocationModel>>(
      future: LocationService().getLocations(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: kNavy));
        }
        if (snapshot.hasError) {
          return _ErrorWidget(message: snapshot.error.toString());
        }
        final list = snapshot.data!;
        if (list.isEmpty) return const _EmptyWidget(label: 'location');
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: list.length,
          itemBuilder: (_, i) => _ReservationCard(
            icon: Icons.home_rounded,
            color: const Color(0xFF2E7D32),
            type: 'Location',
            nom: list[i].nom,
            prenom: list[i].prenom,
            telephone: list[i].telephone,
            bienId: list[i].bienId,
          ),
        );
      },
    );
  }
}

// ── LISTE ACHATS ──────────────────────────────────────────────────────────────
class _AchatsList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Achat>>(
      future: AchatService().getAchats(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: kNavy));
        }
        if (snapshot.hasError) {
          return _ErrorWidget(message: snapshot.error.toString());
        }
        final list = snapshot.data!;
        if (list.isEmpty) return const _EmptyWidget(label: 'achat');
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: list.length,
          itemBuilder: (_, i) => _ReservationCard(
            icon: Icons.handshake_rounded,
            color: kGold,
            type: 'Achat',
            nom: list[i].nom,
            prenom: list[i].prenom,
            telephone: list[i].telephone,
            bienId: list[i].bienId,
          ),
        );
      },
    );
  }
}

// ── CARTE RÉSERVATION ─────────────────────────────────────────────────────────
class _ReservationCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String type;
  final String nom;
  final String prenom;
  final String telephone;
  final int bienId;

  const _ReservationCard({
    required this.icon,
    required this.color,
    required this.type,
    required this.nom,
    required this.prenom,
    required this.telephone,
    required this.bienId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        leading: Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
        title: Text(
          '$prenom $nom',
          style: const TextStyle(
            color: kDark,
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.phone_outlined, size: 13, color: kGrey),
                const SizedBox(width: 4),
                Text(telephone,
                    style: const TextStyle(color: kGrey, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                const Icon(Icons.home_work_outlined, size: 13, color: kGrey),
                const SizedBox(width: 4),
                Text('Bien #$bienId',
                    style: const TextStyle(color: kGrey, fontSize: 12)),
              ],
            ),
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Text(
            type,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

// ── WIDGETS UTILITAIRES ───────────────────────────────────────────────────────
class _EmptyWidget extends StatelessWidget {
  final String label;
  const _EmptyWidget({required this.label});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.inbox_rounded, size: 64, color: kLightGrey),
          const SizedBox(height: 12),
          Text(
            'Aucune $label pour l\'instant',
            style: const TextStyle(color: kGrey, fontSize: 15),
          ),
        ],
      ),
    );
  }
}

class _ErrorWidget extends StatelessWidget {
  final String message;
  const _ErrorWidget({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(message,
            style: const TextStyle(color: Colors.red, fontSize: 13)),
      ),
    );
  }
}