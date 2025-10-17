import 'package:eco_guardians/core/color/Color.dart';
import 'package:eco_guardians/core/g_widgets/custom_navBar.dart';
import 'package:eco_guardians/feature/home_feature/view/home_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EcoWelcomeScreen extends StatelessWidget {
  const EcoWelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // image container
              Image.asset(
                'assets/image/1.png',
                height: MediaQuery.of(context).size.height * 0.35,
              ),

              Text(
                'Protect,\nPreserve,\nThrive!',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: AppColor.primaryGreen,
                  height: 1.2,
                ),
              ),

              const SizedBox(height: 16),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFeatureItem(
                    Icons.eco_rounded,
                    AppColor.primaryGreen,
                    'Report Environmental Issues',
                  ),
                  const SizedBox(height: 12),
                  _buildFeatureItem(
                    Icons.eco_rounded,
                    AppColor.primaryGreen,
                    'Join Community Cleanups',
                  ),
                  const SizedBox(height: 12),
                  _buildFeatureItem(
                    Icons.eco_rounded,
                    AppColor.primaryGreen,
                    'Live Sustainably',
                  ),
                ],
              ),
              const Spacer(),

              // get started button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CustomNavbar(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primaryGreen,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    elevation: 5,
                  ),
                  child: Text(
                    'Get Started',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // login text in bottom
              RichText(
                text: TextSpan(
                  style: TextStyle(fontSize: 16, color: AppColor.grey),
                  children: [
                    const TextSpan(text: 'Already have an account? '),
                    TextSpan(
                      text: 'Log In',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColor.grey,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // custom feature item
  Widget _buildFeatureItem(IconData icon, Color color, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(width: 12),
        Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 16,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
