import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:agri_voice/src/data/models/tutorial.dart';
import 'package:agri_voice/src/data/repositories/tutorial_repository.dart';

// Events
abstract class LearnEvent extends Equatable {
  const LearnEvent();

  @override
  List<Object?> get props => [];
}

class LoadTutorials extends LearnEvent {}

class SearchTutorials extends LearnEvent {
  final String query;

  const SearchTutorials(this.query);

  @override
  List<Object?> get props => [query];
}

class DownloadTutorial extends LearnEvent {
  final String tutorialId;

  const DownloadTutorial(this.tutorialId);

  @override
  List<Object?> get props => [tutorialId];
}

class FilterTutorialsByCategory extends LearnEvent {
  final String category;

  const FilterTutorialsByCategory(this.category);

  @override
  List<Object?> get props => [category];
}

// States
abstract class LearnState extends Equatable {
  const LearnState();

  @override
  List<Object?> get props => [];
}

class LearnInitial extends LearnState {}

class LearnLoading extends LearnState {}

class LearnLoaded extends LearnState {
  final List<Tutorial> tutorials;
  final String? searchQuery;
  final String? selectedCategory;

  const LearnLoaded({
    required this.tutorials,
    this.searchQuery,
    this.selectedCategory,
  });

  @override
  List<Object?> get props => [tutorials, searchQuery, selectedCategory];
}

class LearnError extends LearnState {
  final String message;

  const LearnError(this.message);

  @override
  List<Object?> get props => [message];
}

class DownloadingTutorial extends LearnState {
  final String tutorialId;

  const DownloadingTutorial(this.tutorialId);

  @override
  List<Object?> get props => [tutorialId];
}

class TutorialDownloaded extends LearnState {
  final String tutorialId;

  const TutorialDownloaded(this.tutorialId);

  @override
  List<Object?> get props => [tutorialId];
}

// Cubit
class LearnCubit extends Cubit<LearnEvent, LearnState> {
  final TutorialRepository _tutorialRepository;
  
  LearnCubit({TutorialRepository? tutorialRepository}) 
      : _tutorialRepository = tutorialRepository ?? TutorialRepository(),
        super(LearnInitial());

  @override
  Stream<LearnState> mapEventToState(LearnEvent event) async* {
    if (event is LoadTutorials) {
      yield* _mapLoadTutorialsToState();
    } else if (event is SearchTutorials) {
      yield* _mapSearchTutorialsToState(event);
    } else if (event is DownloadTutorial) {
      yield* _mapDownloadTutorialToState(event);
    } else if (event is FilterTutorialsByCategory) {
      yield* _mapFilterTutorialsByCategoryToState(event);
    }
  }

  Stream<LearnState> _mapLoadTutorialsToState() async* {
    yield LearnLoading();
    
    try {
      // First try to get cached tutorials
      List<Tutorial> tutorials = await _tutorialRepository.getCachedTutorials();
      
      // If no cached tutorials, fetch from repository
      if (tutorials.isEmpty) {
        tutorials = await _tutorialRepository.fetchTutorials();
      }
      
      yield LearnLoaded(tutorials: tutorials);
    } catch (e) {
      yield LearnError('Failed to load tutorials: $e');
    }
  }

  Stream<LearnState> _mapSearchTutorialsToState(SearchTutorials event) async* {
    if (event.query.isEmpty) {
      yield* _mapLoadTutorialsToState();
      return;
    }
    
    yield LearnLoading();
    
    try {
      final tutorials = await _tutorialRepository.searchTutorials(event.query);
      yield LearnLoaded(
        tutorials: tutorials,
        searchQuery: event.query,
      );
    } catch (e) {
      yield LearnError('Failed to search tutorials: $e');
    }
  }

  Stream<LearnState> _mapDownloadTutorialToState(DownloadTutorial event) async* {
    yield DownloadingTutorial(event.tutorialId);
    
    try {
      await _tutorialRepository.markAsDownloaded(event.tutorialId);
      yield TutorialDownloaded(event.tutorialId);
      
      // Reload tutorials to update download status
      yield* _mapLoadTutorialsToState();
    } catch (e) {
      yield LearnError('Failed to download tutorial: $e');
    }
  }

  Stream<LearnState> _mapFilterTutorialsByCategoryToState(FilterTutorialsByCategory event) async* {
    yield LearnLoading();
    
    try {
      List<Tutorial> allTutorials = await _tutorialRepository.getCachedTutorials();
      
      if (allTutorials.isEmpty) {
        allTutorials = await _tutorialRepository.fetchTutorials();
      }
      
      final filteredTutorials = allTutorials.where((tutorial) {
        return tutorial.category.toLowerCase() == event.category.toLowerCase();
      }).toList();
      
      yield LearnLoaded(
        tutorials: filteredTutorials,
        selectedCategory: event.category,
      );
    } catch (e) {
      yield LearnError('Failed to filter tutorials: $e');
    }
  }
}
