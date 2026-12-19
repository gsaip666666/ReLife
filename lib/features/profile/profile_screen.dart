import 'package:flutter/material.dart';
import 'package:relife_backend_client/relife_backend_client.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/component_card.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/location_picker_sheet.dart';
import '../../domain/models/electronics_specs.dart';
import '../../state/app_scope.dart';
import '../component_detail/component_detail_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _tab = 0; // 0: Listings, 1: Reviews, 2: Safety / Moderation

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final user = state.currentUser!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile & Trust'),
        actions: [
          IconButton(
            tooltip: 'Edit Profile',
            onPressed: () => _openEditProfileSheet(user),
            icon: const Icon(Icons.edit_outlined),
          ),
          IconButton(
            tooltip: 'Sign Out',
            onPressed: state.signOut,
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: state.refreshProfileData,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
          children: [
            // User Summary Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceSubtle,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundColor: AppColors.primary,
                        child: Text(
                          user.name.isNotEmpty
                              ? user.name[0].toUpperCase()
                              : 'U',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    user.name,
                                    style:
                                        Theme.of(context).textTheme.titleLarge,
                                  ),
                                ),
                                if (user.role == 'admin') ...[
                                  const SizedBox(width: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 7,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.navy,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: const Text(
                                      'ADMIN',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            Text(
                              user.authorizedEmail ?? '',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            GestureDetector(
                              onTap: () => showLocationPickerSheet(context),
                              child: Text(
                                '📍 ${state.activeLocation.displayLabel} · ${Formatters.accountAge(user.createdAt)}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (user.bio.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(
                      user.bio,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                  const SizedBox(height: 12),

                  // Honest Verification Badges (Contact vs Identity clearly separated)
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      if (user.isContactVerified &&
                          user.isIdentityVerified &&
                          user.reviewCount >= 2 &&
                          user.averageRating >= 4.0)
                        const _StatusPill(
                          active: true,
                          icon: Icons.verified_rounded,
                          label: 'Trusted Provider',
                        ),
                      _StatusPill(
                        active: user.isContactVerified,
                        icon: Icons.mark_email_read_outlined,
                        label: user.isContactVerified
                            ? 'Contact Verified'
                            : 'Contact Unverified',
                      ),
                      _StatusPill(
                        active: user.isIdentityVerified,
                        icon: Icons.verified_user_outlined,
                        label: user.isIdentityVerified
                            ? 'Identity Verified'
                            : 'Identity Not Verified',
                      ),
                    ],
                  ),

                  if (!user.isContactVerified) ...[
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: _openOtpVerificationDialog,
                        icon: const Icon(Icons.verified_outlined, size: 18),
                        label: const Text('Verify Email / Phone via Code'),
                      ),
                    ),
                  ],
                  const SizedBox(height: 14),

                  // Real PostgreSQL Stats
                  Row(
                    children: [
                      Expanded(
                        child: _StatTile(
                          value: user.reviewCount > 0
                              ? user.averageRating.toStringAsFixed(1)
                              : '—',
                          label: 'Avg Rating',
                        ),
                      ),
                      Expanded(
                        child: _StatTile(
                          value: '${user.reviewCount}',
                          label: 'Reviews',
                        ),
                      ),
                      Expanded(
                        child: _StatTile(
                          value: '${user.completedExchanges}',
                          label: 'Exchanges',
                        ),
                      ),
                      Expanded(
                        child: _StatTile(
                          value: '${state.myListings.length}',
                          label: 'Listings',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Segment Switcher
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.surfaceMuted,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _SegmentBtn(
                      label: 'Listings (${state.myListings.length})',
                      selected: _tab == 0,
                      onTap: () => setState(() => _tab = 0),
                    ),
                  ),
                  Expanded(
                    child: _SegmentBtn(
                      label: 'Reviews (${state.myReviews.length})',
                      selected: _tab == 1,
                      onTap: () => setState(() => _tab = 1),
                    ),
                  ),
                  Expanded(
                    child: _SegmentBtn(
                      label: state.isAdmin ? 'Admin' : 'Safety',
                      selected: _tab == 2,
                      onTap: () => setState(() => _tab = 2),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            if (_tab == 0)
              state.myListings.isEmpty
                  ? EmptyState(
                      icon: Icons.memory_rounded,
                      title: 'No listings yet',
                      message:
                          'Post an electronic component you want to share or request a part you need.',
                      actionLabel: 'Post Component',
                      onAction: () => state.openPostWithType('offering'),
                    )
                  : Column(
                      children: [
                        for (final card in state.myListings) ...[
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
                          const SizedBox(height: 10),
                        ],
                      ],
                    )
            else if (_tab == 1)
              state.myReviews.isEmpty
                  ? const EmptyState(
                      icon: Icons.star_outline_rounded,
                      title: 'No reviews yet',
                      message:
                          'Reviews unlock only after completing verified component exchanges.',
                    )
                  : Column(
                      children: [
                        for (final r in state.myReviews) ...[
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      r.reviewerName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13.5,
                                      ),
                                    ),
                                    const Spacer(),
                                    Row(
                                      children: List.generate(
                                        5,
                                        (i) => Icon(
                                          i < r.rating
                                              ? Icons.star_rounded
                                              : Icons.star_outline_rounded,
                                          size: 16,
                                          color: AppColors.warning,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                if (r.feedback.isNotEmpty) ...[
                                  const SizedBox(height: 6),
                                  Text(
                                    r.feedback,
                                    style:
                                        Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                      ],
                    )
            else
              _SafetyAndModerationPanel(isAdmin: state.isAdmin),
          ],
        ),
      ),
    );
  }

  Future<void> _openOtpVerificationDialog() async {
    final state = AppScope.read(context);
    final codeCtrl = TextEditingController();
    String? latestCodeHint = state.pendingVerificationHint;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Verify Contact'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Confirm your email or phone with the 6-digit verification code stored in PostgreSQL. (Contact verification is distinct from identity verification.)',
                style: TextStyle(fontSize: 12.5, color: AppColors.inkSecondary),
              ),
              const SizedBox(height: 10),
              if (latestCodeHint != null)
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.cyanSoft,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'Dev OTP Code: $latestCodeHint',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ),
              const SizedBox(height: 10),
              TextField(
                controller: codeCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: '6-Digit Verification Code',
                ),
              ),
              TextButton(
                onPressed: () async {
                  final newCode = await state.requestVerificationCode('email');
                  setDialogState(() => latestCodeHint = newCode);
                },
                child: const Text('Resend Verification Code'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Close'),
            ),
            FilledButton(
              onPressed: () async {
                try {
                  await state.verifyContactCode(codeCtrl.text);
                  if (ctx.mounted) Navigator.of(ctx).pop();
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Contact verified successfully!'),
                      ),
                    );
                  }
                } catch (e) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.formatError(e))),
                    );
                  }
                }
              },
              child: const Text('Verify'),
            ),
          ],
        ),
      ),
    );
    codeCtrl.dispose();
  }

  Future<void> _openEditProfileSheet(PublicUserDto user) async {
    final state = AppScope.read(context);
    final nameCtrl = TextEditingController(text: user.name);
    final orgCtrl = TextEditingController(text: user.organization);
    final phoneCtrl = TextEditingController(text: user.authorizedPhone ?? '');
    final bioCtrl = TextEditingController(text: user.bio);
    var intent = user.accountIntent;
    final interests = user.interestsCsv
        .split(',')
        .where((e) => e.trim().isNotEmpty)
        .map(ElectronicsCategoryType.fromKey)
        .toSet();
    if (interests.isEmpty) {
      interests.add(ElectronicsCategoryType.memoryStorage);
    }

    await showModalBottomSheet<void>(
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
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Edit Profile',
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Full Name'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: orgCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Lab / Repair Bench / Org',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: phoneCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Phone (Shared only on accepted connections)',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: bioCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Bio'),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: ElectronicsCategoryType.values
                      .map(
                        (cat) => FilterChip(
                          label: Text(cat.shortLabel),
                          selected: interests.contains(cat),
                          onSelected: (val) {
                            setModalState(() {
                              if (val) {
                                interests.add(cat);
                              } else if (interests.length > 1) {
                                interests.remove(cat);
                              }
                            });
                          },
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () async {
                      await state.updateProfile(
                        name: nameCtrl.text,
                        bio: bioCtrl.text,
                        organization: orgCtrl.text,
                        accountIntent: intent,
                        location: state.activeLocation,
                        interests: interests.toList(),
                        phone: phoneCtrl.text,
                      );
                      if (ctx.mounted) Navigator.of(ctx).pop();
                    },
                    child: const Text('Save Profile'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    nameCtrl.dispose();
    orgCtrl.dispose();
    phoneCtrl.dispose();
    bioCtrl.dispose();
  }
}

class _SafetyAndModerationPanel extends StatefulWidget {
  const _SafetyAndModerationPanel({required this.isAdmin});
  final bool isAdmin;

  @override
  State<_SafetyAndModerationPanel> createState() =>
      _SafetyAndModerationPanelState();
}

class _SafetyAndModerationPanelState extends State<_SafetyAndModerationPanel> {
  List<ModerationReport>? _reports;
  bool _loadingQueue = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.isAdmin && _reports == null && !_loadingQueue) {
      _loadQueue();
    }
  }

  Future<void> _loadQueue() async {
    setState(() => _loadingQueue = true);
    final state = AppScope.read(context);
    try {
      final list = await state.api.getModerationQueue(state.authToken!);
      if (mounted) {
        setState(() {
          _reports = list;
          _loadingQueue = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loadingQueue = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Blocked Users (${state.blockedUsers.length})',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        if (state.blockedUsers.isEmpty)
          const Text(
            'You have not blocked any users.',
            style: TextStyle(fontSize: 13, color: AppColors.inkSecondary),
          )
        else
          for (final u in state.blockedUsers)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(u.name),
              subtitle: Text('${u.locality}, ${u.city}'),
              trailing: TextButton(
                onPressed: () => state.unblockUser(u.id),
                child: const Text('Unblock'),
              ),
            ),

        if (widget.isAdmin) ...[
          const SizedBox(height: 18),
          const Divider(),
          const SizedBox(height: 14),
          Row(
            children: [
              Text(
                'Admin Moderation Queue',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const Spacer(),
              IconButton(
                onPressed: _loadQueue,
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
          if (_loadingQueue)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_reports == null || _reports!.isEmpty)
            const Text(
              'No moderation reports in queue.',
              style: TextStyle(fontSize: 13, color: AppColors.inkSecondary),
            )
          else
            for (final rep in _reports!) ...[
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            rep.reason,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                        Text(
                          rep.status.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    if (rep.details.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        rep.details,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                    if (rep.status == 'open') ...[
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children: [
                          OutlinedButton(
                            onPressed: () async {
                              await state.api.resolveReport(
                                token: state.authToken!,
                                reportId: rep.id!,
                                action: 'dismiss',
                                resolutionNote: 'Reviewed and dismissed',
                              );
                              await _loadQueue();
                            },
                            child: const Text('Dismiss'),
                          ),
                          if (rep.targetListingId != null)
                            FilledButton(
                              onPressed: () async {
                                await state.api.resolveReport(
                                  token: state.authToken!,
                                  reportId: rep.id!,
                                  action: 'remove_listing',
                                  resolutionNote:
                                      'Listing marked unavailable by admin',
                                );
                                await _loadQueue();
                              },
                              child: const Text('Remove Listing'),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
        ],
      ],
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.active,
    required this.icon,
    required this.label,
  });

  final bool active;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: active ? AppColors.primarySoft : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: active ? AppColors.primary : AppColors.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14,
            color: active ? AppColors.primary : AppColors.inkMuted,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: active ? AppColors.primaryDark : AppColors.inkMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 3),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: AppColors.navy,
            ),
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 10.5, color: AppColors.inkMuted),
          ),
        ],
      ),
    );
  }
}

class _SegmentBtn extends StatelessWidget {
  const _SegmentBtn({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? AppColors.navy : AppColors.inkSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
