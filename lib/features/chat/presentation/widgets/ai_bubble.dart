import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loka_lombok/core/styles/colors.dart';
import 'package:loka_lombok/features/chat/models/place.dart';
import 'package:loka_lombok/features/chat/presentation/widgets/places_carousel.dart';

class AiBubble extends StatelessWidget {
  final String answer;
  final List<Place> places;

  const AiBubble({
    super.key,
    required this.answer,
    required this.places,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.85,
          ),
          margin: const EdgeInsets.only(left: 16, right: 16, top: 4, bottom: 4),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.aiBubble,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: MarkdownBody(
            data: answer,
            styleSheet: MarkdownStyleSheet(
              p: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                color: AppColors.textPrimary,
                height: 1.5,
              ),
              strong: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
              listBullet: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                color: AppColors.accent,
              ),
              blockSpacing: 8,
            ),
          ),
        ),
        if (places.isNotEmpty) PlacesCarousel(places: places),
      ],
    );
  }
}
