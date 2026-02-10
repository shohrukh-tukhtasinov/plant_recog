import 'package:plant_recog/domain/entities/plant.dart';

class PlantModel {
  final String id;
  final String name;
  final String scientific_name;
  final String description;
  final String type;
  final String origin_country;
  final List<String> distribution_regions;
  final String image_url;
  final double? latitude;
  final double? longitude;

  PlantModel({
    required this.id,
    required this.name,
    required this.scientific_name,
    required this.description,
    required this.type,
    required this.origin_country,
    required this.distribution_regions,
    required this.image_url,
    this.latitude,
    this.longitude,
  });

  factory PlantModel.fromJson(Map<String, dynamic> json) {
    return PlantModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      scientific_name: json['scientific_name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      type: json['type'] as String? ?? '',
      origin_country: json['origin_country'] as String? ?? '',
      distribution_regions: (json['distribution_regions'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      image_url: json['image_url'] as String? ?? '',
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'scientific_name': scientific_name,
      'description': description,
      'type': type,
      'origin_country': origin_country,
      'distribution_regions': distribution_regions,
      'image_url': image_url,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  Plant toEntity() {
    return Plant(
      id: id,
      name: name,
      scientificName: scientific_name,
      description: description,
      type: type.toLowerCase() == 'useful' ? PlantType.useful : PlantType.weed,
      originCountry: origin_country,
      distributionRegions: distribution_regions,
      imageUrl: image_url,
      latitude: latitude,
      longitude: longitude,
    );
  }
}
