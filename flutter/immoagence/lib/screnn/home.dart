import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/biens.dart';
import '../service/authusers.dart';
import '../service/biens.dart';

const kNavy = Color(0xFF1A3C5E);
const kGold = Color(0xFFD4A843);
const kCream = Color(0xFFF8F5F0);
const kDark = Color(0xFF1C1C1E);
const kGrey = Color(0xFF8A8A8E);
const kLightGrey = Color(0xFFE5E5EA);

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AuthUserService authService = AuthUserService();
  final BienService bienService = BienService();

  String _search = '';
  String _selectedType = 'Tous';

  final List<String> _types = ['Tous', 'Villa', 'Appartement', 'Studio'];

  List<Bien> _filterBiens(List<Bien> biens) {
    return biens.where((b) {
      final matchType = _selectedType == 'Tous' ||
          b.type.toLowerCase() == _selectedType.toLowerCase();
      final matchSearch = _search.isEmpty ||
          b.titre.toLowerCase().contains(_search.toLowerCase());
      return matchType && matchSearch;
    }).toList();
  }

  Future<void> _logout() async {
    await authService.logout();
    if (mounted) context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kCream,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildSearchBar(),
            _buildFilterChips(),
            Expanded(child: _buildBody()),
          ],
        ),
      ),
    );
  }

  // ── HEADER ───────────────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      color: kNavy,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          // Logo
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: kGold,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(
              child: Text(
                'AI',
                style: TextStyle(
                  color: kNavy,
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Titre
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Agence Imo',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Immobilier de prestige',
                style: TextStyle(
                    color: kGold, fontSize: 11, letterSpacing: 1.2),
              ),
            ],
          ),
          const Spacer(),

          // ── Bouton Mes Réservations ──────────────────────────────────────
          Tooltip(
            message: 'Mes réservations',
            child: InkWell(
              onTap: () => context.push('/mes-reservations'),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: kGold.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: kGold.withOpacity(0.5)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.bookmark_rounded, color: kGold, size: 18),
                    SizedBox(width: 6),
                    Text(
                      'Réservations',
                      style: TextStyle(
                        color: kGold,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),

          // ── Bouton Déconnexion ───────────────────────────────────────────
          OutlinedButton.icon(
            onPressed: _logout,
            icon: const Icon(Icons.logout_rounded, size: 16, color: Colors.white),
            label: const Text(
              'Déconnexion',
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.white38),
              padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
            ),
          ),
        ],
      ),
    );
  }

  // ── BARRE DE RECHERCHE ───────────────────────────────────────────────────────
  Widget _buildSearchBar() {
    return Container(
      color: kNavy,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: TextField(
          onChanged: (v) => setState(() => _search = v),
          decoration: InputDecoration(
            hintText: 'Rechercher un bien…',
            hintStyle: const TextStyle(color: kGrey, fontSize: 14),
            prefixIcon: const Icon(Icons.search_rounded, color: kNavy),
            border: InputBorder.none,
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            suffixIcon: _search.isNotEmpty
                ? IconButton(
              icon: const Icon(Icons.close, color: kGrey, size: 18),
              onPressed: () => setState(() => _search = ''),
            )
                : null,
          ),
        ),
      ),
    );
  }

  // ── FILTRES ──────────────────────────────────────────────────────────────────
  Widget _buildFilterChips() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: _types.map((type) {
          final isActive = _selectedType == type;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => setState(() => _selectedType = type),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding:
                const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                decoration: BoxDecoration(
                  color: isActive ? kNavy : kCream,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isActive ? kNavy : kLightGrey,
                    width: 1.5,
                  ),
                ),
                child: Text(
                  type,
                  style: TextStyle(
                    color: isActive ? Colors.white : kDark,
                    fontSize: 13,
                    fontWeight:
                    isActive ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ── BODY ─────────────────────────────────────────────────────────────────────
  Widget _buildBody() {
    return FutureBuilder<List<Bien>>(
      future: bienService.getBiens(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: kNavy),
          );
        }
        if (snapshot.hasError) {
          return Center(child: Text(snapshot.error.toString()));
        }

        final filtered = _filterBiens(snapshot.data!);

        if (filtered.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search_off_rounded, size: 60, color: kLightGrey),
                SizedBox(height: 12),
                Text('Aucun bien trouvé',
                    style: TextStyle(color: kGrey, fontSize: 16)),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: filtered.length,
          itemBuilder: (context, index) =>
              _BienCard(bien: filtered[index]),
        );
      },
    );
  }
}

// ── CARTE BIEN ────────────────────────────────────────────────────────────────
class _BienCard extends StatelessWidget {
  final Bien bien;
  const _BienCard({required this.bien});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image + badge type
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                const BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.network(
                  bien.image,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 200,
                    color: kLightGrey,
                    child: const Icon(Icons.home_outlined,
                        size: 60, color: kGrey),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: kGold,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    bien.type,
                    style: const TextStyle(
                      color: kNavy,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Contenu
          Padding(
            padding: const EdgeInsets.all(16),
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
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${bien.prix} FCFA',
                          style: const TextStyle(
                            color: kNavy,
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const Text('/mois',
                            style: TextStyle(color: kGrey, fontSize: 11)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                Text(
                  bien.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      color: Color(0xFF555555), fontSize: 13, height: 1.5),
                ),
                const SizedBox(height: 10),

                // Statut
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: bien.statut.toLowerCase() == 'disponible'
                        ? Colors.green.withOpacity(0.1)
                        : Colors.orange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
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
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // Bouton Voir plus
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => context.push('/bien/${bien.id}'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kNavy,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      elevation: 0,
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Voir plus',
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w600)),
                        SizedBox(width: 6),
                        Icon(Icons.arrow_forward_rounded, size: 16),
                      ],
                    ),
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