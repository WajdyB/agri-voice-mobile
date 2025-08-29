import 'package:equatable/equatable.dart';

class Tutorial extends Equatable {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final String videoUrl;
  final Duration duration;
  final String category;
  final String difficulty;
  final bool isDownloaded;
  final DateTime createdAt;
  final List<String> tags;

  const Tutorial({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.duration,
    required this.category,
    required this.difficulty,
    this.isDownloaded = false,
    required this.createdAt,
    this.tags = const [],
  });

  factory Tutorial.fromJson(Map<String, dynamic> json) {
    return Tutorial(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
      videoUrl: json['videoUrl'] as String,
      duration: Duration(seconds: json['durationSeconds'] as int),
      category: json['category'] as String,
      difficulty: json['difficulty'] as String,
      isDownloaded: json['isDownloaded'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      tags: List<String>.from(json['tags'] as List? ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'thumbnailUrl': thumbnailUrl,
      'videoUrl': videoUrl,
      'durationSeconds': duration.inSeconds,
      'category': category,
      'difficulty': difficulty,
      'isDownloaded': isDownloaded,
      'createdAt': createdAt.toIso8601String(),
      'tags': tags,
    };
  }

  Tutorial copyWith({
    String? id,
    String? title,
    String? description,
    String? thumbnailUrl,
    String? videoUrl,
    Duration? duration,
    String? category,
    String? difficulty,
    bool? isDownloaded,
    DateTime? createdAt,
    List<String>? tags,
  }) {
    return Tutorial(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      videoUrl: videoUrl ?? this.videoUrl,
      duration: duration ?? this.duration,
      category: category ?? this.category,
      difficulty: difficulty ?? this.difficulty,
      isDownloaded: isDownloaded ?? this.isDownloaded,
      createdAt: createdAt ?? this.createdAt,
      tags: tags ?? this.tags,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        thumbnailUrl,
        videoUrl,
        duration,
        category,
        difficulty,
        isDownloaded,
        createdAt,
        tags,
      ];
}
