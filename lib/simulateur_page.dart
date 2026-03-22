import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:university/FilierePage.dart';
import 'package:university/InscriptionPage.dart';
import 'package:university/AgendaPage.dart';
import 'package:university/utsLocalisation.dart';

class SimulateurPage extends StatefulWidget {
  const SimulateurPage({super.key});

  @override
  State<SimulateurPage> createState() => _SimulateurPageState();
}

class _SimulateurPageState extends State<SimulateurPage> {
  final TextEditingController _mathsController = TextEditingController();
  final TextEditingController _pcController = TextEditingController();
  final TextEditingController _frController = TextEditingController();
  final TextEditingController _anglaisController = TextEditingController();

  String _filiereChoisie = "MPCI";
  final List<String> _filieres = ["MPCI", "SEG", "SJP"];

  double? _moyenne;
  String _resultat = "";
  Color _couleurResultat = Colors.transparent;

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _makePhoneCall() async {
    final Uri launchUri = Uri(scheme: 'tel', path: '+22625369960');
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  void _calculerMoyenne() {
    double m = double.tryParse(_mathsController.text) ?? 0;
    double p = double.tryParse(_pcController.text) ?? 0;
    double f = double.tryParse(_frController.text) ?? 0;
    double a = double.tryParse(_anglaisController.text) ?? 0;

    setState(() {
      if (_filiereChoisie == "MPCI") {
        _moyenne = ((m * 4) + (p * 4) + (f * 2)) / 10;
      } else if (_filiereChoisie == "SEG") {
        _moyenne = ((m * 4) + (p * 4) + (f * 2)) / 10;
      } else if (_filiereChoisie == "SJP") {
        _moyenne = ((m * 2) + (f * 4) + (a * 4)) / 10;
      }

      if (_moyenne! >= 10) {
        _resultat = "ADMISSIBLE ✅";
        _couleurResultat = Colors.green;
      } else {
        _resultat = "NON ADMISSIBLE ❌";
        _couleurResultat = Colors.red;
      }
    });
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
      appBar: AppBar(
        title: const Text("SIMULATEUR D'ACCÈS", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  const Text(
                    "Sélectionnez votre filière :",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: _filiereChoisie,
                    decoration: const InputDecoration(border: OutlineInputBorder()),
                    items: _filieres.map((String f) {
                      return DropdownMenuItem(value: f, child: Text(f));
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _filiereChoisie = value!;
                        _moyenne = null;
                      });
                    },
                  ),
                  const SizedBox(height: 25),
                  const Text(
                    "Entrez vos notes :",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.indigo),
                  ),
                  const SizedBox(height: 20),
                  if (_filiereChoisie == "MPCI") ...[
                    _buildNoteInput("Mathématiques (Coef 4)", _mathsController),
                    _buildNoteInput("Physique & Chimie (Coef 4)", _pcController),
                    _buildNoteInput("Français (Coef 2)", _frController),
                  ] else if (_filiereChoisie == "SEG") ...[
                    _buildNoteInput("Mathématiques (Coef 4)", _mathsController),
                    _buildNoteInput("Physique & Chimie (Coef 4)", _pcController),
                    _buildNoteInput("Français (Coef 2)", _frController),
                  ] else if (_filiereChoisie == "SJP") ...[
                    _buildNoteInput("Mathématiques (Coef 2)", _mathsController),
                    _buildNoteInput("Français (Coef 4)", _frController),
                    _buildNoteInput("Anglais (Coef 4)", _anglaisController),
                  ],
                  const SizedBox(height: 30),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: _calculerMoyenne,
                    child: const Text("CALCULER MON SCORE", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 40),
                  if (_moyenne != null) ...[
                    Text("Moyenne pondérée ($_filiereChoisie) : ${_moyenne!.toStringAsFixed(2)} / 20",
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 15),
                    Container(
                      padding: const EdgeInsets.all(15),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: _couleurResultat.withOpacity(0.1),
                        border: Border.all(color: _couleurResultat, width: 2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        _resultat,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: _couleurResultat),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            _buildFooter(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF004D21),
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        onTap: (index) {
          if (index == 0) {
            Navigator.of(context).popUntil((route) => route.isFirst);
          } else if (index == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const FilierePage()));
          } else if (index == 2) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const InscriptionPage()));
          } else if (index == 3) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const AgendaPage()));
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Filières"),
          BottomNavigationBarItem(icon: Icon(Icons.edit_note), label: "S'inscrire"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: "Agenda"),
        ],
      ),
    );
  }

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

  // Widget personnalisé pour gérer la couleur au clic
  Widget _buildSimpleLink(String text, String url) {
    return _InteractiveLink(
      text: text,
      onTap: () => _launchURL(url),
    );
  }

  Widget _buildFooterLink(IconData icon, String text, String url) {
    return _InteractiveLink(
      text: text,
      icon: icon,
      onTap: () => _launchURL(url),
    );
  }

  Widget _buildNoteInput(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          prefixIcon: const Icon(Icons.edit, color: Colors.indigo),
        ),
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

// NOUVEAU WIDGET POUR L'INTERACTIVITÉ ROUGE
class _InteractiveLink extends StatefulWidget {
  final String text;
  final IconData? icon;
  final VoidCallback onTap;

  const _InteractiveLink({required this.text, this.icon, required this.onTap});

  @override
  State<_InteractiveLink> createState() => _InteractiveLinkState();
}

class _InteractiveLinkState extends State<_InteractiveLink> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.icon != null) ...[
              Icon(widget.icon, color: _isPressed ? Colors.red : Colors.white, size: 20),
              const SizedBox(width: 10),
            ],
            Text(
              widget.text,
              style: TextStyle(
                color: _isPressed ? Colors.red : Colors.white70,
                fontSize: 13,
                fontWeight: _isPressed ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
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