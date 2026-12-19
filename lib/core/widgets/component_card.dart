import 'package:flutter/material.dart';
import 'package:relife_backend_client/relife_backend_client.dart';

import '../../domain/models/electronics_specs.dart';
import '../theme/app_colors.dart';
import '../utils/formatters.dart';
import '../utils/geo_utils.dart';
import 'component_visual.dart';
import 'match_badge.dart';

/// Clean horizontal electronics listing card inspired by the white &
/// peacock-blue Discover layout.
class ComponentCard extends StatelessWidget {
  const ComponentCard({
    super.key,
    required this.card,
    required this.onTap,
  });

  final ListingCardDto card;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final listing = card.listing;
    final owner = card.owner;
    final category = ElectronicsCategoryType.fromKey(listing.categoryKey);
    final isRequest = listing.listingType == 'requesting';
    final primaryPhoto =
        card.photoPaths.isNotEmpty ? card.photoPaths.first : null;
    final keySpecs = card.specs
        .take(3)
        .map((s) => '${s.specValue}${s.unit ?? ''}')
        .join(' · ');

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border),
            boxShadow: [
              BoxShadow(
                color: AppColors.navy.withAlpha(8),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Thumbnail
              ComponentVisual(
                category: category,
                storagePath: primaryPhoto,
                width: 92,
                height: 92,
                borderRadius: 13,
                compact: true,
              ),
              const SizedBox(width: 13),

              // Info column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            listing.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: AppColors.navy,
                              height: 1.22,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: listing.pricingType == 'free'
                                ? AppColors.successSoft
                                : AppColors.primarySoft,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            Formatters.priceCompact(
                              pricingType: listing.pricingType,
                              priceInr: listing.priceInr,
                            ),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: listing.pricingType == 'free'
                                  ? AppColors.success
                                  : AppColors.primaryDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),

                    if (keySpecs.isNotEmpty)
                      Text(
                        keySpecs,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.inkSecondary,
                        ),
                      ),

                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: AppColors.inkMuted,
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            card.distanceKm != null
                                ? '${GeoUtils.formatDistance(card.distanceKm!)} · ${listing.locality}'
                                : '${listing.locality}, ${listing.city}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.inkSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Bottom row: Provider rating/type + real compatibility pill
                    Row(
                      children: [
                        if (isRequest)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.warningSoft,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'LOOKING FOR',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: AppColors.warning,
                              ),
                            ),
                          )
                        else
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                owner.reviewCount > 0
                                    ? Icons.star_rounded
                                    : Icons.person_outline_rounded,
                                size: 14,
                                color: owner.reviewCount > 0
                                    ? AppColors.warning
                                    : AppColors.inkMuted,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                owner.reviewCount > 0
                                    ? '${owner.averageRating.toStringAsFixed(1)} (${owner.reviewCount})'
                                    : owner.name.split(' ').first,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.navy,
                                ),
                              ),
                              if (owner.isContactVerified &&
                                  owner.isIdentityVerified &&
                                  owner.reviewCount >= 2 &&
                                  owner.averageRating >= 4.0) ...[
                                const SizedBox(width: 5),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.primarySoft,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.verified_rounded,
                                        size: 12,
                                        color: AppColors.primary,
                                      ),
                                      SizedBox(width: 3),
                                      Text(
                                        'Trusted',
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                          color: AppColors.primaryDark,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ] else if (owner.isContactVerified) ...[
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.mark_email_read_outlined,
                                  size: 13,
                                  color: AppColors.cyanAccent,
                                ),
                              ],
                            ],
                          ),
                        const Spacer(),
                        if (card.compatibilityVerdict != null)
                          MatchBadge(
                            verdict: card.compatibilityVerdict!,
                            score: card.matchScore,
                            compact: true,
                          )
                        else
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceSubtle,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Text(
                              ListingConditionType.fromKey(listing.condition)
                                  .label,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppColors.inkSecondary,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
