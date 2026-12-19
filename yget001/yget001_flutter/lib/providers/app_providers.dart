import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yget001_client/yget001_client.dart';

import '../repositories/heritage_repositories.dart';
import '../services/device_location_service.dart';

// Repositories
final heritageRepoProvider = Provider<HeritageRepository>(
  (ref) => HeritageRepository(serverpodClient),
);
final mapEmergencyRepoProvider = Provider<MapAndEmergencyRepository>(
  (ref) => MapAndEmergencyRepository(serverpodClient),
);
final contentRepoProvider = Provider<ContentAndCommunityRepository>(
  (ref) => ContentAndCommunityRepository(serverpodClient),
);
final journeyRepoProvider = Provider<JourneyAndCollectionRepository>(
  (ref) => JourneyAndCollectionRepository(serverpodClient),
);
final civicGuideRepoProvider = Provider<CivicAndGuideRepository>(
  (ref) => CivicAndGuideRepository(serverpodClient),
);

// App preferences
class AppSettingsState {
  const AppSettingsState({
    this.reduceEffects = false,
    this.onboardingCompleted = false,
    this.selectedLanguage = 'en',
  });

  final bool reduceEffects;
  final bool onboardingCompleted;
  final String selectedLanguage;

  AppSettingsState copyWith({
    bool? reduceEffects,
    bool? onboardingCompleted,
    String? selectedLanguage,
  }) =>
      AppSettingsState(
        reduceEffects: reduceEffects ?? this.reduceEffects,
        onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
        selectedLanguage: selectedLanguage ?? this.selectedLanguage,
      );
}

class AppSettingsNotifier extends StateNotifier<AppSettingsState> {
  AppSettingsNotifier() : super(const AppSettingsState()) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = AppSettingsState(
      reduceEffects: prefs.getBool('reduce_effects') ?? false,
      onboardingCompleted: prefs.getBool('onboarding_completed') ?? false,
      selectedLanguage: prefs.getString('guide_language') ?? 'en',
    );
  }

  Future<void> setReduceEffects(bool value) async {
    state = state.copyWith(reduceEffects: value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('reduce_effects', value);
  }

  Future<void> completeOnboarding() async {
    state = state.copyWith(onboardingCompleted: true);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_completed', true);
  }

  Future<void> setGuideLanguage(String lang) async {
    state = state.copyWith(selectedLanguage: lang);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('guide_language', lang);
  }
}

final appSettingsProvider =
    StateNotifierProvider<AppSettingsNotifier, AppSettingsState>(
  (ref) => AppSettingsNotifier(),
);

// Device Location
final currentLocationProvider = FutureProvider<LocationSnapshot>(
  (ref) => DeviceLocationService.resolveCurrentLocation(),
);

// Search / filter state on Discover
final placeSearchQueryProvider = StateProvider<String>((ref) => '');
final placeCategoryFilterProvider = StateProvider<String>((ref) => 'All');

// Places list
final placesProvider = FutureProvider<PaginatedPlacesDto>((ref) async {
  final repo = ref.watch(heritageRepoProvider);
  final loc = await ref.watch(currentLocationProvider.future);
  final query = ref.watch(placeSearchQueryProvider);
  final category = ref.watch(placeCategoryFilterProvider);
  return repo.listPlaces(
    query: query.isEmpty ? null : query,
    category: category == 'All' ? null : category,
    lat: loc.latitude,
    lng: loc.longitude,
  );
});

final dailyTimeCapsuleProvider = FutureProvider<DailyTimeCapsuleDto?>(
  (ref) => ref.watch(heritageRepoProvider).getDailyTimeCapsule(),
);

final recommendationsProvider = FutureProvider<List<RecommendationDto>>((ref) async {
  final loc = await ref.watch(currentLocationProvider.future);
  return ref.watch(heritageRepoProvider).getRecommendations(
        lat: loc.latitude,
        lng: loc.longitude,
      );
});

final placeBundleProvider =
    FutureProvider.family<PlaceBundleDto, String>((ref, slug) async {
  final loc = await ref.watch(currentLocationProvider.future);
  return ref.watch(heritageRepoProvider).getPlaceBundle(
        slug,
        lat: loc.latitude,
        lng: loc.longitude,
      );
});

final storiesProvider = FutureProvider.family<PaginatedStoriesDto, StoryCategory?>(
  (ref, category) => ref.watch(contentRepoProvider).listStories(category: category),
);

final journeysProvider = FutureProvider<List<Journey>>(
  (ref) => ref.watch(journeyRepoProvider).listJourneys(),
);

final emergencyNumbersProvider = FutureProvider<List<EmergencyNumberDto>>(
  (ref) => ref.watch(mapEmergencyRepoProvider).getEmergencyNumbers(),
);

final emergencyServicesProvider = FutureProvider<EmergencyResponseDto>((ref) async {
  final loc = await ref.watch(currentLocationProvider.future);
  return ref.watch(mapEmergencyRepoProvider).getNearbyEmergencyServices(
        lat: loc.latitude,
        lng: loc.longitude,
      );
});

final authenticityAssetsProvider = FutureProvider.family<List<HistoricalAsset>, int?>(
  (ref, placeId) => ref.watch(heritageRepoProvider).getAuthenticityAssets(placeId: placeId),
);

final selectedAuthorityPlaceIdProvider = StateProvider<int?>((ref) => null);
final authorityPanelOpenProvider = StateProvider<bool>((ref) => false);

final serverHealthProvider = FutureProvider<AppHealthStatus>(
  (ref) => ref.watch(heritageRepoProvider).ping(),
);
