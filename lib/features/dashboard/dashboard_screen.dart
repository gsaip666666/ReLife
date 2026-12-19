import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/component_card.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/location_picker_sheet.dart';
import '../../core/widgets/relife_logo.dart';
import '../../core/widgets/section_header.dart';
import '../../domain/models/electronics_specs.dart';
import '../../state/app_scope.dart';
import '../component_detail/component_detail_screen.dart';
import '../scan/scan_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _openScan() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const ScanScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final user = state.currentUser!;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: state.refreshAll,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
            children: [
              // Brand + Location Row
              Row(
                children: [
                  const RelifeBrandHeader(logoSize: 26, fontSize: 19),
                  const Spacer(),
                  InkWell(
                    onTap: () => showLocationPickerSheet(context),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceSubtle,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            state.activeLocation.isLiveGps
                                ? Icons.my_location_rounded
                                : Icons.location_on_outlined,
                            size: 14,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            state.activeLocation.locality,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.navy,
                            ),
                          ),
                          const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            size: 15,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Welcome Heading
              Text(
                'Welcome, ${user.name.split(' ').first}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(
                'Find electrically compatible parts or list unused electronics near ${state.activeLocation.locality}.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),

              // Unverified Contact Notice (Honest Verification Flow)
              if (!user.isContactVerified) ...[
                Container(
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: AppColors.cyanSoft,
                    borderRadius: BorderRadius.circular(14),
                    border:
                        Border.all(color: AppColors.cyanAccent.withAlpha(110)),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.mark_email_unread_outlined,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Verify your email/phone to build provider trust.',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.navy,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => state.setTabIndex(4),
                        child: const Text('Verify'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
              ],

              // Search Bar
              TextField(
                controller: _searchCtrl,
                textInputAction: TextInputAction.search,
                onSubmitted: (val) => state.openDiscoverWithQuery(val),
                decoration: InputDecoration(
                  hintText: 'Search DDR4 RAM, 12V PSU, 65W USB-C, 120mm fan...',
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppColors.inkMuted,
                  ),
                  suffixIcon: IconButton(
                    icon: const Icon(
                      Icons.tune_rounded,
                      color: AppColors.primary,
                    ),
                    onPressed: () =>
                        state.openDiscoverWithQuery(_searchCtrl.text),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Scan Component Hero CTA
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.navy, AppColors.primary],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white.withAlpha(28),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: const Icon(
                            Icons.photo_camera_outlined,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Scan an Electronic Component',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Capture a photo, review voltage/specs, and publish to PostgreSQL.',
                                style: TextStyle(
                                  color: Color(0xFFD5EEF2),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _openScan,
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.primaryDark,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        icon: const Icon(Icons.camera_alt_outlined, size: 18),
                        label: const Text('Scan Component with Camera'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Quick Access: Offer & Request
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => state.openPostWithType('offering'),
                      icon: const Icon(Icons.upload_outlined, size: 18),
                      label: const Text('Offer Component'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => state.openPostWithType('requesting'),
                      icon: const Icon(Icons.manage_search_rounded, size: 18),
                      label: const Text('Request Part'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // E-Waste Saved Impact Strip
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.cyanSoft,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.primary.withAlpha(60)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.eco_outlined,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Estimated E-Waste Diverted',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryDark,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '~6.8 kg hardware saved · ~118 kg CO₂e avoided across ${state.nearbyListings.length + 10} recovered parts',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.inkSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Browse Electronics Categories (10 Electronics-Only Categories)
              SectionHeader(
                title: 'Electronics Categories',
                subtitle: 'Filter by category-specific electrical specs',
                actionLabel: 'All',
                onAction: () => state.openDiscoverWithCategory(null),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 92,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: ElectronicsCategoryType.values.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final cat = ElectronicsCategoryType.values[index];
                    return InkWell(
                      onTap: () => state.openDiscoverWithCategory(cat),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        width: 104,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceSubtle,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(cat.icon, color: AppColors.primary, size: 24),
                            const SizedBox(height: 7),
                            Text(
                              cat.shortLabel,
                              maxLines: 2,
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.navy,
                                height: 1.15,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 22),

              // Backend error banner if offline
              if (state.lastError != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.dangerSoft,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.cloud_off_rounded,
                        color: AppColors.danger,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          state.lastError!,
                          style: const TextStyle(
                            color: AppColors.danger,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: state.refreshAll,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Nearby Components
              SectionHeader(
                title: 'Nearby Components',
                subtitle: 'Closest around ${state.activeLocation.locality}',
                actionLabel: 'Explore',
                onAction: () => state.setTabIndex(1),
              ),
              const SizedBox(height: 10),
              if (state.isLoadingFeed && state.nearbyListings.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 28),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (state.nearbyListings.isEmpty)
                EmptyState(
                  icon: Icons.memory_rounded,
                  title: 'No nearby electronics listed yet',
                  message:
                      'Post an unused electronic component or adjust your discovery location.',
                  actionLabel: 'Post Component',
                  onAction: () => state.openPostWithType('offering'),
                )
              else
                for (final card in state.nearbyListings.take(3)) ...[
                  ComponentCard(
                    card: card,
                    onTap: () => _openDetail(card.listing.id!),
                  ),
                  const SizedBox(height: 10),
                ],

              const SizedBox(height: 14),

              // Recently Added
              SectionHeader(
                title: 'Recently Added',
                subtitle: 'Latest electronics posted across the community',
                actionLabel: 'See all',
                onAction: () {
                  state.updateDiscoverFilters(sort: ListingSortOption.newest);
                  state.setTabIndex(1);
                },
              ),
              const SizedBox(height: 10),
              for (final card in state.recentListings.take(4)) ...[
                ComponentCard(
                  card: card,
                  onTap: () => _openDetail(card.listing.id!),
                ),
                const SizedBox(height: 10),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _openDetail(int listingId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ComponentDetailScreen(listingId: listingId),
      ),
    );
  }
}
