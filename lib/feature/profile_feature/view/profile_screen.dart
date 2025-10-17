
import 'package:eco_guardians/core/color/Color.dart';
import 'package:eco_guardians/feature/report_fearure/view/report_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text('Profile', style: GoogleFonts.poppins(fontWeight: FontWeight.bold,color: AppColor.white,)),
        backgroundColor: AppColor.primaryGreen,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        // leading: IconButton(
        //   onPressed: () {
        //     Navigator.pop(context);
        //   },
        //   icon: Icon(Icons.arrow_back, color: AppColor.white),
        // ),
      ),
      body: ListView(
        children: [
          // Profile Header
          Container(
            padding: const EdgeInsets.all(24),
            color: AppColor.primaryGreen,
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 50, color: AppColor.primaryGreen,),
                ),
                const SizedBox(height: 12),
                Text(
                  'User Name',
                  style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                Text(
                  'username@example.com',
                  style: GoogleFonts.poppins(fontSize: 14, color: Colors.white70),
                ),
              ],
            ),
          ),

          // Stats Section
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem('12', 'Reports'),
                _buildStatItem('5', 'Cleanups'),
                _buildStatItem('1500', 'Points'),
              ],
            ),
          ),

          // Menu Options
          _buildProfileMenuItem(Icons.history, 'My Reported Incidents',onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) =>  ReportIncidentScreen()));
          },),
          _buildProfileMenuItem(Icons.emoji_events_outlined, 'Achievements',),
          _buildProfileMenuItem(Icons.person_outline, 'Account Information'),
          _buildProfileMenuItem(Icons.logout, 'Log Out', isLogout: true),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(value, style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: GoogleFonts.poppins(color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildProfileMenuItem(IconData icon, String title,{bool isLogout = false,void Function()? onTap,}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
          )
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: isLogout ? Colors.red : const Color(0xFF2E7D32)),
        title: Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: isLogout ? Colors.red : Colors.black87)),
        trailing: isLogout ? null : const Icon(Icons.arrow_forward_ios, size: 16),
        onTap:onTap,
      ),
    );
  }
}