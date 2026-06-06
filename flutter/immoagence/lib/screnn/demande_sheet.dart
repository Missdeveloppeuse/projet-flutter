import 'package:flutter/material.dart';
import '../models/biens.dart';
import '../service/achat_service.dart';
import '../service/location_service.dart';
import '../service/visite_service.dart';

const kNavy = Color(0xFF1A3C5E);
const kGold = Color(0xFFD4A843);
const kCream = Color(0xFFF8F5F0);
const kDark = Color(0xFF1C1C1E);
const kGrey = Color(0xFF8A8A8E);
const kLightGrey = Color(0xFFE5E5EA);

class DemandeSheet extends StatefulWidget {
  final Bien bien;
  final String type; // 'visite' | 'location' | 'achat'

  const DemandeSheet({super.key, required this.bien, required this.type});

  @override
  State<DemandeSheet> createState() => _DemandeSheetState();
}

class _DemandeSheetState extends State<DemandeSheet> {
  final _nomCtrl = TextEditingController();
  final _prenomCtrl = TextEditingController();
  final _telCtrl = TextEditingController();
  bool _loading = false;
  String? _error;

  Color get _color {
    switch (widget.type) {
      case 'location': return const Color(0xFF2E7D32);
      case 'achat': return kGold;
      default: return kNavy;
    }
  }

  String get _titre {
    switch (widget.type) {
      case 'location': return 'Demande de location';
      case 'achat': return 'Demande d\'achat';
      default: return 'Demande de visite';
    }
  }

  IconData get _icon {
    switch (widget.type) {
      case 'location': return Icons.home_rounded;
      case 'achat': return Icons.handshake_rounded;
      default: return Icons.calendar_month_rounded;
    }
  }

  Future<void> _submit() async {
    if (_nomCtrl.text.isEmpty ||
        _prenomCtrl.text.isEmpty ||
        _telCtrl.text.isEmpty) {
      setState(() => _error = 'Veuillez remplir tous les champs');
      return;
    }

    setState(() { _loading = true; _error = null; });

    try {
      switch (widget.type) {
        case 'location':
          await LocationService().createLocation(
            nom: _nomCtrl.text,
            prenom: _prenomCtrl.text,
            telephone: _telCtrl.text,
            bienId: widget.bien.id,
          );
          break;
        case 'achat':
          await AchatService().createAchat(
            nom: _nomCtrl.text,
            prenom: _prenomCtrl.text,
            telephone: _telCtrl.text,
            bienId: widget.bien.id,
          );
          break;
        default:
          await VisiteService().createVisite(
            nom: _nomCtrl.text,
            prenom: _prenomCtrl.text,
            telephone: _telCtrl.text,
            bienId: widget.bien.id,
          );
      }

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ $_titre envoyée avec succès !'),
            backgroundColor: kNavy,
          ),
        );
      }
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle
            Center(
              child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: kLightGrey,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Titre
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(_icon, color: _color, size: 20),
                ),
                const SizedBox(width: 10),
                Text(
                  _titre,
                  style: const TextStyle(
                    color: kDark,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              widget.bien.titre,
              style: const TextStyle(color: kGrey, fontSize: 13),
            ),
            const SizedBox(height: 20),

            // Champs
            _buildField(_nomCtrl, 'Nom', Icons.person_outline),
            const SizedBox(height: 12),
            _buildField(_prenomCtrl, 'Prénom', Icons.person_outline),
            const SizedBox(height: 12),
            _buildField(
              _telCtrl, 'Téléphone', Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),

            // Erreur
            if (_error != null) ...[
              const SizedBox(height: 10),
              Text(_error!,
                  style: const TextStyle(color: Colors.red, fontSize: 12)),
            ],

            const SizedBox(height: 20),

            // Bouton submit
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _loading ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _color,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: _loading
                    ? const SizedBox(
                  width: 20, height: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white, strokeWidth: 2,
                  ),
                )
                    : Text(
                  'Confirmer la $_titre'.toLowerCase(),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildField(
      TextEditingController ctrl,
      String label,
      IconData icon, {
        TextInputType keyboardType = TextInputType.text,
      }) {
    return Container(
      decoration: BoxDecoration(
        color: kCream,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: kLightGrey),
      ),
      child: TextField(
        controller: ctrl,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: kGrey, fontSize: 13),
          prefixIcon: Icon(icon, color: kNavy, size: 18),
          border: InputBorder.none,
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }
}