import 'package:eco_guardians/core/color/Color.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReportIncidentScreen extends StatelessWidget {
  const ReportIncidentScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: AppBar(
        backgroundColor: AppColor.primaryGreen,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        title: Text(
          'Report Incident',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Location'),
            _buildTextField('Losalian (SPS Enabled)'),
            const SizedBox(height: 20),

            _buildSectionTitle('Incident Type'),
            _buildTextField('Illegal Dumping\nWater Pollution', maxLines: 2),
            const SizedBox(height: 20),

            _buildSectionTitle('Description'),
            _buildPhotoUploadBox(),
            const SizedBox(height: 30),

            _buildSectionTitle('Latest News'),
            _buildNewsCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColor.primaryGreen,
      ),
    );
  }

  // text field container
  Widget _buildTextField(String hintText, {int maxLines = 1}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColor.grey.withOpacity(0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
          ),
        ],
      ),
      child: Text(
        hintText,
        style: GoogleFonts.poppins(color: Colors.grey[600]),
        maxLines: maxLines,
      ),
    );
  }

  // photo upload box container
  Widget _buildPhotoUploadBox() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColor.grey.withOpacity(0.5)),
      ),
      child: Column(
        children: [
          Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColor.primaryGreen.withOpacity(0.5),
            ),
            child: Icon(
              Icons.camera_alt_outlined,
              color: Color(0xFF2E7D32),
              size: 50,
            ),
          ),

          const SizedBox(height: 8),
          Text(
            'Upload Photo / Video',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color:AppColor.primaryGreen,
            ),
          ),
        ],
      ),
    );
  }

  // news card
  Widget _buildNewsCard() {
    return Card(
      color: AppColor.white,
      margin: const EdgeInsets.only(top: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                'assets/image/a4tihyi83.webp',
                width: 80,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                'Volunteers clear beach...',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
