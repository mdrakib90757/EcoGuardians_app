import 'package:eco_guardians/core/color/Color.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const CameraPosition _bangladeshCenter = CameraPosition(
    target: LatLng(23.8103, 90.4125),
    zoom: 6.5,
  );
  bool _isLocationPermissionGranted = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _requestLocationPermission();
  }
  Future<void> _requestLocationPermission() async {
    var status = await Permission.location.status;
    if (status.isDenied) {
      if (await Permission.location
          .request()
          .isGranted) {
        setState(() {
          _isLocationPermissionGranted = true;
        });
      }
    } else if (status.isGranted) {
      setState(() {
        _isLocationPermissionGranted = true;
      });
    }
  }

    @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColor.primaryGreen,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "HomeScreen",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColor.white,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: AppColor.white),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications, color: AppColor.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hello, John Doe",
                style: GoogleFonts.poppins(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  color: AppColor.primaryGreen,
                ),
              ),
              SizedBox(height: 20),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.1,
                children: [
                  _buildGridItem(
                    'Report Incident',
                    Icons.camera_alt,
                    Colors.red,
                  ),
                  _buildGridItem(
                    'Cleanup Drives',
                    Icons.event_available,
                    Colors.green,
                  ),
                  _buildGridItem(
                    'Cleanup Drives',
                    Icons.calendar_month,
                    Colors.blue,
                  ),
                  _buildGridItem(
                    'Green Tips & Challenges',
                    Icons.lightbulb,
                    Colors.lightGreen,
                  ),
                  _buildGridItem(
                    'Recycling Locator',
                    Icons.lightbulb_outline,
                    Colors.lightGreen.shade300,
                  ),
                  _buildGridItem(
                    'Recycling Locator',
                    Icons.recycling,
                    Colors.green.shade800,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              Container(
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: GoogleMap(
                    mapType: MapType.normal,
                    initialCameraPosition: _bangladeshCenter,
                    myLocationEnabled: _isLocationPermissionGranted,
                    myLocationButtonEnabled: _isLocationPermissionGranted,
                   zoomControlsEnabled: false,
                   // scrollGesturesEnabled: false,
                    // //zoomGesturesEnabled: false,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGridItem(String title, IconData icon, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: Colors.black87,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
