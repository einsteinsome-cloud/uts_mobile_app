import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:university/FilierePage.dart';
import 'package:university/InscriptionPage.dart';
import 'package:university/AgendaPage.dart';

class CampusPage extends StatelessWidget {
  const CampusPage({super.key});

  // Coordonnées GPS de l'UTS (Saaba)
  final LatLng utsLocation = const LatLng(12.3705, -1.3915);

  Future<void> _makePhoneCall() async {
    final Uri launchUri = Uri(scheme: 'tel', path: '+22625369960');
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  // CORRECTION : URL de navigation Google Maps
  Future<void> _ouvrirItineraire() async {
    final String googleMapsUrl = "https://www.google.com/maps/search/?api=1&query=${utsLocation.latitude},${utsLocation.longitude}";
    final Uri url = Uri.parse(googleMapsUrl);

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      // Alternative si le lien HTTPS échoue (format geo)
      final Uri geoUri = Uri.parse("geo:${utsLocation.latitude},${utsLocation.longitude}");
      if (await canLaunchUrl(geoUri)) {
        await launchUrl(geoUri);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        title: const Text("LOCALISATION UTS", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF004D21),
        foregroundColor: Colors.white,
        actions: [
          // AJOUT : Bouton pour ouvrir le menu
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView( // Ajouté pour permettre de voir le footer
        child: Column(
          children: [
            // LA CARTE (doit avoir une hauteur fixe dans un SingleChildScrollView)
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.6,
              child: FlutterMap(
                options: MapOptions(
                  initialCenter: utsLocation,
                  initialZoom: 14.0,
                ),
                children: [
                  TileLayer(
                    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.university.app',
                  ),
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: utsLocation,
                        width: 60,
                        height: 60,
                        child: const Icon(Icons.location_on, color: Colors.red, size: 45),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // PANNEAU D'INFORMATION
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
              ),
              child: Column(
                children: [
                  const Row(
                    children: [
                      Icon(Icons.school, color: Color(0xFF004D21)),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Campus de Saaba", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            Text("Province du Kadiogo, Burkina Faso", style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _ouvrirItineraire,
                      icon: const Icon(Icons.directions, color: Colors.white),
                      label: const Text("ITINÉRAIRE (GOOGLE MAPS)", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFC60814),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            _buildFooter(), // FOOTER
          ],
        ),
      ),
    );
  }

  // --- CORRECTION : AJOUT DES MÉTHODES MANQUANTES ---

  Widget _buildFooter() {
    return Container(
      color: const Color(0xFF004D21),
      padding: const EdgeInsets.all(20),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset('assets/images/Logo_uts.png', height: 50, errorBuilder: (c,e,s) => const Icon(Icons.school, color: Colors.white)),
          const SizedBox(height: 15),
          _buildFooterLink(Icons.phone, "(+226) 25 36 99 60", "tel:+22625369960"),
          _buildFooterLink(Icons.email, "contact@uts.bf", "mailto:contact@uts.bf"),
          // --- LES BOUTONS SUR UNE SEULE LIGNE ---
          Row(
            mainAxisAlignment: MainAxisAlignment.start, // Centre les icônes horizontalement
            children: [
              _buildSocialButton(Icons.facebook, "https://www.facebook.com/UnivThomasSankara"),
              _buildSocialButton(Icons.language, "https://twitter.com/Univ_TS"),
              _buildSocialButton(Icons.g_mobiledata, "https://www.uts.bf"),
            ],
          ),
          const Divider(color: Colors.white24, height: 30),
          const Text("LIENS UTILES", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          _buildSimpleLink("CAMPUSFASO", "https://www.campusfaso.bf"),
          _buildSimpleLink("MESRSI", "https://www.mesrsi.gov.bf"),
          _buildSimpleLink("CAMES", "https://www.lecames.org"),
          _buildSimpleLink("CENOU", "https://www.cenou.bf"),
          const SizedBox(height: 20),
          const Divider(color: Colors.white24),

          // SECTION UNIVERSITÉS PUBLIQUES
          const Text("UNIVERSITÉS PUBLIQUES",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 10),
          _buildSimpleLink("UNIVERSITE VIRTUELLE", "https://uv.bf"),
          _buildSimpleLink("UNIVERSITE JOSEPH KI ZERBO", "https://www.ujkz.bf"),
          _buildSimpleLink("UNIVERSITE NAZI BONI", "https://www.unb.bf"),
          const SizedBox(height: 20),
          const Center(
            child: Text("© 2026 Université Thomas Sankara", style: TextStyle(color: Colors.deepOrange, fontSize: 11)),
          ),
        ],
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
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(label, style: const TextStyle(color: Colors.lightBlueAccent, fontSize: 13, decoration: TextDecoration.underline)),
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
Widget _buildSocialButton(IconData icon, String url) {
  return InkWell(
    onTap: () async {
      final Uri uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    },
    child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white24, width: 1),
      ),
      child: Icon(icon, color: Colors.white, size: 20),
    ),
  );
}