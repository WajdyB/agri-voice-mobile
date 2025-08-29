import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:agri_voice/src/constants/colors.dart';
import 'package:agri_voice/src/constants/app_constants.dart';
import 'package:agri_voice/src/business_logic/cubit/learn_cubit/learn_cubit.dart';
import 'package:agri_voice/src/presentation/screens/learn/tutorial_detail_screen.dart';
import 'package:agri_voice/src/presentation/widgets/app_button.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({Key? key}) : super(key: key);

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _categories = [
    'Tous',
    'Soil Management',
    'Irrigation',
    'Pest Management',
    'Crop Management',
    'Post-Harvest',
  ];

  @override
  void initState() {
    super.initState();
    context.read<LearnCubit>().add(LoadTutorials());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (query.isEmpty) {
      context.read<LearnCubit>().add(LoadTutorials());
    } else {
      context.read<LearnCubit>().add(SearchTutorials(query));
    }
  }

  void _onCategorySelected(String category) {
    if (category == 'Tous') {
      context.read<LearnCubit>().add(LoadTutorials());
    } else {
      context.read<LearnCubit>().add(FilterTutorialsByCategory(category));
    }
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
                    'Centre d\'Apprentissage',
                    style: GoogleFonts.roboto(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppConstants.smallPadding),
                  Text(
                    'Découvrez des tutoriels agricoles pour améliorer vos compétences',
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
                  hintText: 'Rechercher des tutoriels...',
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
            
            // Category filter
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppConstants.largePadding),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  return BlocBuilder<LearnCubit, LearnState>(
                    builder: (context, state) {
                      final isSelected = state is LearnLoaded && 
                          state.selectedCategory == category ||
                          (category == 'Tous' && state is LearnLoaded && 
                           state.selectedCategory == null);
                      
                      return Container(
                        margin: const EdgeInsets.only(right: AppConstants.smallPadding),
                        child: FilterChip(
                          label: Text(
                            category,
                            style: GoogleFonts.roboto(
                              color: isSelected ? AppColors.surface : AppColors.textPrimary,
                              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                            ),
                          ),
                          selected: isSelected,
                          onSelected: (_) => _onCategorySelected(category),
                          backgroundColor: AppColors.surface,
                          selectedColor: AppColors.primary,
                          checkmarkColor: AppColors.surface,
                          side: BorderSide(
                            color: isSelected ? AppColors.primary : AppColors.border,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            
            const SizedBox(height: AppConstants.defaultPadding),
            
            // Tutorials list
            Expanded(
              child: BlocBuilder<LearnCubit, LearnState>(
                builder: (context, state) {
                  if (state is LearnInitial || state is LearnLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  } else if (state is LearnError) {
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
                              context.read<LearnCubit>().add(LoadTutorials());
                            },
                            isOutlined: true,
                          ),
                        ],
                      ),
                    );
                  } else if (state is LearnLoaded) {
                    if (state.tutorials.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.school_outlined,
                              size: 64,
                              color: AppColors.textLight,
                            ),
                            const SizedBox(height: AppConstants.defaultPadding),
                            Text(
                              'Aucun tutoriel trouvé',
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
                                  : 'Les tutoriels seront bientôt disponibles',
                              style: GoogleFonts.roboto(
                                color: AppColors.textSecondary,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    }
                    
                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: AppConstants.largePadding),
                      itemCount: state.tutorials.length,
                      itemBuilder: (context, index) {
                        final tutorial = state.tutorials[index];
                        return TutorialCard(
                          tutorial: tutorial,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TutorialDetailScreen(tutorial: tutorial),
                              ),
                            );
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
    );
  }
}

class TutorialCard extends StatelessWidget {
  final tutorial;
  final VoidCallback onTap;

  const TutorialCard({
    Key? key,
    required this.tutorial,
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
                // Thumbnail
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                  child: Container(
                    width: 80,
                    height: 60,
                    color: AppColors.background,
                    child: tutorial.thumbnailUrl.startsWith('http')
                        ? Image.network(
                            tutorial.thumbnailUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(
                                Icons.video_library,
                                color: AppColors.primary,
                                size: 32,
                              );
                            },
                          )
                        : Icon(
                            Icons.video_library,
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
                        tutorial.title,
                        style: GoogleFonts.roboto(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: AppConstants.smallPadding),
                      Text(
                        tutorial.description,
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
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppConstants.smallPadding,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              tutorial.category,
                              style: GoogleFonts.roboto(
                                fontSize: 12,
                                color: AppColors.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppConstants.smallPadding),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppConstants.smallPadding,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.secondary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              tutorial.difficulty,
                              style: GoogleFonts.roboto(
                                fontSize: 12,
                                color: AppColors.secondary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const Spacer(),
                          if (tutorial.isDownloaded)
                            Icon(
                              Icons.download_done,
                              color: AppColors.success,
                              size: 20,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Duration and arrow
                Column(
                  children: [
                    Text(
                      _formatDuration(tutorial.duration),
                      style: GoogleFonts.roboto(
                        fontSize: 12,
                        color: AppColors.textLight,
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

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }
}
