import 'package:agri_voice/src/data/models/listing.dart';

class MarketRepository {
  // In-memory storage for demo purposes
  static final List<Listing> _listings = [
    Listing(
      id: '1',
      produceType: 'Fresh Tomatoes',
      quantity: 25.0,
      quantityUnit: 'kg',
      price: 2.50,
      priceUnit: 'EUR',
      userName: 'Marie Dupont',
      cooperativeName: 'Coopérative des Femmes Agricoles',
      description: 'Fresh, organic tomatoes harvested this morning. Perfect for salads, cooking, or canning.',
      imageUrl: 'https://images.unsplash.com/photo-1546094096-0df4bcaaa337?w=400&h=300&fit=crop',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      expiryDate: DateTime.now().add(const Duration(days: 7)),
      location: 'Village de Saint-Martin, 15km from city center',
    ),
    Listing(
      id: '2',
      produceType: 'Organic Carrots',
      quantity: 15.0,
      quantityUnit: 'kg',
      price: 1.80,
      priceUnit: 'EUR',
      userName: 'Sophie Martin',
      cooperativeName: 'Coopérative des Femmes Agricoles',
      description: 'Sweet, crunchy organic carrots. Great for juicing, cooking, or raw consumption.',
      imageUrl: 'https://images.unsplash.com/photo-1447175008436-170170e88629?w=400&h=300&fit=crop',
      createdAt: DateTime.now().subtract(const Duration(hours: 4)),
      expiryDate: DateTime.now().add(const Duration(days: 14)),
      location: 'Ferme de la Vallée, 8km from city center',
    ),
    Listing(
      id: '3',
      produceType: 'Fresh Lettuce',
      quantity: 8.0,
      quantityUnit: 'kg',
      price: 3.20,
      priceUnit: 'EUR',
      userName: 'Claire Dubois',
      cooperativeName: 'Coopérative des Femmes Agricoles',
      description: 'Crisp, fresh lettuce heads. Perfect for salads and sandwiches.',
      imageUrl: 'https://images.unsplash.com/photo-1622206151226-18ca2c9ab4a1?w=400&h=300&fit=crop',
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      expiryDate: DateTime.now().add(const Duration(days: 5)),
      location: 'Jardin de Claire, 12km from city center',
    ),
    Listing(
      id: '4',
      produceType: 'Green Bell Peppers',
      quantity: 12.0,
      quantityUnit: 'kg',
      price: 2.80,
      priceUnit: 'EUR',
      userName: 'Isabelle Moreau',
      cooperativeName: 'Coopérative des Femmes Agricoles',
      description: 'Fresh green bell peppers. Ideal for stuffing, grilling, or adding to dishes.',
      imageUrl: 'https://images.unsplash.com/photo-1525609004556-c46c7d6cf023?w=400&h=300&fit=crop',
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      expiryDate: DateTime.now().add(const Duration(days: 10)),
      location: 'Potager d\'Isabelle, 6km from city center',
    ),
    Listing(
      id: '5',
      produceType: 'Fresh Basil',
      quantity: 2.0,
      quantityUnit: 'kg',
      price: 4.50,
      priceUnit: 'EUR',
      userName: 'Anne Rousseau',
      cooperativeName: 'Coopérative des Femmes Agricoles',
      description: 'Aromatic fresh basil. Perfect for pesto, Italian dishes, or garnishing.',
      imageUrl: 'https://images.unsplash.com/photo-1618377382884-c6d0d47b916c?w=400&h=300&fit=crop',
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      expiryDate: DateTime.now().add(const Duration(days: 3)),
      location: 'Herbes d\'Anne, 9km from city center',
    ),
  ];
  
  // Get all listings
  Future<List<Listing>> getListings() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));
    return List.from(_listings);
  }
  
  // Add new listing
  Future<Listing> addListing(Listing listing) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Generate new ID
    final newId = (_listings.length + 1).toString();
    final newListing = listing.copyWith(
      id: newId,
      createdAt: DateTime.now(),
      expiryDate: DateTime.now().add(const Duration(days: 14)),
    );
    
    _listings.add(newListing);
    return newListing;
  }
  
  // Get listing by ID
  Future<Listing?> getListingById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _listings.firstWhere((listing) => listing.id == id);
    } catch (e) {
      return null;
    }
  }
  
  // Search listings
  Future<List<Listing>> searchListings(String query) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final lowercaseQuery = query.toLowerCase();
    
    return _listings.where((listing) {
      return listing.produceType.toLowerCase().contains(lowercaseQuery) ||
             listing.description.toLowerCase().contains(lowercaseQuery) ||
             listing.userName.toLowerCase().contains(lowercaseQuery) ||
             listing.location.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }
  
  // Get listings by category (produce type)
  Future<List<Listing>> getListingsByCategory(String category) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final lowercaseCategory = category.toLowerCase();
    
    return _listings.where((listing) {
      return listing.produceType.toLowerCase().contains(lowercaseCategory);
    }).toList();
  }
  
  // Update listing availability
  Future<void> updateListingAvailability(String id, bool isAvailable) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    final index = _listings.indexWhere((listing) => listing.id == id);
    if (index != -1) {
      _listings[index] = _listings[index].copyWith(isAvailable: isAvailable);
    }
  }
  
  // Delete listing
  Future<void> deleteListing(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _listings.removeWhere((listing) => listing.id == id);
  }
  
  // Get user's listings
  Future<List<Listing>> getUserListings(String userName) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _listings.where((listing) => listing.userName == userName).toList();
  }
}
