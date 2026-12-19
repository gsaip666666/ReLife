import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/component_card.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/location_picker_sheet.dart';
import '../../core/widgets/relife_logo.dart';
import '../../domain/models/electronics_specs.dart';
import '../../state/app_scope.dart';
import '../component_detail/component_detail_screen.dart';
import '../scan/scan_screen.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final _searchCtrl = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final state = AppScope.of(context);
    if (_searchCtrl.text != state.discoverQuery) {
      _searchCtrl.text = state.discoverQuery;
    }
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _openFilterSheet() async {
    final state = AppScope.read(context);
    final selectedCat = state.discoverCategory;
    var pricingFilter = state.discoverPricingFilter;
    final minPriceCtrl = TextEditingController(
      text: state.discoverMinPrice?.toString() ?? '',
    );
    final maxPriceCtrl = TextEditingController(
      text: state.discoverMaxPrice?.toString() ?? '',
    );
    var condition = state.discoverCondition;
    var radiusKm = state.discoverRadiusKm;
    var hideIncompatible = state.discoverHideIncompatible;
    final specValues = Map<String, String>.from(state.discoverSpecFilters);
    final specCtrls = <String, TextEditingController>{};

    if (selectedCat != null) {
      for (final field in ElectronicsSpecSchema.fieldsFor(selectedCat)) {
        specCtrls[field.key] = TextEditingController(
          text: specValues[field.key] ?? '',
        );
      }
    }

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              20,
              16,
              20,
              MediaQuery.of(ctx).viewInsets.bottom + 20,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Filters & Specifications',
                        style: Theme.of(ctx).textTheme.titleLarge,
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          state.resetDiscoverFilters();
                        },
                        child: const Text('Reset All'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Dynamic Category-Specific Technical Filters
                  if (selectedCat != null) ...[
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.cyanSoft,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.primary.withAlpha(60),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                selectedCat.icon,
                                size: 18,
                                color: AppColors.primary,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${selectedCat.label} Specs',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13.5,
                                  color: AppColors.navy,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          for (final field
                              in ElectronicsSpecSchema.fieldsFor(selectedCat))
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextField(
                                    controller: specCtrls[field.key],
                                    keyboardType: field.isNumeric
                                        ? const TextInputType.numberWithOptions(
                                            decimal: true,
                                          )
                                        : TextInputType.text,
                                    decoration: InputDecoration(
                                      labelText: field.unit != null
                                          ? '${field.label} (${field.unit})'
                                          : field.label,
                                      hintText: field.hint,
                                      isDense: true,
                                    ),
                                  ),
                                  if (field.options.isNotEmpty) ...[
                                    const SizedBox(height: 6),
                                    Wrap(
                                      spacing: 6,
                                      runSpacing: 6,
                                      children: field.options.map((opt) {
                                        final current =
                                            specCtrls[field.key]!.text.trim();
                                        return ChoiceChip(
                                          label: Text(
                                            field.unit != null
                                                ? '$opt ${field.unit}'
                                                : opt,
                                            style:
                                                const TextStyle(fontSize: 11.5),
                                          ),
                                          selected: current == opt,
                                          onSelected: (sel) {
                                            setModalState(() {
                                              specCtrls[field.key]!.text =
                                                  sel ? opt : '';
                                            });
                                          },
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                  ] else ...[
                    const Text(
                      'Select an electronics category above to unlock category-specific technical spec filters (voltage, DDR, wattage, fan size, etc.).',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: AppColors.inkSecondary,
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],

                  // Pricing Filter (INR)
                  const Text(
                    'Pricing (INR)',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    children: const [
                      ('all', 'All'),
                      ('free', 'Free Only'),
                      ('paid', 'Paid Only'),
                    ]
                        .map(
                          (e) => ChoiceChip(
                            label: Text(e.$2),
                            selected: pricingFilter == e.$1,
                            onSelected: (_) =>
                                setModalState(() => pricingFilter = e.$1),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: minPriceCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Min Price (₹)',
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: maxPriceCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Max Price (₹)',
                            isDense: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Condition
                  const Text(
                    'Condition',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      ChoiceChip(
                        label: const Text('Any'),
                        selected: condition == null,
                        onSelected: (_) =>
                            setModalState(() => condition = null),
                      ),
                      for (final c in ListingConditionType.values)
                        ChoiceChip(
                          label: Text(c.label),
                          selected: condition == c.key,
                          onSelected: (_) =>
                              setModalState(() => condition = c.key),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Search Radius
                  Row(
                    children: [
                      Text(
                        'Max Distance: ${radiusKm.round()} km',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                      Expanded(
                        child: Slider(
                          value: radiusKm,
                          min: 2,
                          max: 50,
                          divisions: 24,
                          activeColor: AppColors.primary,
                          onChanged: (v) => setModalState(() => radiusKm = v),
                        ),
                      ),
                    ],
                  ),

                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Hide Electrically Incompatible Parts',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    value: hideIncompatible,
                    activeThumbColor: AppColors.primary,
                    onChanged: (v) => setModalState(() => hideIncompatible = v),
                  ),
                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        final specs = <String, String>{};
                        for (final entry in specCtrls.entries) {
                          final v = entry.value.text.trim();
                          if (v.isNotEmpty) specs[entry.key] = v;
                        }
                        Navigator.of(ctx).pop();
                        state.updateDiscoverFilters(
                          pricingFilter: pricingFilter,
                          minPrice: int.tryParse(minPriceCtrl.text.trim()),
                          clearMinPrice: minPriceCtrl.text.trim().isEmpty,
                          maxPrice: int.tryParse(maxPriceCtrl.text.trim()),
                          clearMaxPrice: maxPriceCtrl.text.trim().isEmpty,
                          condition: condition,
                          clearCondition: condition == null,
                          radiusKm: radiusKm,
                          hideIncompatible: hideIncompatible,
                          specFilters: specs,
                          sort: specs.isNotEmpty
                              ? ListingSortOption.bestCompatibility
                              : state.discoverSort,
                        );
                      },
                      child: const Text('Apply Backend Filters'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    minPriceCtrl.dispose();
    maxPriceCtrl.dispose();
    for (final c in specCtrls.values) {
      c.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final activeFilterCount = state.discoverSpecFilters.length +
        (state.discoverPricingFilter != 'all' ? 1 : 0) +
        (state.discoverMinPrice != null ? 1 : 0) +
        (state.discoverMaxPrice != null ? 1 : 0) +
        (state.discoverCondition != null ? 1 : 0) +
        (state.discoverHideIncompatible ? 1 : 0);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: () => state.refreshDiscover(loadMore: false),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
            children: [
              // Brand + Location Header (Matches Reference Design)
              Row(
                children: [
                  const RelifeBrandHeader(logoSize: 26, fontSize: 19),
                  const Spacer(),
                  InkWell(
                    onTap: () => showLocationPickerSheet(context),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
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
                          const Icon(
                            Icons.location_on_outlined,
                            size: 14,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${state.activeLocation.locality} (${state.discoverRadiusKm.round()} km)',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.navy,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              Text(
                'Discover',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 12),

              // Search Bar + Filter Trigger (Matches Reference Design)
              Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border, width: 1.2),
                ),
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 14),
                      child: Icon(
                        Icons.search_rounded,
                        color: AppColors.inkMuted,
                      ),
                    ),
                    Expanded(
                      child: TextField(
                        controller: _searchCtrl,
                        onSubmitted: (val) =>
                            state.updateDiscoverFilters(query: val),
                        decoration: const InputDecoration(
                          hintText: 'Search components',
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          filled: false,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 13,
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 24,
                      color: AppColors.border,
                    ),
                    IconButton(
                      tooltip: 'Category & technical spec filters',
                      onPressed: _openFilterSheet,
                      icon: Badge(
                        isLabelVisible: activeFilterCount > 0,
                        label: Text('$activeFilterCount'),
                        backgroundColor: AppColors.primary,
                        child: const Icon(
                          Icons.filter_alt_outlined,
                          color: AppColors.navy,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Electronics-Only Categories Horizontal Strip
              SizedBox(
                height: 38,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: const Text('All Electronics'),
                        selected: state.discoverCategory == null,
                        onSelected: (_) =>
                            state.updateDiscoverFilters(clearCategory: true),
                      ),
                    ),
                    for (final cat in ElectronicsCategoryType.values)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          avatar: Icon(
                            cat.icon,
                            size: 15,
                            color: state.discoverCategory == cat
                                ? AppColors.primary
                                : AppColors.inkSecondary,
                          ),
                          label: Text(cat.shortLabel),
                          selected: state.discoverCategory == cat,
                          onSelected: (_) => state.updateDiscoverFilters(
                            category: cat,
                            clearCategory: state.discoverCategory == cat,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // Offering / Requesting + Sort Dropdown Row
              Row(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          ChoiceChip(
                            label: const Text('All'),
                            selected: state.discoverListingType == null,
                            onSelected: (_) => state.updateDiscoverFilters(
                              clearListingType: true,
                            ),
                          ),
                          const SizedBox(width: 6),
                          ChoiceChip(
                            label: const Text('Offering'),
                            selected: state.discoverListingType == 'offering',
                            onSelected: (_) => state.updateDiscoverFilters(
                              listingType: 'offering',
                            ),
                          ),
                          const SizedBox(width: 6),
                          ChoiceChip(
                            label: const Text('Looking For'),
                            selected: state.discoverListingType == 'requesting',
                            onSelected: (_) => state.updateDiscoverFilters(
                              listingType: 'requesting',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  DropdownButtonHideUnderline(
                    child: DropdownButton<ListingSortOption>(
                      value: state.discoverSort,
                      borderRadius: BorderRadius.circular(14),
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                      items: ListingSortOption.values
                          .map(
                            (opt) => DropdownMenuItem(
                              value: opt,
                              child: Text(opt.label),
                            ),
                          )
                          .toList(),
                      onChanged: (val) {
                        if (val != null) {
                          state.updateDiscoverFilters(sort: val);
                        }
                      },
                    ),
                  ),
                ],
              ),

              // Active Match-Against-My-Request Selector (if user posted requests)
              if (state.myActiveRequests.isNotEmpty) ...[
                const SizedBox(height: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.cyanSoft,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.primary.withAlpha(65),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.verified_outlined,
                        size: 18,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<int?>(
                            isDense: true,
                            isExpanded: true,
                            value: state.discoverReferenceRequestId,
                            hint: const Text(
                              'Match against one of your requests',
                              style: TextStyle(fontSize: 12.5),
                            ),
                            items: [
                              const DropdownMenuItem<int?>(
                                value: null,
                                child: Text(
                                  'Auto-match (latest request or active specs)',
                                  style: TextStyle(fontSize: 12.5),
                                ),
                              ),
                              for (final req in state.myActiveRequests)
                                DropdownMenuItem<int?>(
                                  value: req.listing.id,
                                  child: Text(
                                    'Match: ${req.listing.title}',
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                            ],
                            onChanged: (val) {
                              state.updateDiscoverFilters(
                                referenceRequestId: val,
                                clearReferenceRequest: val == null,
                                sort: val != null
                                    ? ListingSortOption.bestCompatibility
                                    : state.discoverSort,
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              // Active Dynamic Spec Filter Pills
              if (state.discoverSpecFilters.isNotEmpty) ...[
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: state.discoverSpecFilters.entries.map((entry) {
                    return Chip(
                      label: Text(
                        '${entry.key}: ${entry.value}',
                        style: const TextStyle(fontSize: 11.5),
                      ),
                      onDeleted: () {
                        final next =
                            Map<String, String>.from(state.discoverSpecFilters)
                              ..remove(entry.key);
                        state.updateDiscoverFilters(specFilters: next);
                      },
                    );
                  }).toList(),
                ),
              ],

              const SizedBox(height: 10),
              Text(
                '${state.discoverTotalCount} verified electronics listing${state.discoverTotalCount == 1 ? '' : 's'}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 10),

              if (state.isDiscoverLoading && state.discoverItems.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (state.discoverItems.isEmpty)
                EmptyState(
                  icon: Icons.memory_rounded,
                  title: 'No matching components found',
                  message:
                      'Try expanding your search radius, adjusting category specs, or posting a Looking For request.',
                  actionLabel: 'Reset Filters',
                  onAction: state.resetDiscoverFilters,
                )
              else ...[
                for (final card in state.discoverItems) ...[
                  ComponentCard(
                    card: card,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => ComponentDetailScreen(
                            listingId: card.listing.id!,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                ],
                if (state.discoverHasMore)
                  Center(
                    child: OutlinedButton(
                      onPressed: state.isDiscoverLoading
                          ? null
                          : () => state.refreshDiscover(loadMore: true),
                      child: state.isDiscoverLoading
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Load More Components'),
                    ),
                  ),
              ],

              const SizedBox(height: 14),

              // Prominent Peacock-Blue Scan CTA (Matches Reference Design)
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const ScanScreen()),
                    );
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  icon: const Icon(Icons.photo_camera_outlined, size: 22),
                  label: const Text(
                    'Scan a component',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
