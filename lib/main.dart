import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:url_launcher/url_launcher.dart';

// --- VOS IMPORTS ---
// Assurez-vous que ces fichiers existent bien dans votre dossier lib/
import 'package:university/FilierePage.dart';
import 'package:university/InscriptionPage.dart';
import 'package:university/AgendaPage.dart';
import 'package:university/utsLocalisation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('fr_FR', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UTS University',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('fr', 'FR'),
        Locale('en', 'US'),
      ],
      locale: const Locale('fr', 'FR'),
      home: const UniversityHomePage(),
    );
  }
}

class UniversityHomePage extends StatelessWidget {
  const UniversityHomePage({super.key});

  // --- FONCTIONS D'ACTION ---

  Future<void> _makePhoneCall() async {
    final Uri launchUri = Uri(scheme: 'tel', path: '+22625369960');
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFF004D21)),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/Logo_uts.png', height: 70,
                        errorBuilder: (c, e, s) => const Icon(Icons.school, size: 50, color: Colors.white)),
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
                  _buildDrawerItem(context, Icons.home, "Accueil", () => Navigator.pop(context)),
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
                  _buildDrawerItem(context, Icons.location_on, "Campus (Localisation)", () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const CampusPage()));
                  }),
                  const Divider(),
                  _buildDrawerItem(context, Icons.phone, "Appeler l'UTS", _makePhoneCall),
                ],
              ),
            ),
          ],
        ),
      ),

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(110.0),
        child: SafeArea(
          child: Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset('assets/images/Logo_uts.png', height: 80,
                    errorBuilder: (c,e,s) => const Icon(Icons.account_balance, size: 50, color: Color(0xFF004D21))),
                Builder(
                  builder: (context) => IconButton(
                    icon: const Icon(Icons.menu, color: Colors.black87, size: 30),
                    onPressed: () => Scaffold.of(context).openDrawer(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      body: Stack(
        children: [
          Positioned.fill(child: Image.asset("assets/images/salle1.jpg", fit: BoxFit.cover,
              errorBuilder: (c,e,s) => Container(color: Colors.indigo))),
          Positioned.fill(child: Container(color: Colors.black.withOpacity(0.5))),

          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Text(
                      "BIENVENUE À L'UNIVERSITÉ THOMAS SANKARA\n\"Oser Inventer l'Avenir\"",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // --- SECTION ACTUALITÉS ---
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    "DERNIÈRES ACTUALITÉS",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 10),
                _buildNewsItem(
                    "Double Certificat en Droit du Numérique : Le 16 mars 2026, la première promotion composée de 22 impétrants a reçu ses parchemins. Ce programme est le fruit d'un partenariat entre l'UTS et l'Université de Namur en Belgique."),
                _buildNewsItem(
                    "Formation sur les ODD : Le 14 février 2026, une trentaine d'étudiants formés aux Objectifs de Développement Durable (ODD) et à la résilience alimentaire (Projet NEEMA) ont reçu leurs attestations."),

                const SizedBox(height: 40),

                // --- SECTION FOOTER ---
                Container(
                  color: const Color(0xFF004D21),
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset('assets/images/Logo_uts.png', height: 60, color: Colors.orange,
                            errorBuilder: (c,e,s) => const Icon(Icons.school, color: Colors.orange, size: 40)),
                        const SizedBox(height: 15),
                        _buildFooterLink(Icons.email, "contact@uts.bf", "mailto:contact@uts.bf"),
                        _buildFooterLink(Icons.phone, "(+226) 25 36 99 60", "tel:+22625369960"),

                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            _buildSocialButton(Icons.facebook, "https://www.facebook.com/UnivThomasSankara"),
                            _buildSocialButton(Icons.language, "https://www.uts.bf"),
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
                          child: Text("© 2026 Université Thomas Sankara",
                              style: TextStyle(color: Colors.deepOrange, fontSize: 12)),
                        ),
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

  // --- FONCTIONS HELPER ---

  Widget _buildDrawerItem(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFC60814)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      onTap: onTap,
    );
  }

  Widget _buildNewsItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 14),
        ),
      ),
    );
  }

  Widget _buildFooterLink(IconData icon, String text, String url) {
    return InkWell(
      onTap: () async {
        final Uri uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) await launchUrl(uri);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(icon, color: Colors.orange, size: 18),
            const SizedBox(width: 10),
            Text(text, style: const TextStyle(color: Colors.white, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _buildSimpleLink(String label, String url) {
    return InkWell(
      onTap: () async {
        final Uri uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Text(label, style: const TextStyle(color: Colors.lightBlueAccent, decoration: TextDecoration.underline)),
      ),
    );
  }

  Widget _buildSocialButton(IconData icon, String url) {
    return InkWell(
      onTap: () async {
        final Uri uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      },
      child: Container(
        margin: const EdgeInsets.only(right: 12, top: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white24, width: 1),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}