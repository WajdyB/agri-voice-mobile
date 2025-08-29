import 'package:agri_voice/src/data/models/tutorial.dart';
import 'package:hive_flutter/hive_flutter.dart';

class TutorialRepository {
  static const String _boxName = 'tutorials';
  
  // Mock tutorial data - simulates fetching from a server
  Future<List<Tutorial>> fetchTutorials() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    final mockTutorials = [
      Tutorial(
        id: '1',
        title: 'Composting for Beginners',
        description: 'Learn the basics of creating nutrient-rich compost for your garden. This tutorial covers composting methods, materials needed, and troubleshooting common issues.',
        thumbnailUrl: 'https://images.unsplash.com/photo-1581578734948-3f2ea182cdee?w=400&h=300&fit=crop',
        videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4',
        duration: const Duration(minutes: 15, seconds: 30),
        category: 'Soil Management',
        difficulty: 'Beginner',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        tags: ['composting', 'soil', 'organic', 'beginner'],
      ),
      Tutorial(
        id: '2',
        title: 'Water Saving Techniques',
        description: 'Discover innovative ways to conserve water in your farm while maintaining healthy crops. Learn about drip irrigation, mulching, and drought-resistant practices.',
        thumbnailUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400&h=300&fit=crop',
        videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4',
        duration: const Duration(minutes: 12, seconds: 45),
        category: 'Irrigation',
        difficulty: 'Intermediate',
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        tags: ['water conservation', 'irrigation', 'drought', 'sustainability'],
      ),
      Tutorial(
        id: '3',
        title: 'Organic Pest Control',
        description: 'Natural methods to protect your crops from pests without harmful chemicals. Learn about companion planting, beneficial insects, and homemade remedies.',
        thumbnailUrl: 'https://images.unsplash.com/photo-1574323347407-f5e1ad6d020b?w=400&h=300&fit=crop',
        videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4',
        duration: const Duration(minutes: 18, seconds: 20),
        category: 'Pest Management',
        difficulty: 'Intermediate',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        tags: ['organic', 'pest control', 'natural', 'companion planting'],
      ),
      Tutorial(
        id: '4',
        title: 'Crop Rotation Strategies',
        description: 'Master the art of crop rotation to improve soil health and prevent disease. This tutorial covers planning, timing, and crop compatibility.',
        thumbnailUrl: 'https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=400&h=300&fit=crop',
        videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4',
        duration: const Duration(minutes: 22, seconds: 15),
        category: 'Crop Management',
        difficulty: 'Advanced',
        createdAt: DateTime.now().subtract(const Duration(hours: 12)),
        tags: ['crop rotation', 'soil health', 'disease prevention', 'planning'],
      ),
      Tutorial(
        id: '5',
        title: 'Harvesting and Storage',
        description: 'Best practices for harvesting crops at peak ripeness and storing them properly to extend shelf life and maintain quality.',
        thumbnailUrl: 'https://images.unsplash.com/photo-1574323347407-f5e1ad6d020b?w=400&h=300&fit=crop',
        videoUrl: 'https://sample-videos.com/zip/10/mp4/SampleVideo_1280x720_1mb.mp4',
        duration: const Duration(minutes: 16, seconds: 40),
        category: 'Post-Harvest',
        difficulty: 'Beginner',
        createdAt: DateTime.now().subtract(const Duration(hours: 6)),
        tags: ['harvesting', 'storage', 'post-harvest', 'quality'],
      ),
    ];
    
    // Cache the tutorials in Hive
    await _cacheTutorials(mockTutorials);
    
    return mockTutorials;
  }
  
  // Get tutorials from cache (Hive)
  Future<List<Tutorial>> getCachedTutorials() async {
    try {
      final box = await Hive.openBox(_boxName);
      final tutorialsJson = box.get('tutorials') as List?;
      
      if (tutorialsJson != null) {
        return tutorialsJson
            .map((json) => Tutorial.fromJson(json as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      print('Error reading cached tutorials: $e');
    }
    
    return [];
  }
  
  // Cache tutorials in Hive
  Future<void> _cacheTutorials(List<Tutorial> tutorials) async {
    try {
      final box = await Hive.openBox(_boxName);
      final tutorialsJson = tutorials.map((t) => t.toJson()).toList();
      await box.put('tutorials', tutorialsJson);
    } catch (e) {
      print('Error caching tutorials: $e');
    }
  }
  
  // Mark tutorial as downloaded (placeholder for future implementation)
  Future<void> markAsDownloaded(String tutorialId) async {
    try {
      final box = await Hive.openBox(_boxName);
      final tutorialsJson = box.get('tutorials') as List?;
      
      if (tutorialsJson != null) {
        final tutorials = tutorialsJson
            .map((json) => Tutorial.fromJson(json as Map<String, dynamic>))
            .toList();
        
        final updatedTutorials = tutorials.map((tutorial) {
          if (tutorial.id == tutorialId) {
            return tutorial.copyWith(isDownloaded: true);
          }
          return tutorial;
        }).toList();
        
        await _cacheTutorials(updatedTutorials);
      }
    } catch (e) {
      print('Error marking tutorial as downloaded: $e');
    }
  }
  
  // Get tutorial by ID
  Future<Tutorial?> getTutorialById(String id) async {
    final tutorials = await getCachedTutorials();
    try {
      return tutorials.firstWhere((tutorial) => tutorial.id == id);
    } catch (e) {
      return null;
    }
  }
  
  // Search tutorials by category or tags
  Future<List<Tutorial>> searchTutorials(String query) async {
    final tutorials = await getCachedTutorials();
    final lowercaseQuery = query.toLowerCase();
    
    return tutorials.where((tutorial) {
      return tutorial.title.toLowerCase().contains(lowercaseQuery) ||
             tutorial.description.toLowerCase().contains(lowercaseQuery) ||
             tutorial.category.toLowerCase().contains(lowercaseQuery) ||
             tutorial.tags.any((tag) => tag.toLowerCase().contains(lowercaseQuery));
    }).toList();
  }
}
