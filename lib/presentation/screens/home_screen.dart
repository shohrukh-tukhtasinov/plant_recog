import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:plant_recog/core/constants/app_constants.dart';
import 'package:plant_recog/domain/entities/plant.dart';
import 'package:plant_recog/presentation/providers/providers.dart';
import 'package:plant_recog/presentation/providers/plant_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 60),
              
              // Header
              Text(
                AppConstants.appName,
                style: GoogleFonts.poppins(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF2E7D32),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              
              Text(
                'O\'simliklarni aniqlang',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  color: const Color(0xFF757575),
                ),
                textAlign: TextAlign.center,
              ),
              
              const Spacer(),
              
              // Plant Illustration
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E8),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Icon(
                  Icons.eco,
                  size: 100,
                  color: Color(0xFF4CAF50),
                ),
              ),
              
              const SizedBox(height: 60),
              
              // Scan Plant Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () async {
                    try {
                      final imagePickerService = ref.read(imagePickerProvider);
                      
                      // Show permission dialog first
                      final bool? shouldContinue = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Kamera ruxsati'),
                          content: const Text('Bu ilova o\'simliklarni aniqlash uchun kamera ruxsatiga ega bo\'lishi kerak. Kameradan foydalanishga ruxsat berasizmi?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(false),
                              child: const Text('Bekor qilish'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(true),
                              child: const Text('Ruxsat berish'),
                            ),
                          ],
                        ),
                      );
                      
                      if (shouldContinue != true) return;
                      
                      final imagePath = await imagePickerService.pickImageFromCamera();
                      
                      if (imagePath != null) {
                        // Show loading dialog
                        if (context.mounted) {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (context) => const AlertDialog(
                              content: Row(
                                children: [
                                  CircularProgressIndicator(),
                                  SizedBox(width: 20),
                                  Text('O\'simlik tahlil qilinmoqda...'),
                                ],
                              ),
                            ),
                          );
                        }
                        
                        // Simulate plant identification
                        await Future.delayed(const Duration(seconds: 2));
                        
                        // Close loading dialog
                        if (context.mounted) {
                          Navigator.of(context).pop();
                        }
                        
                        // Show result
                        if (context.mounted) {
                          final plantNotifier = ref.read(plantProvider.notifier);
                          await plantNotifier.identifyPlant(imagePath);
                          final plantState = ref.read(plantProvider);
                          if (plantState.plant != null) {
                            _showPlantResult(context, plantState.plant!);
                          }
                        }
                      } else {
                        if (context.mounted) {
                          _showError(context, 'Rasm tanlanmadi yoki kamera ruxsati berilmadi.');
                        }
                      }
                    } catch (e) {
                      if (context.mounted) {
                        _showError(context, 'Kamera xatosi: ${e.toString()}');
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4CAF50),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                    ),
                    elevation: 4,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.camera_alt, size: 24),
                      const SizedBox(width: 12),
                      Text(
                        'O\'simlikni skanerni',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Pick from Gallery Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton(
                  onPressed: () async {
                    try {
                      final imagePickerService = ref.read(imagePickerProvider);
                      final imagePath = await imagePickerService.pickImageFromGallery();
                      
                      if (imagePath != null) {
                        // Show loading dialog
                        if (context.mounted) {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (context) => const AlertDialog(
                              content: Row(
                                children: [
                                  CircularProgressIndicator(),
                                  SizedBox(width: 20),
                                  Text('O\'simlik tahlil qilinmoqda...'),
                                ],
                              ),
                            ),
                          );
                        }
                        
                        // Simulate plant identification
                        await Future.delayed(const Duration(seconds: 2));
                        
                        // Close loading dialog
                        if (context.mounted) {
                          Navigator.of(context).pop();
                        }
                        
                        // Show result
                        if (context.mounted) {
                          final plantNotifier = ref.read(plantProvider.notifier);
                          await plantNotifier.identifyPlant(imagePath);
                          final plantState = ref.read(plantProvider);
                          if (plantState.plant != null) {
                            _showPlantResult(context, plantState.plant!);
                          }
                        }
                      } else {
                        if (context.mounted) {
                          _showError(context, 'Rasm tanlanmadi yoki galereya ruxsati berilmadi.');
                        }
                      }
                    } catch (e) {
                      if (context.mounted) {
                        _showError(context, 'Galereya xatosi: ${e.toString()}');
                      }
                    }
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF4CAF50),
                    side: const BorderSide(color: Color(0xFF4CAF50), width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.photo_library, size: 24),
                      const SizedBox(width: 12),
                      Text(
                        'Galereyadan tanlang',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  void _showPlantResult(BuildContext context, dynamic plant) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('${plant.name} aniqlandi!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nomi: ${plant.name}'),
            Text('Ilmiy nomi: ${plant.scientificName}'),
            Text('Turi: ${plant.type == PlantType.useful ? 'Foydali o\'simlik' : 'Begona o\'t'}'),
            Text('Kelib chiqishi: ${plant.originCountry}'),
            const SizedBox(height: 10),
            Text(plant.description),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showError(BuildContext context, String error) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xatolik'),
        content: Text(error),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
