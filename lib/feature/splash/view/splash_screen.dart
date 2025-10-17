import 'package:eco_guardians/core/color/Color.dart';
import 'package:eco_guardians/feature/get_started/view/get_started.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => EcoWelcomeScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Background Gradient Color
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColor.primaryGreen, AppColor.accentGreen],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Logo
              Spacer(),
              CircleAvatar(
                radius: 80,
                backgroundColor: AppColor.white,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),

                  child: Image.asset(
                    'assets/image/coca-leaves.png',
                    height: 100,
                    width: 100,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // App Name
              const Text(
                'EcoGuardians',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: AppColor.white,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),

              // Tagline
              Text(
                "Nurturing Our Nation's Future",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColor.white,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // IconButton(
              //   onPressed: () {
              //     // Navigator.of(
              //     //   context,
              //     // ).push(MaterialPageRoute(builder: (_) => EcoWelcomeScreen()));
              //   },
              //   icon: Icon(CupertinoIcons.right_chevron,color: AppColor.white,),
              // ),


              Spacer(),
              Icon(Icons.eco_rounded,color: AppColor.white,)
            ],
          ),
        ),
      ),
    );
  }
}
