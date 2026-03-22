import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:university/FilierePage.dart';
import 'package:university/InscriptionPage.dart';
import 'package:university/utsLocalisation.dart';

class AgendaPage extends StatefulWidget {
  const AgendaPage({super.key});

  @override
  State<AgendaPage> createState() => _AgendaPageState();
}

class _AgendaPageState extends State<AgendaPage> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  // --- FONCTION DE RECHERCHE CORRIGÉE ---
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _focusedDay,
      // Ici on utilise 'firstDate' et non 'firstDay'
      firstDate: DateTime(2024, 1, 1),
      // Ici on utilise 'lastDate' et non 'lastDay'
      lastDate: DateTime(2030, 12, 31),
      locale: const Locale("fr", "FR"),
    );

    if (picked != null) {
      setState(() {
        _selectedDay = picked;
        _focusedDay = picked;
      });
    }
  }

  Future<void> _makePhoneCall() async {
    final Uri launchUri = Uri(scheme: 'tel', path: '+22625369960');
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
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
                  _buildDrawerItem(context, Icons.calendar_month, "Agenda", () => Navigator.pop(context)),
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
        title: const Text("AGENDA ACADÉMIQUE", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _selectDate(context),
          ),
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.indigo.shade50,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: TableCalendar(
              // Dans TableCalendar, les noms sont bien firstDay/lastDay
              firstDay: DateTime.utc(2024, 01, 01),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: _focusedDay,
              calendarFormat: _calendarFormat,
              locale: 'fr_FR',
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              },
              onFormatChanged: (format) {
                setState(() {
                  _calendarFormat = format;
                });
              },
              calendarStyle: const CalendarStyle(
                todayDecoration: BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
                selectedDecoration: BoxDecoration(color: Colors.indigo, shape: BoxShape.circle),
                markerDecoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
              ),
              headerStyle: const HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 15),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text("LES ÉVÉNEMENTS",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.indigo)),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      _buildEventItem("01 Oct.", "Journée Portes Ouvertes", "8h00 - 17h00 • UTS", Colors.orange),
                      _buildEventItem("25 Août", "Fin des Inscriptions", "Délai de rigueur à 00h 00mn", Colors.red),
                      _buildEventItem("01 Nov.", "Début des Examens", "Session Normale - Tous semestres", Colors.blue),
                      _buildEventItem("21 Déc.", "Congé de Noël", "Toutes les filières", Colors.green),
                    ],
                  ),
                ),
                _buildFooter(),
              ],
            ),
          ),
        ],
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

  Widget _buildEventItem(String date, String title, String subtitle, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: ListTile(
        leading: Container(
          width: 55,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            date,
            textAlign: TextAlign.center,
            style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 11),
          ),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.notifications_active_outlined, size: 20, color: color),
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