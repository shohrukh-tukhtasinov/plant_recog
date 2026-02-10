import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plant_recog/domain/entities/plant.dart';
import 'package:plant_recog/domain/repositories/plant_repository.dart';

enum PlantStatus { initial, loading, success, error }

class PlantState {
  final PlantStatus status;
  final Plant? plant;
  final String? error;
  final String? selectedImagePath;

  PlantState({
    this.status = PlantStatus.initial,
    this.plant,
    this.error,
    this.selectedImagePath,
  });

  PlantState copyWith({
    PlantStatus? status,
    Plant? plant,
    String? error,
    String? selectedImagePath,
  }) {
    return PlantState(
      status: status ?? this.status,
      plant: plant ?? this.plant,
      error: error ?? this.error,
      selectedImagePath: selectedImagePath ?? this.selectedImagePath,
    );
  }
}

class PlantNotifier extends StateNotifier<PlantState> {
  final PlantRepository _repository;

  PlantNotifier(this._repository) : super(PlantState());

  Future<void> identifyPlant(String imagePath) async {
    state = state.copyWith(
      status: PlantStatus.loading,
      selectedImagePath: imagePath,
    );

    try {
      final plant = await _repository.identifyPlant(imagePath);
      state = state.copyWith(
        status: PlantStatus.success,
        plant: plant,
      );
    } catch (e) {
      state = state.copyWith(
        status: PlantStatus.error,
        error: e.toString(),
      );
    }
  }

  Future<void> getPlantDetails(String plantId) async {
    state = state.copyWith(status: PlantStatus.loading);

    try {
      final plant = await _repository.getPlantDetails(plantId);
      state = state.copyWith(
        status: PlantStatus.success,
        plant: plant,
      );
    } catch (e) {
      state = state.copyWith(
        status: PlantStatus.error,
        error: e.toString(),
      );
    }
  }

  void reset() {
    state = PlantState();
  }
}
