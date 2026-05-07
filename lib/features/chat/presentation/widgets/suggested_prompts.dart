import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loka_lombok/core/styles/colors.dart';

class SuggestedPrompts extends StatelessWidget {
  final void Function(String prompt) onTap;

  const SuggestedPrompts({super.key, required this.onTap});

  static const _prompts = [
    'Wisata dekat Pantai Kuta',
    'Air terjun di Lombok Utara',
    'Pantai untuk sunset',
    'Spot snorkeling Gili',
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.travel_explore_rounded,
                size: 48, color: AppColors.accent.withAlpha(180)),
            const SizedBox(height: 12),
            Text(
              'Tanya apa saja tentang wisata Lombok',
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: _prompts
                  .map(
                    (p) => ActionChip(
                      label: Text(p),
                      labelStyle: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        color: AppColors.accent,
                        fontWeight: FontWeight.w500,
                      ),
                      backgroundColor: AppColors.userBubble,
                      side: BorderSide(color: AppColors.accent.withAlpha(80)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      onPressed: () => onTap(p),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
