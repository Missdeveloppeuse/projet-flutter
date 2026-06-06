import 'package:flutter/material.dart';

void main() {
  runApp(const AgenceImoApp());
}

class AgenceImoApp extends StatelessWidget {
  const AgenceImoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agence Imo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A3C5E),
          primary: const Color(0xFF1A3C5E),
          secondary: const Color(0xFFD4A843),
        ),
        fontFamily: 'Georgia',
        useMaterial3: true,
      ),
      home: const ListingsPage(),
    );
  }
}

// ─── DATA MODEL ────────────────────────────────────────────────────────────────

enum PropertyType { tous, villa, appartement, studio }

class Property {
  final String id;
  final String title;
  final String description;
  final String type;
  final double price;
  final String location;
  final int rooms;
  final double surface;
  final String imageUrl;
  final List<String> amenities;

  const Property({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.price,
    required this.location,
    required this.rooms,
    required this.surface,
    required this.imageUrl,
    required this.amenities,
  });
}

final List<Property> kProperties = [
  Property(
    id: '1',
    title: 'Villa Les Acacias',
    description:
    'Magnifique villa avec piscine et jardin arboré, idéale pour une famille. Lumineuse et spacieuse avec vue panoramique.',
    type: 'Villa',
    price: 450000,
    location: 'Almadies, Dakar',
    rooms: 5,
    surface: 320,
    imageUrl: 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
    amenities: ['Piscine', 'Jardin', 'Garage', 'Gardien', 'Climatisation'],
  ),
  Property(
    id: '2',
    title: 'Appartement Vue Mer',
    description:
    'Superbe appartement en étage avec balcon et vue imprenable sur l\'océan. Résidence sécurisée avec ascenseur.',
    type: 'Appartement',
    price: 185000,
    location: 'Plateau, Dakar',
    rooms: 3,
    surface: 110,
    imageUrl: 'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800',
    amenities: ['Balcon', 'Vue mer', 'Ascenseur', 'Parking', 'Sécurité 24h'],
  ),
  Property(
    id: '3',
    title: 'Studio Moderne Centre',
    description:
    'Studio entièrement rénové au cœur de la ville, proche de toutes commodités. Idéal pour jeune professionnel.',
    type: 'Studio',
    price: 55000,
    location: 'Médina, Dakar',
    rooms: 1,
    surface: 38,
    imageUrl: 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
    amenities: ['Meublé', 'Wifi inclus', 'Cuisine équipée'],
  ),
  Property(
    id: '4',
    title: 'Villa Prestige Ngor',
    description:
    'Villa d\'exception face à la mer avec architecture contemporaine. Finitions haut de gamme, domotique intégrée.',
    type: 'Villa',
    price: 850000,
    location: 'Ngor, Dakar',
    rooms: 7,
    surface: 520,
    imageUrl: 'https://images.unsplash.com/photo-1613977257363-707ba9348227?w=800',
    amenities: ['Piscine', 'Vue mer', 'Domotique', 'Double garage', 'Salle de sport'],
  ),
  Property(
    id: '5',
    title: 'Appartement Mermoz',
    description:
    'Bel appartement dans un quartier résidentiel calme. Bien entretenu avec belle luminosité naturelle.',
    type: 'Appartement',
    price: 120000,
    location: 'Mermoz, Dakar',
    rooms: 4,
    surface: 145,
    imageUrl: 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800',
    amenities: ['Terrasse', 'Parking', 'Interphone', 'Climatisation'],
  ),
  Property(
    id: '6',
    title: 'Studio Chic Fann',
    description:
    'Petit studio design avec toutes les commodités. Parfait pour une location courte ou longue durée.',
    type: 'Studio',
    price: 45000,
    location: 'Fann, Dakar',
    rooms: 1,
    surface: 32,
    imageUrl: 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800',
    amenities: ['Meublé', 'Sécurité', 'Proche transports'],
  ),
];

// ─── COLOURS & CONSTANTS ───────────────────────────────────────────────────────

const kNavy = Color(0xFF1A3C5E);
const kGold = Color(0xFFD4A843);
const kCream = Color(0xFFF8F5F0);
const kDark = Color(0xFF1C1C1E);
const kGrey = Color(0xFF8A8A8E);
const kLightGrey = Color(0xFFE5E5EA);

// ─── PAGE 1 : LISTE DES BIENS ──────────────────────────────────────────────────

class ListingsPage extends StatefulWidget {
  const ListingsPage({super.key});

  @override
  State<ListingsPage> createState() => _ListingsPageState();
}

class _ListingsPageState extends State<ListingsPage> {
  PropertyType _selected = PropertyType.tous;
  String _search = '';

