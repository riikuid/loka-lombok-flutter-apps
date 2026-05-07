import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loka_lombok/core/styles/colors.dart';
import 'package:loka_lombok/core/utils/maps_launcher.dart';
import 'package:loka_lombok/features/chat/models/place.dart';
import 'package:shimmer/shimmer.dart';

class PlaceCard extends StatelessWidget {
  final Place place;
  const PlaceCard({super.key, required this.place});

  String _formatReviews(int? count) {
    if (count == null) return '';
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k';
    }
    return count.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 10,
            child: _buildImage(),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.name,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  if (place.rating != null)
                    Row(
                      children: [
                        const Icon(Icons.star_rounded,
                            size: 14, color: Colors.amber),
                        const SizedBox(width: 3),
                        Text(
                          '${place.rating!.toStringAsFixed(1)} · ${_formatReviews(place.numberOfReviews)} review',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            child: SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => openGoogleMaps(place.name),
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.userBubble,
                  foregroundColor: AppColors.accent,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'Buka Maps',
                  style: GoogleFonts.plusJakartaSans(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage() {
    if (place.photos.isEmpty) {
      return Container(
        color: AppColors.cardBorder,
        child: const Center(
          child: Icon(Icons.image_outlined,
              size: 40, color: AppColors.textSecondary),
        ),
      );
    }
    return Image.network(
      place.photos.first,
      fit: BoxFit.cover,
      loadingBuilder: (_, child, progress) {
        if (progress == null) return child;
        return Shimmer.fromColors(
          baseColor: AppColors.cardBorder,
          highlightColor: Colors.white,
          child: Container(color: AppColors.cardBorder),
        );
      },
      errorBuilder: (_, __, ___) => Container(
        color: AppColors.cardBorder,
        child: const Center(
          child: Icon(Icons.image_outlined,
              size: 40, color: AppColors.textSecondary),
        ),
      ),
    );
  }
}
