import 'package:flutter/material.dart';
import 'package:relife_backend_client/relife_backend_client.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/geo_utils.dart';
import '../../core/widgets/component_visual.dart';
import '../../core/widgets/match_badge.dart';
import '../../domain/models/electronics_specs.dart';
import '../../state/app_scope.dart';
import '../connections/connection_chat_screen.dart';
import '../profile/provider_public_profile_screen.dart';

class ComponentDetailScreen extends StatefulWidget {
  const ComponentDetailScreen({
    super.key,
    required this.listingId,
  });

  final int listingId;

  @override
  State<ComponentDetailScreen> createState() => _ComponentDetailScreenState();
}

class _ComponentDetailScreenState extends State<ComponentDetailScreen> {
  ListingCardDto? _card;
  bool _loading = true;
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_card == null && _loading) {
      _load();
    }
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final state = AppScope.read(context);
    try {
      final fetched = await state.fetchListingDetail(widget.listingId);
      if (mounted) {
        setState(() {
          _card = fetched;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = state.formatError(e);
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final currentUser = state.currentUser;

    if (_loading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Component Details')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    if (_error != null || _card == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Component Details')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(_error ?? 'Listing not found.'),
                const SizedBox(height: 12),
                FilledButton(onPressed: _load, child: const Text('Retry')),
              ],
            ),
          ),
        ),
      );
    }

    final card = _card!;
    final listing = card.listing;
    final owner = card.owner;
    final category = ElectronicsCategoryType.fromKey(listing.categoryKey);
    final isOwn = currentUser?.id == owner.id;
    final isRequest = listing.listingType == 'requesting';

    return Scaffold(
      appBar: AppBar(
        title: Text(category.shortLabel),
        actions: [
          if (!isOwn)
            PopupMenuButton<String>(
              onSelected: (action) {
                if (action == 'report_listing') {
                  _openReportDialog(targetListingId: listing.id);
                } else if (action == 'report_user') {
                  _openReportDialog(targetUserId: owner.id);
                } else if (action == 'block_user') {
                  _confirmBlockUser(owner);
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(
                  value: 'report_listing',
                  child: Text('Report Suspicious Listing'),
                ),
                PopupMenuItem(
                  value: 'report_user',
                  child: Text('Report Provider'),
                ),
                PopupMenuItem(
                  value: 'block_user',
                  child: Text('Block User'),
                ),
              ],
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 110),
          children: [
            // Photograph Carousel / Studio Product Image
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: SizedBox(
                  height: 260,
                  child: card.photoPaths.length > 1
                      ? PageView.builder(
                          itemCount: card.photoPaths.length,
                          itemBuilder: (_, idx) => ComponentVisual(
                            category: category,
                            storagePath: card.photoPaths[idx],
                            height: 260,
                            borderRadius: 20,
                            fit: BoxFit.contain,
                          ),
                        )
                      : ComponentVisual(
                          category: category,
                          storagePath: card.photoPaths.isNotEmpty
                              ? card.photoPaths.first
                              : null,
                          height: 260,
                          borderRadius: 20,
                          fit: BoxFit.contain,
                        ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Badges Row: Type, Status, Compatibility
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: isRequest
                        ? AppColors.warningSoft
                        : AppColors.primarySoft,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    isRequest
                        ? 'LOOKING FOR'
                        : listing.status.toUpperCase(),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color:
                          isRequest ? AppColors.warning : AppColors.primaryDark,
                    ),
                  ),
                ),
                if (card.compatibilityVerdict != null)
                  MatchBadge(
                    verdict: card.compatibilityVerdict!,
                    score: card.matchScore,
                  ),
              ],
            ),
            const SizedBox(height: 10),

            // Title & Price
            Text(
              listing.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 6),
            Text(
              Formatters.priceInr(
                pricingType: listing.pricingType,
                priceInr: listing.priceInr,
              ),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: listing.pricingType == 'free'
                    ? AppColors.success
                    : AppColors.primary,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 15,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    card.distanceKm != null
                        ? '${listing.locality}, ${listing.city} · ~${GeoUtils.formatDistance(card.distanceKm!)}'
                        : '${listing.locality}, ${listing.city}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.inkSecondary,
                    ),
                  ),
                ),
                Text(
                  Formatters.timeAgo(listing.createdAt),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Compatibility Analysis Card (ONLY when computed by backend)
            if (card.compatibilityVerdict != null) ...[
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: card.compatibilityVerdict == 'not_compatible'
                      ? AppColors.incompatibleSoft
                      : card.compatibilityVerdict == 'exact_match'
                          ? AppColors.exactMatchSoft
                          : AppColors.potentialMatchSoft,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: (card.compatibilityVerdict == 'not_compatible'
                            ? AppColors.incompatible
                            : card.compatibilityVerdict == 'exact_match'
                                ? AppColors.exactMatch
                                : AppColors.potentialMatch)
                        .withAlpha(80),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          card.compatibilityVerdict == 'not_compatible'
                              ? Icons.gpp_bad_outlined
                              : Icons.verified_outlined,
                          size: 18,
                          color: card.compatibilityVerdict == 'not_compatible'
                              ? AppColors.incompatible
                              : AppColors.primaryDark,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          card.compatibilityVerdict == 'exact_match'
                              ? 'Exact Electrical & Spec Match (${card.matchScore}%)'
                              : card.compatibilityVerdict == 'not_compatible'
                                  ? 'Electrically / Physically Incompatible'
                                  : 'Potentially Compatible (${card.matchScore}%)',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 13.5,
                            color: AppColors.navy,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    for (final reason in card.matchReasons)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          '• $reason',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.inkPrimary,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Structured Technical Specifications Table
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Technical Specifications',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 10),
                  _SpecRow('Category', category.label),
                  _SpecRow(
                    'Condition',
                    ListingConditionType.fromKey(listing.condition).label,
                  ),
                  _SpecRow('Quantity', '${listing.quantity} ${listing.unit}'),
                  for (final s in card.specs)
                    _SpecRow(
                      s.specLabel,
                      s.unit != null ? '${s.specValue} ${s.unit}' : s.specValue,
                    ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Description & Pickup Notes
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Description',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    listing.description,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 12),
                  const Divider(),
                  const SizedBox(height: 10),
                  Text(
                    'Pickup & Exchange Notes',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    listing.pickupNotes,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Exact contact details are shared only after a connection request is accepted.',
                    style: TextStyle(
                      fontSize: 11.5,
                      color: AppColors.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Provider Profile & Honest Trust Card
            InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        ProviderPublicProfileScreen(userId: owner.id),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: AppColors.surfaceSubtle,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: AppColors.primarySoft,
                          child: Text(
                            owner.name.isNotEmpty
                                ? owner.name[0].toUpperCase()
                                : 'U',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isOwn ? '${owner.name} (You)' : owner.name,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              Text(
                                '${owner.organization.isNotEmpty ? '${owner.organization} · ' : ''}${Formatters.accountAge(owner.createdAt)}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: AppColors.inkMuted,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        _TrustChip(
                          icon: owner.reviewCount > 0
                              ? Icons.star_rounded
                              : Icons.star_outline_rounded,
                          label: owner.reviewCount > 0
                              ? '${owner.averageRating.toStringAsFixed(1)} (${owner.reviewCount} reviews)'
                              : 'No ratings yet',
                          color: AppColors.warning,
                        ),
                        _TrustChip(
                          icon: Icons.swap_horiz_rounded,
                          label: '${owner.completedExchanges} exchanges',
                          color: AppColors.primary,
                        ),
                        if (owner.isContactVerified &&
                            owner.isIdentityVerified &&
                            owner.reviewCount >= 2 &&
                            owner.averageRating >= 4.0)
                          const _TrustChip(
                            icon: Icons.verified_rounded,
                            label: 'Trusted Provider',
                            color: AppColors.primary,
                          ),
                        if (owner.isContactVerified)
                          const _TrustChip(
                            icon: Icons.mark_email_read_outlined,
                            label: 'Contact Verified',
                            color: AppColors.cyanAccent,
                          ),
                        if (owner.isIdentityVerified)
                          const _TrustChip(
                            icon: Icons.verified_user_outlined,
                            label: 'Identity Verified',
                            color: AppColors.success,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
          decoration: const BoxDecoration(
            color: AppColors.surface,
            border: Border(top: BorderSide(color: AppColors.border)),
          ),
          child: isOwn
              ? Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          final next = listing.status == 'active'
                              ? 'unavailable'
                              : 'active';
                          await state.updateListingStatus(listing.id!, next);
                          await _load();
                        },
                        child: Text(
                          listing.status == 'active'
                              ? 'Mark Unavailable'
                              : 'Reactivate Listing',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton(
                        onPressed: () async {
                          await state.deleteListing(listing.id!);
                          if (context.mounted) Navigator.of(context).pop();
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.danger,
                        ),
                        child: const Text('Delete'),
                      ),
                    ),
                  ],
                )
              : FilledButton.icon(
                  onPressed: listing.status != 'active'
                      ? null
                      : () => _openConnectSheet(listing, owner),
                  icon: const Icon(Icons.handshake_outlined),
                  label: Text(
                    listing.status != 'active'
                        ? 'Listing ${listing.status}'
                        : isRequest
                            ? 'Offer Component to ${owner.name.split(' ').first}'
                            : 'Connect / Request Component',
                  ),
                ),
        ),
      ),
    );
  }

  Future<void> _openConnectSheet(
    ComponentListing listing,
    PublicUserDto owner,
  ) async {
    final msgCtrl = TextEditingController(
      text:
          'Hi ${owner.name.split(' ').first}, I verified the specs for "${listing.title}" and would like to coordinate pickup.',
    );
    var pickupWindow = 'Tomorrow evening (5–8 PM)';
    const options = [
      'Today evening (6–8 PM)',
      'Tomorrow evening (5–8 PM)',
      'This weekend morning',
      'Flexible — coordinate in chat',
    ];

    final created = await showModalBottomSheet<ConnectionDetailDto>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            18,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Send Connection Request',
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                'Private contact details unlock once ${owner.name.split(' ').first} accepts.',
                style: Theme.of(ctx).textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: options
                    .map(
                      (o) => ChoiceChip(
                        label: Text(o, style: const TextStyle(fontSize: 12)),
                        selected: pickupWindow == o,
                        onSelected: (_) =>
                            setModalState(() => pickupWindow = o),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: msgCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Message'),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () async {
                    final state = AppScope.read(context);
                    try {
                      final conn = await state.createConnectionRequest(
                        listingId: listing.id!,
                        pickupWindow: pickupWindow,
                        initialMessage: msgCtrl.text,
                      );
                      if (ctx.mounted) Navigator.of(ctx).pop(conn);
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(state.formatError(e))),
                        );
                      }
                    }
                  },
                  child: const Text('Send Request'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    msgCtrl.dispose();

    if (created != null && mounted) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) =>
              ConnectionChatScreen(connectionId: created.connection.id!),
        ),
      );
    }
  }

  Future<void> _openReportDialog({
    int? targetUserId,
    int? targetListingId,
  }) async {
    var reason = 'Inaccurate technical specs';
    final detailsCtrl = TextEditingController();
    const reasons = [
      'Inaccurate technical specs',
      'Suspicious or unsafe electrical component',
      'Unrelated non-electronics item',
      'Spam or abusive behavior',
    ];

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(
            targetListingId != null ? 'Report Listing' : 'Report User',
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DropdownButtonFormField<String>(
                initialValue: reason,
                items: reasons
                    .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setDialogState(() => reason = v);
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: detailsCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Details for moderation team',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                final state = AppScope.read(context);
                await state.reportEntity(
                  targetUserId: targetUserId,
                  targetListingId: targetListingId,
                  reason: reason,
                  details: detailsCtrl.text,
                );
                if (ctx.mounted) Navigator.of(ctx).pop();
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Report submitted for admin moderation.'),
                    ),
                  );
                }
              },
              child: const Text('Submit Report'),
            ),
          ],
        ),
      ),
    );
    detailsCtrl.dispose();
  }

  Future<void> _confirmBlockUser(PublicUserDto owner) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Block ${owner.name}?'),
        content: const Text(
          'Their listings will be hidden from your searches and they will not be able to send you connection requests.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            child: const Text('Block User'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      await AppScope.read(context).blockUser(owner.id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Blocked ${owner.name}.')),
        );
        Navigator.of(context).pop();
      }
    }
  }
}

class _SpecRow extends StatelessWidget {
  const _SpecRow(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.inkSecondary,
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: AppColors.navy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TrustChip extends StatelessWidget {
  const _TrustChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: AppColors.navy,
            ),
          ),
        ],
      ),
    );
  }
}
