import 'package:flutter/material.dart';

class AdvicePage extends StatelessWidget {
  const AdvicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F8F3),
      appBar: AppBar(backgroundColor: Colors.transparent, title: const Text("Conseils Pro")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Comment soigner vos plantes ?", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            _buildTipCard("Arrosage", "Arrosez tôt le matin pour éviter l'évaporation.", Icons.water_drop_outlined),
            _buildTipCard("Lumière", "La plupart des plantes ont besoin de 6h de soleil.", Icons.wb_sunny_outlined),
            _buildTipCard("Engrais", "Utilisez du compost naturel une fois par mois.", Icons.eco_outlined),
            _buildTipCard("Taille", "Enlevez les feuilles mortes pour booster la croissance.", Icons.cut_outlined),
          ],
        ),
      ),
    );
  }

  Widget _buildTipCard(String title, String text, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF2D6A4F), Color(0xFF1B3022)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 30),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                Text(text, style: const TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}