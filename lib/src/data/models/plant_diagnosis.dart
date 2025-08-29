import 'package:equatable/equatable.dart';

class PlantDiagnosis extends Equatable {
  final String id;
  final String diseaseName;
  final double confidence;
  final String treatmentAdvice;
  final String plantType;
  final String severity;
  final DateTime analyzedAt;
  final String imageUrl;

  const PlantDiagnosis({
    required this.id,
    required this.diseaseName,
    required this.confidence,
    required this.treatmentAdvice,
    required this.plantType,
    required this.severity,
    required this.analyzedAt,
    required this.imageUrl,
  });

  factory PlantDiagnosis.fromJson(Map<String, dynamic> json) {
    return PlantDiagnosis(
      id: json['id'] as String,
      diseaseName: json['diseaseName'] as String,
      confidence: (json['confidence'] as num).toDouble(),
      treatmentAdvice: json['treatmentAdvice'] as String,
      plantType: json['plantType'] as String,
      severity: json['severity'] as String,
      analyzedAt: DateTime.parse(json['analyzedAt'] as String),
      imageUrl: json['imageUrl'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'diseaseName': diseaseName,
      'confidence': confidence,
      'treatmentAdvice': treatmentAdvice,
      'plantType': plantType,
      'severity': severity,
      'analyzedAt': analyzedAt.toIso8601String(),
      'imageUrl': imageUrl,
    };
  }

  PlantDiagnosis copyWith({
    String? id,
    String? diseaseName,
    double? confidence,
    String? treatmentAdvice,
    String? plantType,
    String? severity,
    DateTime? analyzedAt,
    String? imageUrl,
  }) {
    return PlantDiagnosis(
      id: id ?? this.id,
      diseaseName: diseaseName ?? this.diseaseName,
      confidence: confidence ?? this.confidence,
      treatmentAdvice: treatmentAdvice ?? this.treatmentAdvice,
      plantType: plantType ?? this.plantType,
      severity: severity ?? this.severity,
      analyzedAt: analyzedAt ?? this.analyzedAt,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  @override
  List<Object?> get props => [
        id,
        diseaseName,
        confidence,
        treatmentAdvice,
        plantType,
        severity,
        analyzedAt,
        imageUrl,
      ];
}
