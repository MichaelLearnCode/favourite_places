import 'package:favorite_places/models/place.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PlaceNotifier extends Notifier<List<Place>> {
  @override
  List<Place> build() => [];

  void addPlace(Place place) {
    state = [...state, place];
  }
}

final PlaceProvider = NotifierProvider<PlaceNotifier, List<Place>>(
  PlaceNotifier.new,
);
