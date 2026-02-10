import 'package:plant_recog/domain/entities/plant.dart';

abstract class PlantRepository {
  Future<Plant> identifyPlant(String imagePath);
  Future<Plant> getPlantDetails(String plantId);
}
