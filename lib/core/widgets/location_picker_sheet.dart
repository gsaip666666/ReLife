import 'package:flutter/material.dart';

import '../../domain/models/geo_location.dart';
import '../../state/app_scope.dart';
import '../theme/app_colors.dart';

Future<GeoLocation?> showLocationPickerSheet(
  BuildContext context, {
  bool updateGlobalLocation = true,
}) {
  return showModalBottomSheet<GeoLocation>(
    context: context,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) => _LocationPickerContent(
      updateGlobalLocation: updateGlobalLocation,
    ),
  );
}

class _LocationPickerContent extends StatelessWidget {
  const _LocationPickerContent({required this.updateGlobalLocation});

  final bool updateGlobalLocation;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final active = state.activeLocation;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Select Discovery Location',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              state.locationNote,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: state.isLocating
                    ? null
                    : () async {
                        await state.refreshDeviceLocation();
                        if (context.mounted) {
                          Navigator.of(context).pop(state.activeLocation);
                        }
                      },
                icon: state.isLocating
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.my_location_rounded, size: 18),
                label: Text(
                  state.isLocating
                      ? 'Detecting device GPS...'
                      : 'Use Live Device GPS',
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'MANUAL LOCALITY SELECTION',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.7,
                  ),
            ),
            const SizedBox(height: 8),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: state.presetLocations.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final loc = state.presetLocations[index];
                  final isSelected = loc.locality == active.locality;
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      isSelected
                          ? Icons.radio_button_checked_rounded
                          : Icons.location_on_outlined,
                      color:
                          isSelected ? AppColors.primary : AppColors.inkMuted,
                    ),
                    title: Text(
                      loc.locality,
                      style: TextStyle(
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(loc.city),
                    onTap: () {
                      if (updateGlobalLocation) {
                        state.selectPresetLocation(loc);
                      }
                      Navigator.of(context).pop(loc);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
