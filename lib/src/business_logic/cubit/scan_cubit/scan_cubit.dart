import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'dart:io';
import 'package:agri_voice/src/data/models/plant_diagnosis.dart';
import 'package:agri_voice/src/data/repositories/plant_repository.dart';

// Events
abstract class ScanEvent extends Equatable {
  const ScanEvent();

  @override
  List<Object?> get props => [];
}

class ScanImage extends ScanEvent {
  final File imageFile;

  const ScanImage(this.imageFile);

  @override
  List<Object?> get props => [imageFile];
}

class ResetScan extends ScanEvent {}

// States
abstract class ScanState extends Equatable {
  const ScanState();

  @override
  List<Object?> get props => [];
}

class ScanInitial extends ScanState {}

class ScanLoading extends ScanState {}

class ScanSuccess extends ScanState {
  final PlantDiagnosis diagnosis;

  const ScanSuccess(this.diagnosis);

  @override
  List<Object?> get props => [diagnosis];
}

class ScanError extends ScanState {
  final String message;

  const ScanError(this.message);

  @override
  List<Object?> get props => [message];
}

// Cubit
class ScanCubit extends Cubit<ScanEvent, ScanState> {
  final PlantRepository _plantRepository;
  
  ScanCubit({PlantRepository? plantRepository}) 
      : _plantRepository = plantRepository ?? PlantRepository(),
        super(ScanInitial());

  @override
  Stream<ScanState> mapEventToState(ScanEvent event) async* {
    if (event is ScanImage) {
      yield* _mapScanImageToState(event);
    } else if (event is ResetScan) {
      yield* _mapResetScanToState();
    }
  }

  Stream<ScanState> _mapScanImageToState(ScanImage event) async* {
    yield ScanLoading();
    
    try {
      final diagnosis = await _plantRepository.analyzeImage(event.imageFile);
      
      // Save the analysis result
      await _plantRepository.saveAnalysisResult(diagnosis);
      
      yield ScanSuccess(diagnosis);
    } catch (e) {
      yield ScanError('Failed to analyze image: $e');
    }
  }

  Stream<ScanState> _mapResetScanToState() async* {
    yield ScanInitial();
  }
}
