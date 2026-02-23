import 'package:flutter/material.dart';

class GuidePage extends StatelessWidget {
  const GuidePage({super.key});


  final List<Map<String, dynamic>> diseases = const [
    {
      "name": "Alternariose (Early Blight)",
      "scientific": "Alternaria solani",
      "plants": ["Tomate", "Pomme de terre"],
      "severity": "Warning",
      "color": Colors.orange,
    },
    {
      "name": "Mildiou (Late Blight)",
      "scientific": "Phytophthora infestans",
      "plants": ["Tomate", "Pomme de terre"],
      "severity": "Danger",
      "color": Colors.red,
    },
    {
      "name": "Pucerons (Aphid)",
      "scientific": "Aphidoideaa",
      "plants": ["Presque toutes"],
      "severity": "Warning",
      "color": Colors.orange,
    },
    {
      "name": "Plante Saine",
      "scientific": "Planta sana",
      "plants": ["Toutes"],
      "severity": "Success",
      "color": Colors.green,
    },
    {
      "name": "Oïdium (Powdery Mildew)",
      "scientific": "Erysiphales",
      "plants": ["Courgette", "Concombre", "Rosier", "Vigne", "Tomate"],
      "severity": "Warning",
      "color": Colors.orange,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F8F3),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Guide des maladies",
          style: TextStyle(color: Color(0xFF1B3022), fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Encyclopédie complète des maladies courantes",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                SizedBox(height: 15),

                TextField(
                  decoration: InputDecoration(
                    hintText: "Rechercher une maladie, une plante...",
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.symmetric(vertical: 0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(30)),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // --- List of Diseases ---
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: diseases.length,
              itemBuilder: (context, index) {
                final item = diseases[index];
                return _buildDiseaseCard(item);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiseaseCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [

                  Icon(
                    Icons.eco,
                    color: item['color'],
                    size: 26,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    item['name'],
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14 , color: Color(0xFF1B3022)),
                  ),
                ],
              ),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: item['color'].withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: item['color'].withOpacity(0.3)),
                ),
                child: Text(
                  item['severity'],
                  style: TextStyle(color: item['color'], fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),

          Padding(
            padding: const EdgeInsets.only(left: 36),
            child: Text(
              item['scientific'],
              style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.grey, fontSize: 13),
            ),
          ),
          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.only(left: 36),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: (item['plants'] as List<String>).map((plant) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F8E9),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    plant,
                    style: const TextStyle(color: Color(0xFF2D6A4F), fontSize: 11, fontWeight: FontWeight.w500),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}