  List<Property> get _filtered {
    return kProperties.where((p) {
      final matchFilter = _selected == PropertyType.tous ||
          p.type.toLowerCase() == _selected.name.toLowerCase();
      final matchSearch = _search.isEmpty ||
          p.title.toLowerCase().contains(_search.toLowerCase()) ||
          p.location.toLowerCase().contains(_search.toLowerCase());
      return matchFilter && matchSearch;
    }).toList();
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
            Expanded(child: _buildList()),
          ],
        ),
      ),
    );
  }

  // ── HEADER ──────────────────────────────────────────────────────────────────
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
          // Nom
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Agence Imo',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.3,
                ),
              ),
              Text(
                'Immobilier de prestige',
                style: TextStyle(
                  color: kGold,
                  fontSize: 11,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const Spacer(),
          // Bouton déconnexion
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.logout_rounded, size: 16, color: Colors.white),
            label: const Text(
              'Déconnexion',
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.white38),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
            ),
          ),
        ],
      ),
    );
  }

  // ── SEARCH BAR ───────────────────────────────────────────────────────────────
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
                offset: const Offset(0, 2))
          ],
        ),
        child: TextField(
          onChanged: (v) => setState(() => _search = v),
          decoration: InputDecoration(
            hintText: 'Rechercher un bien, un quartier…',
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

  // ── FILTER CHIPS ─────────────────────────────────────────────────────────────
  Widget _buildFilterChips() {
    final filters = [
      (PropertyType.tous, 'Tous'),
      (PropertyType.villa, 'Villa'),
      (PropertyType.appartement, 'Appartement'),
      (PropertyType.studio, 'Studio'),
    ];

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: filters.map((f) {
          final isActive = _selected == f.$1;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => setState(() => _selected = f.$1),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding:
                const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                decoration: BoxDecoration(
                  color: isActive ? kNavy : kCream,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: isActive ? kNavy : kLightGrey, width: 1.5),
                ),
                child: Text(
                  f.$2,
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

  // ── LISTE DES BIENS ──────────────────────────────────────────────────────────
  Widget _buildList() {
    final items = _filtered;
    if (items.isEmpty) {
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
      itemCount: items.length,
      itemBuilder: (ctx, i) => _PropertyCard(property: items[i]),
    );
  }
}

// ── PROPERTY CARD ─────────────────────────────────────────────────────────────

class _PropertyCard extends StatelessWidget {
  final Property property;
  const _PropertyCard({required this.property});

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
              offset: const Offset(0, 4))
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
                  property.imageUrl,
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
              // Badge type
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
                    property.type,
                    style: const TextStyle(
                      color: kNavy,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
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
                // Titre + prix
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        property.title,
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
                          '${_formatPrice(property.price)} FCFA',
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
                const SizedBox(height: 6),
                // Localisation
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        size: 14, color: kGold),
                    const SizedBox(width: 4),
                    Text(property.location,
                        style:
                        const TextStyle(color: kGrey, fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 10),
                // Description
                Text(
                  property.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      color: Color(0xFF555555),
                      fontSize: 13,
                      height: 1.5),
                ),
                const SizedBox(height: 12),
                // Caractéristiques
                Row(
                  children: [
                    _InfoChip(
                        icon: Icons.bed_outlined,
                        label: '${property.rooms} pièces'),
                    const SizedBox(width: 12),
                    _InfoChip(
                        icon: Icons.straighten_outlined,
                        label: '${property.surface.toInt()} m²'),
                  ],
                ),
                const SizedBox(height: 14),
                // Bouton Voir plus
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              PropertyDetailPage(property: property),
                        ),
                      );
                    },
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

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: kCream,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: kLightGrey),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: kNavy),
          const SizedBox(width: 5),
          Text(label,
              style: const TextStyle(
                  color: kDark, fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

// ─── PAGE 2 : DÉTAIL DU BIEN ───────────────────────────────────────────────────

class PropertyDetailPage extends StatelessWidget {
  final Property property;
  const PropertyDetailPage({super.key, required this.property});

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
          // Bouton Réserver fixé en bas
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildReserveButton(context),
          ),
        ],
      ),
    );
  }

  // ── SLIVER APP BAR AVEC IMAGE ─────────────────────────────────────────────
  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 320,
      pinned: true,
      backgroundColor: kNavy,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black38,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.arrow_back_rounded,
              color: Colors.white, size: 22),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              property.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: kLightGrey,
                child: const Icon(Icons.home_outlined,
                    size: 80, color: kGrey),
              ),
            ),
            // Gradient overlay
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
            // Badge type en bas de l'image
            Positioned(
              bottom: 16,
              left: 16,
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: kGold,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  property.type,
                  style: const TextStyle(
                    color: kNavy,
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── CONTENU PRINCIPAL ──────────────────────────────────────────────────────
  Widget _buildContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Titre + prix
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  property.title,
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
                    _formatPrice(property.price),
                    style: const TextStyle(
                      color: kNavy,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Text('FCFA / mois',
                      style: TextStyle(color: kGrey, fontSize: 12)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Localisation
          Row(
            children: [
              const Icon(Icons.location_on_rounded, size: 16, color: kGold),
              const SizedBox(width: 5),
              Text(
                property.location,
                style: const TextStyle(
                    color: kGrey, fontSize: 14, fontWeight: FontWeight.w500),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Stats rapides
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2))
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem(
                    icon: Icons.bed_outlined,
                    value: '${property.rooms}',
                    label: 'Pièces'),
                _divider(),
                _StatItem(
                    icon: Icons.straighten_outlined,
                    value: '${property.surface.toInt()} m²',
                    label: 'Surface'),
                _divider(),
                _StatItem(
                    icon: Icons.star_rounded,
                    value: '4.8',
                    label: 'Note'),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Section Description
          _SectionTitle(title: 'Description'),
          const SizedBox(height: 10),
          Text(
            property.description,
            style: const TextStyle(
                color: Color(0xFF444444), fontSize: 14, height: 1.7),
          ),
          const SizedBox(height: 24),

          // Section Équipements
          _SectionTitle(title: 'Équipements & Services'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: property.amenities
                .map((a) => _AmenityBadge(label: a))
                .toList(),
          ),
          const SizedBox(height: 24),

          // Section Infos supplémentaires
          _SectionTitle(title: 'Informations'),
          const SizedBox(height: 12),
          _InfoRow(
              icon: Icons.home_work_outlined,
              label: 'Type',
              value: property.type),
          _InfoRow(
              icon: Icons.location_city_outlined,
              label: 'Quartier',
              value: property.location),
          _InfoRow(
              icon: Icons.euro_rounded,
              label: 'Loyer mensuel',
              value: '${_formatPrice(property.price)} FCFA'),
          _InfoRow(
              icon: Icons.calendar_today_outlined,
              label: 'Disponibilité',
              value: 'Immédiate'),
        ],
      ),
    );
  }

  Widget _divider() => Container(
    width: 1,
    height: 40,
    color: kLightGrey,
  );

  // ── BOUTON RÉSERVER ───────────────────────────────────────────────────────
  Widget _buildReserveButton(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      decoration: const BoxDecoration(
        color: kCream,
        border: Border(top: BorderSide(color: kLightGrey)),
      ),
      child: ElevatedButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (_) => _ReservationSheet(property: property),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: kGold,
          foregroundColor: kNavy,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          elevation: 0,
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.calendar_month_rounded, size: 20),
            SizedBox(width: 8),
            Text(
              'Réserver ce bien',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.3),
            ),
          ],
        ),
      ),
    );
  }
}

