import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:plant_recog/core/constants/app_constants.dart';
import 'package:plant_recog/domain/entities/plant.dart';

class ResultScreen extends StatefulWidget {
  final Plant plant;

  const ResultScreen({super.key, required this.plant});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late GoogleMapController mapController;
  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _addPlantMarker();
  }

  void _addPlantMarker() {
    if (widget.plant.latitude != null && widget.plant.longitude != null) {
      setState(() {
        _markers.add(
          Marker(
            markerId: MarkerId(widget.plant.id),
            position: LatLng(widget.plant.latitude!, widget.plant.longitude!),
            infoWindow: InfoWindow(
              title: widget.plant.name,
              snippet: widget.plant.originCountry,
            ),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueGreen,
            ),
          ),
        );
      });
    }
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
    if (widget.plant.latitude != null && widget.plant.longitude != null) {
      mapController.moveCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: LatLng(widget.plant.latitude!, widget.plant.longitude!),
            zoom: AppConstants.defaultZoom,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Plant Identified',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2E7D32),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF4CAF50)),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Plant Image Placeholder
            Container(
              width: double.infinity,
              height: 250,
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E8),
                image: widget.plant.imageUrl.isNotEmpty
                    ? DecorationImage(
                        image: NetworkImage(widget.plant.imageUrl),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: widget.plant.imageUrl.isEmpty
                  ? const Icon(
                      Icons.eco,
                      size: 80,
                      color: Color(0xFF4CAF50),
                    )
                  : null,
            ),
            
            Padding(
              padding: const EdgeInsets.all(AppConstants.padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Plant Name and Type Badge
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.plant.name,
                          style: GoogleFonts.poppins(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF2E7D32),
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: widget.plant.type == PlantType.useful
                              ? const Color(0xFF4CAF50)
                              : const Color(0xFFFF9800),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          widget.plant.typeDisplayName,
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Scientific Name
                  Text(
                    widget.plant.scientificName,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      color: const Color(0xFF757575),
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Description
                  Text(
                    'Description',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF2E7D32),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.plant.description,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: const Color(0xFF424242),
                      height: 1.5,
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Origin
                  Text(
                    'Origin',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF2E7D32),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.plant.originCountry,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: const Color(0xFF424242),
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Distribution Regions
                  Text(
                    'Distribution Regions',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF2E7D32),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: widget.plant.distributionRegions.map((region) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F5E8),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          region,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: const Color(0xFF2E7D32),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Distribution Map
                  Text(
                    'Distribution Map',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF2E7D32),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                      border: Border.all(color: const Color(0xFFE0E0E0)),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                      child: GoogleMap(
                        onMapCreated: _onMapCreated,
                        initialCameraPosition: CameraPosition(
                          target: widget.plant.latitude != null && widget.plant.longitude != null
                              ? LatLng(widget.plant.latitude!, widget.plant.longitude!)
                              : const LatLng(AppConstants.defaultLatitude, AppConstants.defaultLongitude),
                          zoom: AppConstants.defaultZoom,
                        ),
                        markers: _markers,
                        zoomControlsEnabled: false,
                        mapToolbarEnabled: false,
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Scan Another Plant Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).popUntil((route) => route.isFirst);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4CAF50),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                        ),
                        elevation: 4,
                      ),
                      child: Text(
                        'Scan Another Plant',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
