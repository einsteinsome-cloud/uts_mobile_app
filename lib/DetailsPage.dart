import 'package:flutter/material.dart';
import 'package:university/simulateur_page.dart';
import 'package:url_launcher/url_launcher.dart';
// Imports des autres pages pour la navigation du menu
import 'package:university/FilierePage.dart';
import 'package:university/InscriptionPage.dart';
import 'package:university/AgendaPage.dart';

class DetailsPage extends StatelessWidget {
  final String titre;
  final String description;
  final String bacRequis;

  const DetailsPage({
    super.key,
    required this.titre,
    required this.description,
    required this.bacRequis,
  });

  // Fonction pour l'appel téléphonique requise par le menu
  Future<void> _makePhoneCall() async {
    final Uri launchUri = Uri(scheme: 'tel', path: '+22625369960');
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // endDrawer place le menu à DROITE (les 3 traits apparaîtront automatiquement à droite)
      endDrawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFF004D21)),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/Logo_uts.png',
                        height: 70,
                        errorBuilder: (c, e, s) => const Icon(Icons.school, size: 50, color: Colors.white)
                    ),
                    const SizedBox(height: 10),
                    const Text("MENU UTS",
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildDrawerItem(context, Icons.home, "Accueil", () {
                    Navigator.pop(context);
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  }),
                  _buildDrawerItem(context, Icons.school, "Filières", () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const FilierePage()));
                  }),
                  _buildDrawerItem(context, Icons.edit_note, "S'inscrire", () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const InscriptionPage()));
                  }),
                  _buildDrawerItem(context, Icons.calendar_month, "Agenda", () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const AgendaPage()));
                  }),
                  _buildDrawerItem(context, Icons.location_on, "Campus (Localisation)", () => Navigator.pop(context)),
                  const Divider(),
                  _buildDrawerItem(context, Icons.phone, "Appeler l'UTS", _makePhoneCall),
                ],
              ),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: const Text("DÉTAILS", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: false, // Garde le titre à gauche pour laisser de la place aux icônes à droite
        actions: [

          // FORCE L'ICÔNE DU MENU (LES TROIS TRAITS)
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu), // Les trois tirets
              onPressed: () => Scaffold.of(context).openEndDrawer(), // Ouvre le menu de droite
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: Colors.indigo.shade50,
              child: Text(
                titre.toUpperCase(),
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("DESCRIPTION :", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87)),
                  const SizedBox(height: 10),
                  Text(
                    description,
                    style: const TextStyle(color: Colors.black54, height: 1.6, fontSize: 15),
                  ),
                ],
              ),
            ),
            const Divider(height: 50, thickness: 1, indent: 16, endIndent: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("CONDITIONS D'ACCÈS :", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87)),
                  const SizedBox(height: 15),
                  _buildConditionItem("Baccalauréat requis : $bacRequis"),
                  _buildConditionItem("Moyenne Générale minimale : 10/20"),
                  _buildConditionItem("Sélection sur étude de dossier"),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    elevation: 3,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SimulateurPage()),
                    );
                  },
                  child: const Text("VÉRIFIER MON ÉLIGIBILITÉ", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // --- WIDGETS DE CONSTRUCTION ---

  Widget _buildConditionItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle_outline, size: 20, color: Colors.indigo),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15, color: Colors.black87))),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFC60814)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      onTap: onTap,
    );
  }
}