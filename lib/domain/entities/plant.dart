import 'package:equatable/equatable.dart';

enum PlantType { useful, weed }

class Plant extends Equatable {
  final String id;
  final String name;
  final String scientificName;
  final String description;
  final PlantType type;
  final String originCountry;
  final List<String> distributionRegions;
  final String imageUrl;
  final double? latitude;
  final double? longitude;

  const Plant({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.description,
    required this.type,
    required this.originCountry,
    required this.distributionRegions,
    required this.imageUrl,
    this.latitude,
    this.longitude,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        scientificName,
        description,
        type,
        originCountry,
        distributionRegions,
        imageUrl,
        latitude,
        longitude,
      ];

  Plant copyWith({
    String? id,
    String? name,
    String? scientificName,
    String? description,
    PlantType? type,
    String? originCountry,
    List<String>? distributionRegions,
    String? imageUrl,
    double? latitude,
    double? longitude,
  }) {
    return Plant(
      id: id ?? this.id,
      name: name ?? this.name,
      scientificName: scientificName ?? this.scientificName,
      description: description ?? this.description,
      type: type ?? this.type,
      originCountry: originCountry ?? this.originCountry,
      distributionRegions: distributionRegions ?? this.distributionRegions,
      imageUrl: imageUrl ?? this.imageUrl,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  String get typeDisplayName => type == PlantType.useful ? 'Useful Plant' : 'Weed';
}
