import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _selectedIndex = 2;

  bool _isNotificationEnabled = true;

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFFF9F8F3),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Row(
            children: [
              Icon(Icons.logout_rounded, color: Colors.red),
              SizedBox(width: 10),
              Text("Déconnexion", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B3022))),
            ],
          ),
          content: const Text("Êtes-vous sûr de vouloir quitter l'application PlantDoc ?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Annuler", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[400],
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text("Oui, Quitter", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
    if (index == 0) Navigator.pushReplacementNamed(context, '/dashboard');
    if (index == 1) Navigator.pushReplacementNamed(context, '/diagnosis');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F8F3),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text("Mon Profil", style: TextStyle(color: Color(0xFF1B3022), fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
        child: Column(
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 24),
            _buildProgressCard(),
            const SizedBox(height: 30),

            _buildSettingTile(Icons.edit_outlined, "Modifier Profil", "Mettre à jour vos infos", '/editProfile'),

            _buildSettingTile(
              Icons.notifications_none_outlined,
              "Notifications",
              "Gérer vos alertes",
              '/notifications',
              isSwitch: true,
            ),

            _buildSettingTile(Icons.security_outlined, "Confidentialité", "Sécurité de votre compte", '/privacy'),
            _buildSettingTile(Icons.password_outlined, "Mot de passe", "Changer votre accès", '/changePassword'),

            const SizedBox(height: 10),

            _buildSettingTile(
                Icons.logout_rounded,
                "Déconnexion",
                "Quitter l'application",
                '/',
                isLogout: true,
                onTapOverride: _showLogoutDialog
            ),

            const SizedBox(height: 40),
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

  Widget _buildSettingTile(
      IconData icon,
      String title,
      String subtitle,
      String route,
      {bool isLogout = false, bool isSwitch = false, VoidCallback? onTapOverride}
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.03)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isLogout ? const Color(0xFFFFEBEE) : const Color(0xFFF9F8F3),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: isLogout ? Colors.red : const Color(0xFF2D6A4F), size: 22),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            color: isLogout ? Colors.red : const Color(0xFF1B3022),
          ),
        ),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),

        trailing: isSwitch
            ? Switch(
          value: _isNotificationEnabled,
          activeColor: const Color(0xFF2D6A4F),
          onChanged: (bool value) {
            setState(() {
              _isNotificationEnabled = value;
            });
          },
        )
            : const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
        onTap: isSwitch ? null : (onTapOverride ?? () => Navigator.pushNamed(context, route)),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 40, backgroundColor: const Color(0xFFE8F5E9), child: const Icon(Icons.person_outline, size: 40, color: Color(0xFF2D6A4F))),
          const SizedBox(width: 20),
          const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text("Ali", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1B3022))),
            Text("ali@gmail.com", style: TextStyle(color: Colors.grey, fontSize: 14)),
          ]),
        ],
      ),
    );
  }

  Widget _buildProgressCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFF2D6A4F), borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text("Complétez votre profil", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        const Text("Dites-nous plus sur vos plantes.", style: TextStyle(color: Colors.white70, fontSize: 13)),
        const SizedBox(height: 15),
        ClipRRect(borderRadius: BorderRadius.circular(10), child: const LinearProgressIndicator(value: 0.4, minHeight: 8, color: Color(0xFFB7E4C7), backgroundColor: Colors.white12)),
      ]),
    );
  }
}