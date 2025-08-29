import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:agri_voice/src/constants/colors.dart';
import 'package:agri_voice/src/constants/app_constants.dart';
import 'package:agri_voice/src/business_logic/cubit/market_cubit/market_cubit.dart';
import 'package:agri_voice/src/presentation/screens/market/add_listing_screen.dart';
import 'package:agri_voice/src/presentation/widgets/app_button.dart';

class MarketScreen extends StatefulWidget {
  const MarketScreen({Key? key}) : super(key: key);

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<MarketCubit>().add(LoadListings());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (query.isEmpty) {
      context.read<MarketCubit>().add(LoadListings());
    } else {
      context.read<MarketCubit>().add(SearchListings(query));
    }
  }

  void _showAddListing() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddListingScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(AppConstants.largePadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Marché Coopératif',
                    style: GoogleFonts.roboto(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppConstants.smallPadding),
                  Text(
                    'Achetez et vendez des produits frais avec votre coopérative',
                    style: GoogleFonts.roboto(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            
            // Search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppConstants.largePadding),
              child: TextField(
                controller: _searchController,
                onChanged: _onSearchChanged,
                decoration: InputDecoration(
                  hintText: 'Rechercher des produits...',
                  hintStyle: GoogleFonts.roboto(color: AppColors.textLight),
                  prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
                  filled: true,
                  fillColor: AppColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.defaultPadding,
                    vertical: AppConstants.defaultPadding,
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: AppConstants.defaultPadding),
            
            // Listings
            Expanded(
              child: BlocBuilder<MarketCubit, MarketState>(
                builder: (context, state) {
                  if (state is MarketInitial || state is MarketLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  } else if (state is MarketError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64,
                            color: AppColors.error,
                          ),
                          const SizedBox(height: AppConstants.defaultPadding),
                          Text(
                            'Erreur lors du chargement',
                            style: GoogleFonts.roboto(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: AppConstants.smallPadding),
                          Text(
                            state.message,
                            style: GoogleFonts.roboto(
                              color: AppColors.textSecondary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: AppConstants.defaultPadding),
                          AppButton(
                            text: 'Réessayer',
                            onPressed: () {
                              context.read<MarketCubit>().add(LoadListings());
                            },
                            isOutlined: true,
                          ),
                        ],
                      ),
                    );
                  } else if (state is MarketLoaded) {
                    if (state.listings.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.store_outlined,
                              size: 64,
                              color: AppColors.textLight,
                            ),
                            const SizedBox(height: AppConstants.defaultPadding),
                            Text(
                              'Aucun produit disponible',
                              style: GoogleFonts.roboto(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: AppConstants.smallPadding),
                            Text(
                              state.searchQuery != null
                                  ? 'Essayez de modifier vos critères de recherche'
                                  : 'Soyez le premier à ajouter un produit !',
                              style: GoogleFonts.roboto(
                                color: AppColors.textSecondary,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            if (state.searchQuery == null) ...[
                              const SizedBox(height: AppConstants.defaultPadding),
                              AppButton(
                                text: 'Ajouter un Produit',
                                onPressed: _showAddListing,
                                icon: Icons.add,
                              ),
                            ],
                          ],
                        ),
                      );
                    }
                    
                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: AppConstants.largePadding),
                      itemCount: state.listings.length,
                      itemBuilder: (context, index) {
                        final listing = state.listings[index];
                        return ListingCard(
                          listing: listing,
                          onTap: () {
                            _showListingDetails(context, listing);
                          },
                        );
                      },
                    );
                  }
                  
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddListing,
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.surface,
        icon: const Icon(Icons.add),
        label: Text(
          'Ajouter',
          style: GoogleFonts.roboto(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  void _showListingDetails(BuildContext context, listing) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            // Handle bar
            Container(
              margin: const EdgeInsets.only(top: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppConstants.largePadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                      child: Container(
                        width: double.infinity,
                        height: 200,
                        color: AppColors.background,
                        child: listing.imageUrl.startsWith('http')
                            ? Image.network(
                                listing.imageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Icon(
                                    Icons.image,
                                    color: AppColors.primary,
                                    size: 64,
                                  );
                                },
                              )
                            : Icon(
                                Icons.image,
                                color: AppColors.primary,
                                size: 64,
                              ),
                      ),
                    ),
                    
                    const SizedBox(height: AppConstants.largePadding),
                    
                    // Product title and price
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            listing.produceType,
                            style: GoogleFonts.roboto(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppConstants.defaultPadding,
                            vertical: AppConstants.smallPadding,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                          ),
                          child: Text(
                            '${listing.price} ${listing.priceUnit}',
                            style: GoogleFonts.roboto(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.surface,
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: AppConstants.defaultPadding),
                    
                    // Quantity and seller info
                    Row(
                      children: [
                        Icon(
                          Icons.scale,
                          color: AppColors.textSecondary,
                          size: 20,
                        ),
                        const SizedBox(width: AppConstants.smallPadding),
                        Text(
                          '${listing.quantity} ${listing.quantityUnit}',
                          style: GoogleFonts.roboto(
                            fontSize: 16,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.person,
                          color: AppColors.textSecondary,
                          size: 20,
                        ),
                        const SizedBox(width: AppConstants.smallPadding),
                        Text(
                          listing.userName,
                          style: GoogleFonts.roboto(
                            fontSize: 16,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: AppConstants.defaultPadding),
                    
                    // Description
                    Text(
                      'Description',
                      style: GoogleFonts.roboto(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppConstants.smallPadding),
                    Text(
                      listing.description,
                      style: GoogleFonts.roboto(
                        fontSize: 16,
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
                    ),
                    
                    const SizedBox(height: AppConstants.largePadding),
                    
                    // Location and expiry
                    Container(
                      padding: const EdgeInsets.all(AppConstants.defaultPadding),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.location_on,
                                color: AppColors.primary,
                                size: 20,
                              ),
                              const SizedBox(width: AppConstants.smallPadding),
                              Expanded(
                                child: Text(
                                  listing.location,
                                  style: GoogleFonts.roboto(
                                    fontSize: 14,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppConstants.smallPadding),
                          Row(
                            children: [
                              Icon(
                                Icons.schedule,
                                color: AppColors.warning,
                                size: 20,
                              ),
                              const SizedBox(width: AppConstants.smallPadding),
                              Text(
                                'Expire le ${_formatDate(listing.expiryDate)}',
                                style: GoogleFonts.roboto(
                                  fontSize: 14,
                                  color: AppColors.warning,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: AppConstants.largePadding),
                    
                    // Action buttons
                    Row(
                      children: [
                        Expanded(
                          child: AppButton(
                            text: 'Contacter',
                            onPressed: () {
                              _showContactDialog(context, listing);
                            },
                            icon: Icons.message,
                            isOutlined: true,
                          ),
                        ),
                        const SizedBox(width: AppConstants.defaultPadding),
                        Expanded(
                          child: AppButton(
                            text: 'Réserver',
                            onPressed: () {
                              _showReservationDialog(context, listing);
                            },
                            icon: Icons.shopping_cart,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _showContactDialog(BuildContext context, listing) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Contacter le vendeur',
          style: GoogleFonts.roboto(
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        content: Text(
          'Fonctionnalité de contact à implémenter.\n\n'
          'Vous pourrez bientôt contacter ${listing.userName} directement depuis l\'application.',
          style: GoogleFonts.roboto(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Fermer',
              style: GoogleFonts.roboto(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }

  void _showReservationDialog(BuildContext context, listing) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Réserver le produit',
          style: GoogleFonts.roboto(
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        content: Text(
          'Fonctionnalité de réservation à implémenter.\n\n'
          'Vous pourrez bientôt réserver ${listing.produceType} et organiser la livraison.',
          style: GoogleFonts.roboto(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Fermer',
              style: GoogleFonts.roboto(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}

class ListingCard extends StatelessWidget {
  final listing;
  final VoidCallback onTap;

  const ListingCard({
    Key? key,
    required this.listing,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.defaultPadding),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.border.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            child: Row(
              children: [
                // Product image
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                  child: Container(
                    width: 80,
                    height: 80,
                    color: AppColors.background,
                    child: listing.imageUrl.startsWith('http')
                        ? Image.network(
                            listing.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(
                                Icons.image,
                                color: AppColors.primary,
                                size: 32,
                              );
                            },
                          )
                        : Icon(
                            Icons.image,
                            color: AppColors.primary,
                            size: 32,
                          ),
                  ),
                ),
                
                const SizedBox(width: AppConstants.defaultPadding),
                
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        listing.produceType,
                        style: GoogleFonts.roboto(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: AppConstants.smallPadding),
                      Text(
                        listing.description,
                        style: GoogleFonts.roboto(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: AppConstants.smallPadding),
                      Row(
                        children: [
                          Icon(
                            Icons.person,
                            color: AppColors.textLight,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            listing.userName,
                            style: GoogleFonts.roboto(
                              fontSize: 12,
                              color: AppColors.textLight,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${listing.quantity} ${listing.quantityUnit}',
                            style: GoogleFonts.roboto(
                              fontSize: 12,
                              color: AppColors.textLight,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Price
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${listing.price} ${listing.priceUnit}',
                      style: GoogleFonts.roboto(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: AppConstants.smallPadding),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.textLight,
                      size: 16,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
