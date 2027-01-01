import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/database/app_repository.dart';
import '../../core/security/app_session.dart';
import '../../core/theme/app_colors.dart';

class AppShellScope extends InheritedWidget {
  const AppShellScope({
    required this.onOpenDrawer,
    required super.child,
    super.key,
  });

  final VoidCallback onOpenDrawer;

  static VoidCallback? maybeOpenDrawer(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppShellScope>()?.onOpenDrawer;

  @override
  bool updateShouldNotify(AppShellScope oldWidget) =>
      onOpenDrawer != oldWidget.onOpenDrawer;
}

class AppSidebarDrawer extends ConsumerWidget {
  const AppSidebarDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(shopSettingsProvider).value;
    final shopName = settings?.shopName.trim();
    final phone = settings?.phone.trim() ?? '';
    final initials = _initials(shopName);

    return Drawer(
      width: 304,
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.primarySoft,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.primary.withValues(alpha: 0.15),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              child: Text(
                                initials,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    shopName?.isNotEmpty == true
                                        ? shopName!
                                        : 'DarziPOS',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  if (phone.isNotEmpty)
                                    Text(
                                      phone,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall,
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(99),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.circle,
                                size: 9,
                                color: Color(0xFF16A34A),
                              ),
                              const SizedBox(width: 6),
                              SizedBox(
                                width: 180,
                                child: Text(
                                  _backupLabel(settings?.lastBackupAt),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        color: const Color(0xFF15803D),
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  _SectionLabel('Workshop & Alerts'),
                  _DestinationTile(
                    icon: Icons.dashboard_outlined,
                    label: 'Home Dashboard',
                    route: '/home',
                  ),
                  _DestinationTile(
                    icon: Icons.people_outline,
                    label: 'Customers',
                    route: '/customers',
                  ),
                  _DestinationTile(
                    icon: Icons.receipt_long_outlined,
                    label: 'Orders',
                    route: '/orders',
                  ),
                  _DestinationTile(
                    icon: Icons.content_cut_outlined,
                    label: 'Karigar',
                    route: '/karigar',
                  ),
                  const Divider(height: 20),
                  _SectionLabel('Shop Tools'),
                  _DestinationTile(
                    icon: Icons.inventory_2_outlined,
                    label: 'Material & Lace Stock',
                    route: '/inventory',
                  ),
                  _DestinationTile(
                    icon: Icons.straighten_outlined,
                    label: 'Take Measurement',
                    route: '/measurements/new',
                  ),
                  _DestinationTile(
                    icon: Icons.add_circle_outline,
                    label: 'New Order',
                    route: '/orders/new',
                  ),
                  const Divider(height: 20),
                  _SectionLabel('Print, Backup & Preferences'),
                  _DestinationTile(
                    icon: Icons.account_balance_wallet_outlined,
                    label: 'Khata & Profit',
                    route: '/khata',
                  ),
                  _DestinationTile(
                    icon: Icons.settings_outlined,
                    label: 'Settings & Backup',
                    route: '/settings',
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'DarziPOS v1.0 • Offline',
                    style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                  ),
                  if (settings?.authPasswordHash != null) ...[
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () async {
                          final router = GoRouter.of(context);
                          final account = await ref
                              .read(appRepositoryProvider)
                              .ensureShopSettings();
                          if (!context.mounted) return;
                          ref.read(appSessionProvider.notifier).signOut();
                          router.go(
                            account.appPinHash == null
                                ? '/auth/login'
                                : '/auth/pin',
                          );
                        },
                        icon: const Icon(Icons.lock_outline, size: 18),
                        label: const Text('Lock App'),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () {
                          final router = GoRouter.of(context);
                          ref.read(appSessionProvider.notifier).signOut();
                          router.go('/auth/login');
                        },
                        icon: const Icon(Icons.logout, size: 18),
                        label: const Text('Logout'),
                        style: TextButton.styleFrom(
                          foregroundColor: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _initials(String? shopName) {
    if (shopName == null || shopName.isEmpty) return 'DP';
    return shopName
        .split(RegExp(r'\s+'))
        .take(2)
        .map((word) => word.substring(0, 1).toUpperCase())
        .join();
  }

  static String _backupLabel(DateTime? lastBackup) {
    if (lastBackup == null) return '100% Offline • Saved on device';
    final elapsed = DateTime.now().difference(lastBackup);
    final age = elapsed.inMinutes < 60
        ? '${elapsed.inMinutes}m ago'
        : elapsed.inHours < 24
        ? '${elapsed.inHours}h ago'
        : '${elapsed.inDays}d ago';
    return '100% Offline • Backup: $age';
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
      child: Text(
        label.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: const Color(0xFF64748B),
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

class _DestinationTile extends StatelessWidget {
  const _DestinationTile({
    required this.icon,
    required this.label,
    required this.route,
  });

  final IconData icon;
  final String label;
  final String route;

  @override
  Widget build(BuildContext context) {
    final isSelected = GoRouterState.of(context).matchedLocation == route;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: ListTile(
        dense: true,
        visualDensity: VisualDensity.compact,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        selected: isSelected,
        selectedTileColor: AppColors.primarySoft,
        selectedColor: AppColors.primary,
        leading: Icon(icon, size: 21),
        title: Text(label, style: const TextStyle(fontSize: 14)),
        onTap: () {
          Navigator.pop(context);
          context.go(route);
        },
      ),
    );
  }
}