// ── WIDGETS HELPER PAGE DÉTAIL ────────────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
            width: 4, height: 20, color: kGold,
            margin: const EdgeInsets.only(right: 10)),
        Text(
          title,
          style: const TextStyle(
              color: kDark, fontSize: 17, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _StatItem(
      {required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: kNavy, size: 22),
        const SizedBox(height: 6),
        Text(value,
            style: const TextStyle(
                color: kDark, fontSize: 15, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: kGrey, fontSize: 11)),
      ],
    );
  }
}

class _AmenityBadge extends StatelessWidget {
  final String label;
  const _AmenityBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: kNavy.withOpacity(0.07),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kNavy.withOpacity(0.15)),
      ),
      child: Text(label,
          style: const TextStyle(
              color: kNavy, fontSize: 12, fontWeight: FontWeight.w600)),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: kGold),
          const SizedBox(width: 10),
          Text(label,
              style: const TextStyle(color: kGrey, fontSize: 13)),
          const Spacer(),
          Text(value,
              style: const TextStyle(
                  color: kDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

// ── MODAL RÉSERVATION ─────────────────────────────────────────────────────────

class _ReservationSheet extends StatelessWidget {
  final Property property;
  const _ReservationSheet({required this.property});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                    color: kLightGrey,
                    borderRadius: BorderRadius.circular(2))),
          ),
          const SizedBox(height: 20),
          const Text(
            'Confirmer la réservation',
            style: TextStyle(
                color: kDark, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            property.title,
            style: const TextStyle(color: kGrey, fontSize: 14),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kCream,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Loyer mensuel',
                    style: TextStyle(color: kGrey, fontSize: 14)),
                Text(
                  '${_formatPrice(property.price)} FCFA',
                  style: const TextStyle(
                      color: kNavy,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('✅ Réservation envoyée avec succès !'),
                    backgroundColor: kNavy,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kNavy,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Confirmer',
                  style:
                  TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

// ─── HELPERS ──────────────────────────────────────────────────────────────────

String _formatPrice(double price) {
  if (price >= 1000000) {
    return '${(price / 1000000).toStringAsFixed(1)}M';
  } else if (price >= 1000) {
    return '${(price / 1000).toStringAsFixed(0)}K';
  }
  return price.toStringAsFixed(0);
}