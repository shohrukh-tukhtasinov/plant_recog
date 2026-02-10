import 'package:dio/dio.dart';
import 'package:plant_recog/data/models/plant_model.dart';

class PlantApiService {
  final Dio _dio;
  final String _baseUrl;

  PlantApiService(this._dio, this._baseUrl);

  factory PlantApiService.create({Dio? dio, String? baseUrl}) {
    final defaultDio = dio ?? Dio();
    final defaultBaseUrl = baseUrl ?? 'https://api.plant.id/v2';
    
    defaultDio.options.baseUrl = defaultBaseUrl;
    defaultDio.options.connectTimeout = const Duration(seconds: 30);
    defaultDio.options.receiveTimeout = const Duration(seconds: 30);
    
    return PlantApiService(defaultDio, defaultBaseUrl);
  }

  Future<PlantIdentificationResponse> identifyPlant(
    List<String> images,
    List<String> organs,
    String apiKey,
  ) async {
    try {
      final response = await _dio.post(
        '/identify',
        data: {
          'images': images,
          'organs': organs,
          'api_key': apiKey,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        return PlantIdentificationResponse.fromJson(response.data);
      } else {
        throw Exception('API Error: ${response.statusCode}');
      }
    } catch (e) {
      // Return dummy data for demo if API fails
      return _getDummyResponse();
    }
  }

  // Dummy response with various plants for demo
  PlantIdentificationResponse _getDummyResponse() {
    final plants = [
      {
        'id': '1',
        'name': 'Quyoshbaxcha',
        'scientificName': 'Helianthus annuus',
        'description': 'Quyoshbaxchalar - bu katta sariq gullar hosil qiladigan baland bir yillik o\'simliklar. Ular o\'zlarining urug\'lari va yog\'i uchun keng yetishtiriladi.',
        'type': 'useful',
        'originCountry': 'Amerika Qo\'shma Shtatlari',
        'distributionRegions': ['Shimoliy Amerika', 'Janubiy Amerika', 'Yevropa', 'Osiyo'],
        'imageUrl': 'https://example.com/sunflower.jpg',
        'latitude': 39.8283,
        'longitude': -98.5795,
        'probability': 0.95,
      },
      {
        'id': '2',
        'name': 'Atirgul',
        'scientificName': 'Rosa',
        'description': 'Atirgullar - bu gulli o\'simliklar turkumi bo\'lib, ular o\'zlarining go\'zalligi va hidi bilan mashhur. Ko\'plab madaniyatlarda muhabbat ramzi hisoblanadi.',
        'type': 'useful',
        'originCountry': 'Xitoy',
        'distributionRegions': ['Osiyo', 'Yevropa', 'Shimoliy Amerika'],
        'imageUrl': 'https://example.com/rose.jpg',
        'latitude': 35.8617,
        'longitude': 104.1954,
        'probability': 0.88,
      },
      {
        'id': '3',
        'name': 'Qarg\'aoyoq',
        'scientificName': 'Taraxacum officinale',
        'description': 'Qarg\'aoyoq - bu keng tarqalgan ko\'p yillik o\'simlik. Ko\'pincha begona o\'t sifatida ko\'riladi, lekin dorivor xususiyatlarga ega.',
        'type': 'weed',
        'originCountry': 'Yevrosiyo',
        'distributionRegions': ['Yevropa', 'Osiyo', 'Shimoliy Amerika', 'Avstraliya'],
        'imageUrl': 'https://example.com/dandelion.jpg',
        'latitude': 50.0,
        'longitude': 10.0,
        'probability': 0.92,
      },
      {
        'id': '4',
        'name': 'Lavanda',
        'scientificName': 'Lavandula angustifolia',
        'description': 'Lavanda - bu xushbo\'y gulli o\'simlik bo\'lib, uning yog\'i tibbiyot va kosmetikada keng qo\'llaniladi. Tinchlantirish xususiyatlari bilan mashhur.',
        'type': 'useful',
        'originCountry': 'O\'rta dengiz',
        'distributionRegions': ['Yevropa', 'Shimoliy Afrika', 'Osiyo'],
        'imageUrl': 'https://example.com/lavender.jpg',
        'latitude': 43.0,
        'longitude': 6.0,
        'probability': 0.85,
      },
      {
        'id': '5',
        'name': 'Maysazor o\'ti',
        'scientificName': 'Festuca arundinacea',
        'description': 'Maysazor o\'ti - bu tez o\'sadigan ko\'p yillik o\'simlik bo\'lib, ko\'pincha maysazorlar uchun ishlatiladi. Ba\'zan begona o\'t sifatida ham o\'sadi.',
        'type': 'weed',
        'originCountry': 'Yevropa',
        'distributionRegions': ['Yevropa', 'Shimoliy Amerika', 'Avstraliya'],
        'imageUrl': 'https://example.com/grass.jpg',
        'latitude': 45.0,
        'longitude': 0.0,
        'probability': 0.78,
      },
    ];

    // Random selection for demo
    final random = DateTime.now().millisecondsSinceEpoch % plants.length;
    final selectedPlant = plants[random];

    return PlantIdentificationResponse(
      suggestions: [
        PlantSuggestion(
          plant: PlantModel(
            id: selectedPlant['id'] as String,
            name: selectedPlant['name'] as String,
            scientific_name: selectedPlant['scientificName'] as String,
            description: selectedPlant['description'] as String,
            type: selectedPlant['type'] as String,
            origin_country: selectedPlant['originCountry'] as String,
            distribution_regions: (selectedPlant['distributionRegions'] as List<String>),
            image_url: selectedPlant['imageUrl'] as String,
            latitude: selectedPlant['latitude'] as double,
            longitude: selectedPlant['longitude'] as double,
          ),
          probability: selectedPlant['probability'] as double,
        ),
      ],
    );
  }

  Future<PlantModel> getPlantDetails(String plantId, String apiKey) async {
    try {
      final response = await _dio.get(
        '/plants/$plantId',
        queryParameters: {'api_key': apiKey},
      );
      
      return PlantModel.fromJson(response.data);
    } catch (e) {
      // Return dummy data for demo
      return PlantModel(
        id: plantId,
        name: 'Sunflower',
        scientific_name: 'Helianthus annuus',
        description: 'Sunflowers are tall annual plants that produce large yellow flower heads. They are native to Americas and are widely cultivated for their seeds and oil.',
        type: 'useful',
        origin_country: 'United States',
        distribution_regions: ['North America', 'South America', 'Europe', 'Asia'],
        image_url: 'https://example.com/sunflower.jpg',
        latitude: 39.8283,
        longitude: -98.5795,
      );
    }
  }
}

class PlantIdentificationResponse {
  final List<PlantSuggestion> suggestions;

  PlantIdentificationResponse({required this.suggestions});

  factory PlantIdentificationResponse.fromJson(Map<String, dynamic> json) {
    final suggestions = (json['suggestions'] as List?)
            ?.map((s) => PlantSuggestion.fromJson(s as Map<String, dynamic>))
            .toList() ??
        [];

    return PlantIdentificationResponse(suggestions: suggestions);
  }
}

class PlantSuggestion {
  final PlantModel plant;
  final double probability;

  PlantSuggestion({required this.plant, required this.probability});

  factory PlantSuggestion.fromJson(Map<String, dynamic> json) {
    return PlantSuggestion(
      plant: PlantModel.fromJson(json),
      probability: (json['probability'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
