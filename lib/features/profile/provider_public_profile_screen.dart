import 'package:flutter/material.dart';
import 'package:relife_backend_client/relife_backend_client.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/component_card.dart';
import '../../core/widgets/empty_state.dart';
import '../../state/app_scope.dart';
import '../component_detail/component_detail_screen.dart';

class ProviderPublicProfileScreen extends StatefulWidget {
  const ProviderPublicProfileScreen({
    super.key,
    required this.userId,
  });

  final int userId;

  @override
  State<ProviderPublicProfileScreen> createState() =>
      _ProviderPublicProfileScreenState();
}

class _ProviderPublicProfileScreenState
    extends State<ProviderPublicProfileScreen> {
  ProviderProfileDto? _profile;
  bool _loading = true;
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_profile == null && _loading) {
      _load();
    }
  }

  Future<void> _load() async {
    final state = AppScope.read(context);
    try {
      final data = await state.fetchProviderProfile(widget.userId);
      if (mounted) {
        setState(() {
          _profile = data;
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
    if (_loading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Provider Profile')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    if (_error != null || _profile == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Provider Profile')),
        body: Center(child: Text(_error ?? 'Provider unavailable.')),
      );
    }

    final p = _profile!;
    final u = p.user;

    return Scaffold(
      appBar: AppBar(title: Text(u.name)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 28),
        children: [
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
                        u.name.isNotEmpty ? u.name[0].toUpperCase() : 'U',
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
                          Text(
                            u.name,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Text(
                            '${u.locality}, ${u.city} · ${Formatters.accountAge(u.createdAt)}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (u.bio.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(u.bio, style: Theme.of(context).textTheme.bodyMedium),
                ],
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    if (u.isContactVerified &&
                        u.isIdentityVerified &&
                        u.reviewCount >= 2 &&
                        u.averageRating >= 4.0)
                      const _VerificationPill(
                        verified: true,
                        label: 'Trusted Provider',
                        icon: Icons.verified_rounded,
                      ),
                    _VerificationPill(
                      verified: u.isContactVerified,
                      label: u.isContactVerified
                          ? 'Contact Verified'
                          : 'Contact Unverified',
                      icon: Icons.mark_email_read_outlined,
                    ),
                    _VerificationPill(
                      verified: u.isIdentityVerified,
                      label: u.isIdentityVerified
                          ? 'Identity Verified'
                          : 'Identity Not Verified',
                      icon: Icons.verified_user_outlined,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _MetricBox(
                        value: u.reviewCount > 0
                            ? u.averageRating.toStringAsFixed(1)
                            : '—',
                        label: 'Avg Rating',
                      ),
                    ),
                    Expanded(
                      child: _MetricBox(
                        value: '${u.reviewCount}',
                        label: 'Reviews',
                      ),
                    ),
                    Expanded(
                      child: _MetricBox(
                        value: '${u.completedExchanges}',
                        label: 'Exchanges',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Text(
            'Verified Reviews (${p.reviews.length})',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          if (p.reviews.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Text(
                'No completed exchange reviews yet. Ratings appear only after verified exchanges.',
                style: TextStyle(fontSize: 13, color: AppColors.inkSecondary),
              ),
            )
          else
            for (final r in p.reviews) ...[
              Container(
                padding: const EdgeInsets.all(13),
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
                              size: 15,
                              color: AppColors.warning,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (r.feedback.isNotEmpty) ...[
                      const SizedBox(height: 5),
                      Text(
                        r.feedback,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 8),
            ],

          const SizedBox(height: 18),
          Text(
            'Active Listings (${p.activeListings.length})',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 10),
          if (p.activeListings.isEmpty)
            const EmptyState(
              icon: Icons.memory_rounded,
              title: 'No active listings',
              message: 'This provider currently has no active electronics listed.',
            )
          else
            for (final card in p.activeListings) ...[
              ComponentCard(
                card: card,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          ComponentDetailScreen(listingId: card.listing.id!),
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),
            ],
        ],
      ),
    );
  }
}

class _VerificationPill extends StatelessWidget {
  const _VerificationPill({
    required this.verified,
    required this.label,
    required this.icon,
  });

  final bool verified;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: verified ? AppColors.primarySoft : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: verified ? AppColors.primary : AppColors.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14,
            color: verified ? AppColors.primary : AppColors.inkMuted,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: verified ? AppColors.primaryDark : AppColors.inkMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricBox extends StatelessWidget {
  const _MetricBox({required this.value, required this.label});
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
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppColors.navy,
            ),
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: AppColors.inkMuted),
          ),
        ],
      ),
    );
  }
}
