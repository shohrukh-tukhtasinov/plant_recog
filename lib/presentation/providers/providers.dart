import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:plant_recog/data/datasources/plant_api_service.dart';
import 'package:plant_recog/data/repositories/plant_repository_impl.dart';
import 'package:plant_recog/domain/repositories/plant_repository.dart';
import 'package:plant_recog/presentation/providers/plant_provider.dart';
import 'package:plant_recog/presentation/providers/image_picker_service.dart';

// API Service Provider
final apiServiceProvider = Provider<PlantApiService>((ref) {
  return PlantApiService.create();
});

// Repository Provider
final plantRepositoryProvider = Provider<PlantRepository>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  final dio = Dio();
  return PlantRepositoryImpl(apiService, dio);
});

// Plant Provider
final plantProvider = StateNotifierProvider<PlantNotifier, PlantState>((ref) {
  final repository = ref.watch(plantRepositoryProvider);
  return PlantNotifier(repository);
});

// Image Picker Provider
final imagePickerProvider = Provider<ImagePickerService>((ref) {
  return ImagePickerService();
});
