import 'dart:io';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:plant_recog/core/constants/app_constants.dart';
import 'package:plant_recog/data/datasources/plant_api_service.dart';
import 'package:plant_recog/data/models/plant_model.dart';
import 'package:plant_recog/domain/entities/plant.dart';
import 'package:plant_recog/domain/repositories/plant_repository.dart';

class PlantRepositoryImpl implements PlantRepository {
  final PlantApiService _apiService;
  final Dio _dio;

  PlantRepositoryImpl(this._apiService, this._dio);

  @override
  Future<Plant> identifyPlant(String imagePath) async {
    try {
      // Convert image to base64
      final bytes = await File(imagePath).readAsBytes();
      final base64Image = 'data:image/jpeg;base64,${bytesToBase64(bytes)}';

      // Call API with dummy data for demonstration
      final response = await _apiService.identifyPlant(
        [base64Image],
        ['leaf', 'flower'],
        AppConstants.apiKey,
      );

      if (response.suggestions.isEmpty) {
        throw Exception('No plant identified');
      }

      // Return the highest probability suggestion
      return response.suggestions.first.plant.toEntity();
    } catch (e) {
      // For demo purposes, return dummy data
      return _getDummyPlant();
    }
  }

  @override
  Future<Plant> getPlantDetails(String plantId) async {
    try {
      final plantModel = await _apiService.getPlantDetails(
        plantId,
        AppConstants.apiKey,
      );
      return plantModel.toEntity();
    } catch (e) {
      // For demo purposes, return dummy data
      return _getDummyPlant();
    }
  }

  // Dummy data for demonstration
  Plant _getDummyPlant() {
    return const Plant(
      id: '1',
      name: 'Sunflower',
      scientificName: 'Helianthus annuus',
      description: 'Sunflowers are tall annual plants that produce large yellow flower heads. They are native to the Americas and are widely cultivated for their seeds and oil.',
      type: PlantType.useful,
      originCountry: 'United States',
      distributionRegions: ['North America', 'South America', 'Europe', 'Asia'],
      imageUrl: 'https://example.com/sunflower.jpg',
      latitude: 39.8283,
      longitude: -98.5795,
    );
  }

  String bytesToBase64(Uint8List bytes) {
    return String.fromCharCodes(bytes);
  }
}
