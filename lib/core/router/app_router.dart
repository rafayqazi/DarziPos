import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/customers/screens/customers_screen.dart';
import '../../features/dashboard/screens/home_dashboard_screen.dart';
import '../../features/karigar/screens/karigar_screen.dart';
import '../../features/khata/screens/khata_profit_screen.dart';
import '../../features/khata/screens/pin_unlock_screen.dart';
import '../../features/inventory/screens/inventory_screen.dart';
import '../../features/measurements/screens/take_measurement_screen.dart';
import '../../features/onboarding/screens/language_selection_screen.dart';
import '../../features/onboarding/screens/quick_shop_setup_screen.dart';
import '../../features/orders/screens/new_order_screen.dart';
import '../../features/orders/screens/orders_screen.dart';
import '../../features/orders/screens/print_slip_screen.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../database/app_repository.dart';
import '../localization/app_strings.dart';
import '../security/pin_lock_service.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/home',
    redirect: (context, state) async {
      final settings = await ref
          .read(appRepositoryProvider)
          .ensureShopSettings();
      final isOnboarding =
          state.matchedLocation == '/onboarding/language' ||
          state.matchedLocation == '/onboarding/shop-setup';
      if (!settings.onboardingDone && !isOnboarding) {
        return '/onboarding/language';
      }
      if (state.matchedLocation == '/khata/unlock') return null;
      if (state.matchedLocation == '/khata' &&
          settings.pinEnabled &&
          !ref.read(khataUnlockedProvider)) {
        return '/khata/unlock?returnTo=%2Fkhata';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding/language',
        builder: (_, _) => const LanguageSelectionScreen(),
      ),
      GoRoute(
        path: '/onboarding/shop-setup',
        builder: (_, _) => const QuickShopSetupScreen(),
      ),
      GoRoute(
        path: '/orders/new',
        builder: (_, state) =>
            NewOrderScreen(customerId: state.uri.queryParameters['customerId']),
      ),
      GoRoute(
        path: '/orders/receipt',
        builder: (_, state) =>
            PrintSlipScreen(orderId: state.uri.queryParameters['orderId']),
      ),
      GoRoute(
        path: '/measurements/new',
        builder: (_, state) => TakeMeasurementScreen(
          customerId: state.uri.queryParameters['customerId'],
        ),
      ),
      GoRoute(path: '/inventory', builder: (_, _) => const InventoryScreen()),
      GoRoute(path: '/settings', builder: (_, _) => const SettingsScreen()),
      GoRoute(
        path: '/khata/unlock',
        builder: (_, state) => PinUnlockScreen(
          returnTo: state.uri.queryParameters['returnTo'] == '/khata'
              ? '/khata'
              : '/khata',
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _AppNavigationShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (_, _) => const HomeDashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/customers',
                builder: (_, _) => const CustomersScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/orders', builder: (_, _) => const OrdersScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/karigar',
                builder: (_, _) => const KarigarScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/khata',
                builder: (_, _) => const KhataProfitScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

class _AppNavigationShell extends StatelessWidget {
  const _AppNavigationShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final labels = [
      strings.home,
      strings.customers,
      strings.orders,
      strings.karigar,
      strings.khata,
    ];
    const icons = [
      Icons.home_outlined,
      Icons.people_outline,
      Icons.receipt_long_outlined,
      Icons.content_cut_outlined,
      Icons.account_balance_wallet_outlined,
    ];
    const selectedIcons = [
      Icons.home,
      Icons.people,
      Icons.receipt_long,
      Icons.content_cut,
      Icons.account_balance_wallet,
    ];

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: [
          for (var index = 0; index < labels.length; index++)
            NavigationDestination(
              icon: Icon(icons[index]),
              selectedIcon: Icon(selectedIcons[index]),
              label: labels[index],
            ),
        ],
      ),
    );
  }
}
