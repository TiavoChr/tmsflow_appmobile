import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _nom = '';

  @override
  void initState() {
    super.initState();
    _loadChauffeur();
  }

  Future<void> _loadChauffeur() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _nom = prefs.getString('chauffeur_nom') ?? '';
    });
  }

  void _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TMSflow'),
        backgroundColor: Colors.blue.shade900,
        actions: [
          IconButton(
            icon: const Icon(Icons.map),
            tooltip: 'Géolocalisation (à venir)',
            onPressed: () {
              // À implémenter plus tard
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Déconnexion',
            onPressed: _logout,
          ),
        ],
      ),
      body: Center(
        child: Text(
          'Bienvenue dans l’app, $_nom !',
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
