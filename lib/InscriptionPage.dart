import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:university/FilierePage.dart';
import 'package:university/AgendaPage.dart';
import 'package:university/utsLocalisation.dart';

class InscriptionPage extends StatefulWidget {
  const InscriptionPage({super.key});

  @override
  State<InscriptionPage> createState() => _InscriptionPageState();
}

class _InscriptionPageState extends State<InscriptionPage> {
  final _formKey = GlobalKey<FormState>();

  // --- LISTE SIMULÉE DES INSCRITS ---
  static final List<Map<String, String>> _etudiantsInscrits = [
    {"pv": "12345678", "email": "test@gmail.com"},
  ];

  // Contrôleurs
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _paysController = TextEditingController();
  final TextEditingController _bacController = TextEditingController();
  final TextEditingController _anneeController = TextEditingController();
  final TextEditingController _pvController = TextEditingController();
  final TextEditingController _regionController = TextEditingController();

  // Fonction pour l'appel téléphonique
  Future<void> _makePhoneCall() async {
    final Uri launchUri = Uri(scheme: 'tel', path: '+22625369960');
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  // Fonction pour vider le formulaire
  void _resetFormulaire() {
    _nomController.clear();
    _prenomController.clear();
    _emailController.clear();
    _paysController.clear();
    _bacController.clear();
    _anneeController.clear();
    _pvController.clear();
    _regionController.clear();
    setState(() {});
  }

  bool _verifierDoublon() {
    for (var etudiant in _etudiantsInscrits) {
      if (etudiant["pv"] == _pvController.text ||
          etudiant["email"] == _emailController.text) {
        return true;
      }
    }
    return false;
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
                        errorBuilder: (c,e,s) => const Icon(Icons.school, size: 50, color: Colors.white)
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
                  _buildDrawerItem(context, Icons.edit_note, "S'inscrire", () => Navigator.pop(context)),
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
        title: const Text("FORMULAIRE D'INSCRIPTION", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: false,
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
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Informations Personnelles",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo),
                    ),
                    const SizedBox(height: 15),

                    _buildTextField(_nomController, "Nom", Icons.person),
                    _buildTextField(_prenomController, "Prénom", Icons.person_outline),
                    _buildTextField(_emailController, "Email", Icons.email, isEmail: true),
                    _buildTextField(_paysController, "Pays", Icons.public),
                    _buildTextField(_regionController, "Région", Icons.map),

                    const SizedBox(height: 20),
                    const Text(
                      "Détails du Diplôme (BAC)",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo),
                    ),
                    const SizedBox(height: 15),

                    _buildTextField(_bacController, "Bac obtenu (ex: C, D, A)", Icons.school),
                    _buildTextField(_anneeController, "Année d'obtention", Icons.calendar_today, isNumber: true),
                    _buildTextField(_pvController, "Numéro de PV", Icons.confirmation_number, isNumber: true),

                    const SizedBox(height: 30),

                    // --- LES DEUX BOUTONS : VALIDER ET ANNULER ---
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 55,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.indigo,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  if (_verifierDoublon()) {
                                    _showErrorDialog("Désolé, un étudiant est déjà inscrit avec cet Email ou ce Numéro de PV.");
                                  } else {
                                    setState(() {
                                      _etudiantsInscrits.add({
                                        "pv": _pvController.text,
                                        "email": _emailController.text,
                                      });
                                    });
                                    _showSuccessDialog();
                                  }
                                }
                              },
                              child: const Text("Valider", style: TextStyle(color: Colors.white, fontSize: 16)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: SizedBox(
                            height: 55,
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Colors.red, width: 2),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              onPressed: _resetFormulaire,
                              child: const Text("Annuler", style: TextStyle(color: Colors.red, fontSize: 16)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  // --- WIDGETS DE CONSTRUCTION ---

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

  Widget _buildTextField(TextEditingController controller, String label, IconData icon, {bool isEmail = false, bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: TextFormField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : (isEmail ? TextInputType.emailAddress : TextInputType.text),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.indigo),
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) return "Ce champ est obligatoire";
          return null;
        },
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Erreur", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Fermer")),
        ],
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Succès"),
        content: Text("Félicitations ${_prenomController.text}, inscription réussie !"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            child: const Text("OK"),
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