import 'package:go_router/go_router.dart';

import '../../core/theme/app_tokens.dart';
import '../../screens/camera/time_camera_screen.dart';
import '../../screens/collections/saved_collections_screen.dart';
import '../../screens/comparison/past_present_screen.dart';
import '../../screens/condition/condition_report_screen.dart';
import '../../screens/discover/discover_home_screen.dart';
import '../../screens/hidden/hidden_details_screen.dart';
import '../../screens/journeys/journeys_screen.dart';
import '../../screens/map/live_map_screen.dart';
import '../../screens/map/navigation_screen.dart';
import '../../screens/memories/memory_layers_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/pins/add_place_pin_screen.dart';
import '../../screens/place/place_profile_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../../screens/settings/settings_privacy_screen.dart';
import '../../screens/shell/app_shell.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/stories/story_vault_screen.dart';
import '../../screens/timeline/timeline_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (_, _) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (_, _) => const OnboardingScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => AppShell(navigationShell: shell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/discover',
              builder: (_, _) => const DiscoverHomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/map',
              builder: (_, _) => const LiveMapScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/journeys',
              builder: (_, _) => const JourneysScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/saved',
              builder: (_, _) => const SavedCollectionsScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/place/:slug',
      builder: (_, state) =>
          PlaceProfileScreen(slug: state.pathParameters['slug']!),
    ),
    GoRoute(
      path: '/camera/:slug',
      builder: (_, state) =>
          TimeCameraScreen(slug: state.pathParameters['slug']),
    ),
    GoRoute(
      path: '/comparison/:slug',
      builder: (_, state) =>
          PastPresentScreen(slug: state.pathParameters['slug']!),
    ),
    GoRoute(
      path: '/timeline/:slug',
      builder: (_, state) =>
          TimelineScreen(slug: state.pathParameters['slug']!),
    ),
    GoRoute(
      path: '/hidden/:slug',
      builder: (_, state) =>
          HiddenDetailsScreen(slug: state.pathParameters['slug']!),
    ),
    GoRoute(
      path: '/memories/:slug',
      builder: (_, state) =>
          MemoryLayersScreen(slug: state.pathParameters['slug']!),
    ),
    GoRoute(
      path: '/condition/:slug',
      builder: (_, state) =>
          ConditionReportScreen(slug: state.pathParameters['slug']!),
    ),
    GoRoute(
      path: '/stories',
      builder: (_, _) => const StoryVaultScreen(),
    ),
    GoRoute(
      path: '/story/:id',
      builder: (_, state) => StoryDetailScreen(
        storyId: int.tryParse(state.pathParameters['id'] ?? '') ?? 1,
      ),
    ),
    GoRoute(
      path: '/journey/:id',
      builder: (_, state) => JourneyDetailScreen(
        journeyId: int.tryParse(state.pathParameters['id'] ?? '') ?? 1,
      ),
    ),
    GoRoute(
      path: '/navigate',
      builder: (_, state) {
        final qp = state.uri.queryParameters;
        return NavigationScreen(
          destLat: double.tryParse(qp['lat'] ?? '') ?? AppConfig.defaultLat,
          destLng: double.tryParse(qp['lng'] ?? '') ?? AppConfig.defaultLng,
          destName: qp['name'] ?? 'Destination',
        );
      },
    ),
    GoRoute(
      path: '/add-pin',
      builder: (_, _) => const AddPlacePinScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (_, _) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (_, _) => const SettingsPrivacyScreen(),
    ),
    GoRoute(
      path: '/authenticity',
      builder: (_, state) => AuthenticityCenterScreen(
        placeId: int.tryParse(state.uri.queryParameters['placeId'] ?? ''),
      ),
    ),
  ],
);
