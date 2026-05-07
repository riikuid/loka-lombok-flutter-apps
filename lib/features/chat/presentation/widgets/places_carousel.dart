import 'package:flutter/material.dart';
import 'package:loka_lombok/features/chat/models/place.dart';
import 'package:loka_lombok/features/chat/presentation/widgets/place_card.dart';

class PlacesCarousel extends StatelessWidget {
  final List<Place> places;
  const PlacesCarousel({super.key, required this.places});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 270,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: places.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, i) => PlaceCard(place: places[i]),
      ),
    );
  }
}
