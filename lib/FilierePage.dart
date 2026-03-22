import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:university/DetailsPage.dart';
import 'package:university/InscriptionPage.dart';
import 'package:university/AgendaPage.dart';
import 'package:university/utsLocalisation.dart';

// --- MODÈLE DE DONNÉES ---
class UFR {
  final String nom;
  final String description;
  final List<String> filieres;
  final String bacRequis;

  UFR({
    required this.nom,
    required this.description,
    required this.filieres,
    required this.bacRequis,
  });
}

class FilierePage extends StatefulWidget {
  const FilierePage({super.key});

  @override
  State<FilierePage> createState() => _FilierePageState();
}

class _FilierePageState extends State<FilierePage> {
  // Liste structurée par UFR
  final List<UFR> listeUFR = [
    UFR(
      nom: "UFR/ST",
      description: "Unité de Formation et de Recherche en Sciences et Technologies.",
      bacRequis: "C, D, E",
      filieres: [
        "Mathématiques",
        "Physique",
        "Chimie",
        "Informatique",
        "LIME LISE",
        "MIME MISE",
        "Hydrogéologie"
      ],
    ),
    UFR(
      nom: "UFR/SEG",
      description: "Unité de Formation et de Recherche en Sciences Économiques et de Gestion.",
      bacRequis: "C, D, G",
      filieres: [
        "Économie monétaire",
        "Économie & Gestion",
        "Macromonétaire"
      ],
    ),
    UFR(
      nom: "UFR/SJP",
      description: "Unité de Formation et de Recherche en Sciences Juridiques et Politiques.",
      bacRequis: "A, C, D",
      filieres: [
        "Droit Public",
        "Droit Privé",
        "Droit International des Affaires"
      ],
    ),
  ];

  Future<void> _makePhoneCall() async {
    final Uri launchUri = Uri(scheme: 'tel', path: '+22625369960');
    if (await canLaunchUrl(launchUri)) await launchUrl(launchUri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Changé en drawer classique (gauche) ou garde endDrawer selon ta préférence
      endDrawer: _buildDrawer(context),
      appBar: AppBar(
        title: const Text("UFR & FILIÈRES UTS", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFC60814),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/filière.jpg",
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) => Container(color: Colors.black),
            ),
          ),
          Positioned.fill(child: Container(color: Colors.black.withOpacity(0.7))),

          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  "CHOISISSEZ VOTRE UNITÉ DE FORMATION",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              ...listeUFR.map((ufr) => _buildUFRCard(context, ufr)).toList(),
              const SizedBox(height: 30),
              _buildFooter(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUFRCard(BuildContext context, UFR ufr) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      color: Colors.white.withOpacity(0.9),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ExpansionTile(
        leading: const Icon(Icons.account_balance, color: Color(0xFF004D21)),
        title: Text(ufr.nom, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Color(0xFFC60814))),
        subtitle: Text("Bac requis: ${ufr.bacRequis}"),
        children: ufr.filieres.map((filiere) => ListTile(
          title: Text(filiere, style: const TextStyle(fontSize: 15)),
          leading: const Icon(Icons.chevron_right, size: 18),
          onTap: () {
            Navigator.push(context, MaterialPageRoute(
                builder: (context) => DetailsPage(
                  titre: filiere,
                  description: ufr.description,
                  bacRequis: ufr.bacRequis,
                )
            ));
          },
        )).toList(),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      color: const Color(0xFF004D21),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset('assets/images/Logo_uts.png', height: 60, color: Colors.orange,
              errorBuilder: (c,e,s) => const Icon(Icons.school, color: Colors.orange)),
          const SizedBox(height: 15),
          _buildFooterLink(Icons.phone, "(+226) 25 36 99 60", "tel:+22625369960"),
          _buildFooterLink(Icons.email, "contact@uts.bf", "mailto:contact@uts.bf"),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              _buildSocialButton(Icons.facebook, "https://www.facebook.com/UnivThomasSankara"),
              _buildSocialButton(Icons.language, "https://twitter.com/Univ_TS"),
              _buildSocialButton(Icons.g_mobiledata, "https://www.uts.bf"),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(color: Colors.white24),
          const Text("LIENS UTILES",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 10),
          _buildSimpleLink("MESRSI", "https://www.mesrsi.gov.bf"),
          _buildSimpleLink("CAMPUSFASO", "https://www.campusfaso.bf"),
          _buildSimpleLink("CAMES", "https://www.lecames.org"),
          _buildSimpleLink("CENOU", "https://www.cenou.bf"),
          const SizedBox(height: 20),
          const Divider(color: Colors.white24),
          const Text("UNIVERSITÉS PUBLIQUES",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 10),
          _buildSimpleLink("UNIVERSITE VIRTUELLE", "https://uv.bf"),
          _buildSimpleLink("UNIVERSITE JOSEPH KI ZERBO", "https://www.ujkz.bf"),
          _buildSimpleLink("UNIVERSITE NAZI BONI", "https://www.unb.bf"),
          const SizedBox(height: 30),
          const Center(
            child: Text("© 2026 Université Thomas Sankara", style: TextStyle(color: Colors.white70, fontSize: 11)),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialButton(IconData icon, String url) {
    return InkWell(
      onTap: () async => await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white24)),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }

  Widget _buildFooterLink(IconData icon, String text, String url) {
    return InkWell(
      onTap: () async => await launchUrl(Uri.parse(url)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            Icon(icon, color: Colors.orange, size: 16),
            const SizedBox(width: 10),
            Text(text, style: const TextStyle(color: Colors.white, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _buildSimpleLink(String label, String url) {
    return InkWell(
      onTap: () async => await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(label, style: const TextStyle(color: Colors.lightBlueAccent, fontSize: 13, decoration: TextDecoration.underline)),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF004D21)),
            child: Center(
              child: Image.asset('assets/images/Logo_uts.png', height: 70,
                  errorBuilder: (c,e,s) => const Icon(Icons.school, color: Colors.white, size: 50)),
            ),
          ),
          // Correction ici : On utilise Expanded pour que la liste prenne le reste de la place
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(context, Icons.home, "Accueil", () {
                  Navigator.pop(context);
                  Navigator.of(context).popUntil((route) => route.isFirst);
                }),
                _buildDrawerItem(context, Icons.school, "Filières", () {
                  Navigator.pop(context); // On ferme juste le menu car on est déjà sur la page
                }),
                _buildDrawerItem(context, Icons.edit_note, "S'inscrire", () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const InscriptionPage()));
                }),
                _buildDrawerItem(context, Icons.calendar_month, "Agenda", () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const AgendaPage()));
                }),
                _buildDrawerItem(context, Icons.location_on, "Campus (Localisation)", () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const CampusPage()));
                }),
                const Divider(),
                _buildDrawerItem(context, Icons.phone, "Appeler l'UTS", () {
                  Navigator.pop(context);
                  _makePhoneCall();
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFC60814)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      onTap: onTap,
    );
  }
}