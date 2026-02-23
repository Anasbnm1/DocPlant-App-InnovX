import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';


class DiagnosisPage extends StatefulWidget {
  const DiagnosisPage({super.key});

  @override
  _DiagnosisPageState createState() => _DiagnosisPageState();
}

class _DiagnosisPageState extends State<DiagnosisPage> {
  int _selectedIndex = 1;
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  bool _isLoading = false;
  String? _resultText;
  String? _advice;

  // backend URL (use emulator loopback for Android)
  // For Android emulator: http://10.0.2.2:8000
  // For physical device/iOS simulator: http://localhost:8000 or your machine's IP:8000
  final String _backendUrl = "http://10.0.2.2:8000";


  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
        _resultText = null;
        _advice = null;
      });
    }
  }

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
    if (index == 0) Navigator.pushReplacementNamed(context, '/dashboard');
    if (index == 2) Navigator.pushReplacementNamed(context, '/profile');
  }

  List<Widget> _buildConfidenceBar() {
    if (_resultText == null) return [];

    final regex = RegExp(r'\((\d+\.?\d*?)%\)');
    final match = regex.firstMatch(_resultText!);
    
    if (match == null) return [];
    
    final percentageStr = match.group(1) ?? "0";
    final percentage = double.tryParse(percentageStr) ?? 0;
    final confidence = percentage / 100;

    Color progressColor;
    if (confidence >= 0.9) {
      progressColor = Colors.green;
    } else if (confidence >= 0.75) {
      progressColor = Colors.orange;
    } else {
      progressColor = Colors.red;
    }
    
    return [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "🌿 Diagnostic (Confiance)",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.green[900],
            ),
          ),
          Text(
            "${percentageStr}%",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: progressColor,
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: LinearProgressIndicator(
          value: confidence,
          minHeight: 12,
          backgroundColor: Colors.grey[300],
          valueColor: AlwaysStoppedAnimation<Color>(progressColor),
        ),
      ),
      const SizedBox(height: 12),
    ];
  }

  Future<void> _analyzeImage() async {
    if (_selectedImage == null) return;
    setState(() {
      _isLoading = true;
      _resultText = null;
      _advice = null;
    });

    try {
      var uri = Uri.parse("$_backendUrl/predict");
      print('🔄 Envoi image à $uri...');
      
      var request = http.MultipartRequest('POST', uri);
      var file = await http.MultipartFile.fromPath('file', _selectedImage!.path);
      request.files.add(file);
      
      print('📤 Requête multipart envoyée...');
      var streamed = await request.send().timeout(const Duration(seconds: 30));
      print('✅ Réponse reçue: ${streamed.statusCode}');

      if (streamed.statusCode == 200) {
        print('📖 Lecture de la réponse...');
        var resp = await streamed.stream.bytesToString().timeout(const Duration(seconds: 15));
        print('✅ Réponse décodée');
        
        var data = json.decode(resp);

        if (data['status'] == 'success' || data['status'] == 'uncertain') {
          final diag = data['primary_diagnosis'] ?? data['top_predictions'][0]['class'];
          final conf = data['confidence'] ?? data['top_predictions'][0]['confidence'];
          final advice = data['advice'] ?? '';
          print('✅ Diagnostic: $diag ($conf%)');
          
          setState(() {
            _resultText = "$diag ($conf%)";
            _advice = advice.toString();
          });
        } else {
          print('⚠️ Status: ${data['status']}, Message: ${data['message']}');
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(data['message'] ?? 'Erreur inconnue')));
        }
      } else {
        var errorResp = await streamed.stream.bytesToString().timeout(const Duration(seconds: 10));
        print('❌ Backend error: ${streamed.statusCode}');
        print('❌ Error response: $errorResp');
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Erreur serveur: ${streamed.statusCode}')));
      }
    } on TimeoutException catch (e) {
      print('❌ TIMEOUT: $e');
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Timeout: Le serveur n\'a pas répondu à temps')));
    } catch (e) {
      print('❌ Analysis error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur: $e')));
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F8F3),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Scanner une plante",
          style: TextStyle(color: Color(0xFF1B3022), fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [

            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: _selectedImage != null
                      ? Image.file(_selectedImage!, fit: BoxFit.cover)
                      : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.image_search_rounded, size: 70, color: const Color(0xFF2D6A4F).withOpacity(0.5)),
                      const SizedBox(height: 10),
                      const Text("Sélectionnez une photo", style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            if (_selectedImage != null) ...[

              if (_isLoading)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      LinearProgressIndicator(
                        backgroundColor: Colors.grey[300],
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.orange[800]!),
                        minHeight: 6,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Analyse en cours...",
                        style: TextStyle(fontSize: 14, color: Colors.orange[800], fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),

              if (_resultText != null) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.green[300]!, width: 2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      ..._buildConfidenceBar(),
                      const SizedBox(height: 16),
                      Text(
                        _resultText!,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B3022),
                        ),
                        textAlign: TextAlign.justify,
                      ),
                      if (_advice != null) ...[
                        const SizedBox(height: 16),
                        Text(
                          "💡 Conseils",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.green[800],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _advice!,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                            height: 1.6,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _analyzeImage,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isLoading ? Colors.grey : Colors.orange[800],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(
                      _isLoading ? "⏳ Analyse en cours..." : "🔍 Lancer l'analyse AI",
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                ),
              ),
            ],

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _pickImage,
                    icon: const Icon(Icons.file_upload_outlined),
                    label: const Text("Importer une photo"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2D6A4F),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: IconButton(
                    onPressed: () async {
                        final XFile? image = await _picker.pickImage(source: ImageSource.camera);
                        if (image != null) {
                          setState(() {
                            _selectedImage = File(image.path);
                            _resultText = null;
                            _advice = null;
                          });
                        }
                    },
                    icon: const Icon(Icons.camera_alt_outlined, color: Color(0xFF2D6A4F)),
                    padding: const EdgeInsets.all(18),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: const Color(0xFF2D6A4F),
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Accueil"),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code_scanner), label: "Scanner"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profil"),
        ],
      ),
    );
  }
}
