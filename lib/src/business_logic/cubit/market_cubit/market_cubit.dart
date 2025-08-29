import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:agri_voice/src/data/models/listing.dart';
import 'package:agri_voice/src/data/repositories/market_repository.dart';

// Events
abstract class MarketEvent extends Equatable {
  const MarketEvent();

  @override
  List<Object?> get props => [];
}

class LoadListings extends MarketEvent {}

class AddListing extends MarketEvent {
  final Listing listing;

  const AddListing(this.listing);

  @override
  List<Object?> get props => [listing];
}

class SearchListings extends MarketEvent {
  final String query;

  const SearchListings(this.query);

  @override
  List<Object?> get props => [query];
}

class FilterListingsByCategory extends MarketEvent {
  final String category;

  const FilterListingsByCategory(this.category);

  @override
  List<Object?> get props => [category];
}

class UpdateListingAvailability extends MarketEvent {
  final String listingId;
  final bool isAvailable;

  const UpdateListingAvailability({
    required this.listingId,
    required this.isAvailable,
  });

  @override
  List<Object?> get props => [listingId, isAvailable];
}

class DeleteListing extends MarketEvent {
  final String listingId;

  const DeleteListing(this.listingId);

  @override
  List<Object?> get props => [listingId];
}

// States
abstract class MarketState extends Equatable {
  const MarketState();

  @override
  List<Object?> get props => [];
}

class MarketInitial extends MarketState {}

class MarketLoading extends MarketState {}

class MarketLoaded extends MarketState {
  final List<Listing> listings;
  final String? searchQuery;
  final String? selectedCategory;

  const MarketLoaded({
    required this.listings,
    this.searchQuery,
    this.selectedCategory,
  });

  @override
  List<Object?> get props => [listings, searchQuery, selectedCategory];
}

class MarketError extends MarketState {
  final String message;

  const MarketError(this.message);

  @override
  List<Object?> get props => [message];
}

class AddingListing extends MarketState {}

class ListingAdded extends MarketState {
  final Listing listing;

  const ListingAdded(this.listing);

  @override
  List<Object?> get props => [listing];
}

class UpdatingListing extends MarketState {
  final String listingId;

  const UpdatingListing(this.listingId);

  @override
  List<Object?> get props => [listingId];
}

class ListingUpdated extends MarketState {
  final String listingId;

  const ListingUpdated(this.listingId);

  @override
  List<Object?> get props => [listingId];
}

// Cubit
class MarketCubit extends Cubit<MarketEvent, MarketState> {
  final MarketRepository _marketRepository;
  
  MarketCubit({MarketRepository? marketRepository}) 
      : _marketRepository = marketRepository ?? MarketRepository(),
        super(MarketInitial());

  @override
  Stream<MarketState> mapEventToState(MarketEvent event) async* {
    if (event is LoadListings) {
      yield* _mapLoadListingsToState();
    } else if (event is AddListing) {
      yield* _mapAddListingToState(event);
    } else if (event is SearchListings) {
      yield* _mapSearchListingsToState(event);
    } else if (event is FilterListingsByCategory) {
      yield* _mapFilterListingsByCategoryToState(event);
    } else if (event is UpdateListingAvailability) {
      yield* _mapUpdateListingAvailabilityToState(event);
    } else if (event is DeleteListing) {
      yield* _mapDeleteListingToState(event);
    }
  }

  Stream<MarketState> _mapLoadListingsToState() async* {
    yield MarketLoading();
    
    try {
      final listings = await _marketRepository.getListings();
      yield MarketLoaded(listings: listings);
    } catch (e) {
      yield MarketError('Failed to load listings: $e');
    }
  }

  Stream<MarketState> _mapAddListingToState(AddListing event) async* {
    yield AddingListing();
    
    try {
      final newListing = await _marketRepository.addListing(event.listing);
      yield ListingAdded(newListing);
      
      // Reload listings to show the new one
      yield* _mapLoadListingsToState();
    } catch (e) {
      yield MarketError('Failed to add listing: $e');
    }
  }

  Stream<MarketState> _mapSearchListingsToState(SearchListings event) async* {
    if (event.query.isEmpty) {
      yield* _mapLoadListingsToState();
      return;
    }
    
    yield MarketLoading();
    
    try {
      final listings = await _marketRepository.searchListings(event.query);
      yield MarketLoaded(
        listings: listings,
        searchQuery: event.query,
      );
    } catch (e) {
      yield MarketError('Failed to search listings: $e');
    }
  }

  Stream<MarketState> _mapFilterListingsByCategoryToState(FilterListingsByCategory event) async* {
    yield MarketLoading();
    
    try {
      final listings = await _marketRepository.getListingsByCategory(event.category);
      yield MarketLoaded(
        listings: listings,
        selectedCategory: event.category,
      );
    } catch (e) {
      yield MarketError('Failed to filter listings: $e');
    }
  }

  Stream<MarketState> _mapUpdateListingAvailabilityToState(UpdateListingAvailability event) async* {
    yield UpdatingListing(event.listingId);
    
    try {
      await _marketRepository.updateListingAvailability(
        event.listingId,
        event.isAvailable,
      );
      yield ListingUpdated(event.listingId);
      
      // Reload listings to show updated state
      yield* _mapLoadListingsToState();
    } catch (e) {
      yield MarketError('Failed to update listing: $e');
    }
  }

  Stream<MarketState> _mapDeleteListingToState(DeleteListing event) async* {
    yield MarketLoading();
    
    try {
      await _marketRepository.deleteListing(event.listingId);
      
      // Reload listings to show updated state
      yield* _mapLoadListingsToState();
    } catch (e) {
      yield MarketError('Failed to delete listing: $e');
    }
  }
}
