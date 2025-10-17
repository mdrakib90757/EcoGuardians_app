
import 'package:eco_guardians/core/color/Color.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('Settings', style: GoogleFonts.poppins(fontWeight: FontWeight.bold,color:  AppColor.white)),
        backgroundColor: AppColor.primaryGreen,
        automaticallyImplyLeading: false,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          _buildSectionHeader('Account'),
          _buildSettingsCard([
            _buildSettingsItem(Icons.person_outline, 'Edit Profile'),
            _buildSettingsItem(Icons.lock_outline, 'Change Password'),
          ]),

          _buildSectionHeader('Notifications'),
          _buildSettingsCard([
            _buildSwitchItem(Icons.notifications_outlined, 'Push Notifications', true),
            _buildSwitchItem(Icons.email_outlined, 'Email Notifications', false),
          ]),

          _buildSectionHeader('Support & Legal'),
          _buildSettingsCard([
            _buildSettingsItem(Icons.help_outline, 'Help & Support'),
            _buildSettingsItem(Icons.privacy_tip_outlined, 'Privacy Policy'),
            _buildSettingsItem(Icons.description_outlined, 'Terms of Service'),
          ]),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, top: 16, bottom: 8),
      child: Text(
        title.toUpperCase(),
        style: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.grey[600],
        ),
      ),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Card(
      color: AppColor.white,
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(children: children),
    );
  }

  Widget _buildSettingsItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey[700]),
      title: Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }

  Widget _buildSwitchItem(IconData icon, String title, bool value) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey[700]),
      title: Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
      trailing: Switch(
        value: value,
        onChanged: (bool newValue) {},
        activeColor: const Color(0xFF2E7D32),
      ),
    );
  }
}