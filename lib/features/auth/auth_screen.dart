import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/relife_logo.dart';
import '../../domain/models/electronics_specs.dart';
import '../../domain/models/geo_location.dart';
import '../../state/app_scope.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isRegister = false;
  final _formKey = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _orgCtrl = TextEditingController();
  final _bioCtrl = TextEditingController();

  String _accountIntent = 'both';
  GeoLocation? _selectedLocation;
  final Set<ElectronicsCategoryType> _interests = {
    ElectronicsCategoryType.memoryStorage,
    ElectronicsCategoryType.powerSupplies,
  };
  String? _errorMessage;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    _orgCtrl.dispose();
    _bioCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _errorMessage = null);
    final state = AppScope.read(context);
    final loc = _selectedLocation ?? state.presetLocations.first;

    try {
      if (_isRegister) {
        await state.register(
          name: _nameCtrl.text,
          email: _emailCtrl.text,
          phone: _phoneCtrl.text.trim().isEmpty ? null : _phoneCtrl.text.trim(),
          password: _passwordCtrl.text,
          accountIntent: _accountIntent,
          location: loc,
          interests: _interests.toList(),
          bio: _bioCtrl.text,
          organization: _orgCtrl.text,
        );
      } else {
        await state.signIn(
          email: _emailCtrl.text,
          password: _passwordCtrl.text,
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _errorMessage = state.formatError(e));
      }
    }
  }

  void _fillExistingAccount(String email, String password) {
    setState(() {
      _isRegister = false;
      _emailCtrl.text = email;
      _passwordCtrl.text = password;
      _errorMessage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final presets = state.presetLocations;
    _selectedLocation ??= presets.first;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 24, 22, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const RelifeBrandHeader(logoSize: 32, fontSize: 23),
                  const SizedBox(height: 18),
                  Text(
                    _isRegister
                        ? 'Create your RELIFE account'
                        : 'Sign in to RELIFE',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Discover, verify, and exchange compatible electronic components nearby with PostgreSQL-backed technical matching.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 20),

                  // Mode switcher
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceMuted,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _TabPill(
                            label: 'Sign In',
                            selected: !_isRegister,
                            onTap: () => setState(() {
                              _isRegister = false;
                              _errorMessage = null;
                            }),
                          ),
                        ),
                        Expanded(
                          child: _TabPill(
                            label: 'Register',
                            selected: _isRegister,
                            onTap: () => setState(() {
                              _isRegister = true;
                              _errorMessage = null;
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  if (_errorMessage != null) ...[
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.dangerSoft,
                        borderRadius: BorderRadius.circular(12),
                        border:
                            Border.all(color: AppColors.danger.withAlpha(80)),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.error_outline_rounded,
                            color: AppColors.danger,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _errorMessage!,
                              style: const TextStyle(
                                color: AppColors.danger,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],

                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_isRegister) ...[
                          TextFormField(
                            controller: _nameCtrl,
                            textCapitalization: TextCapitalization.words,
                            decoration: const InputDecoration(
                              labelText: 'Full Name',
                              prefixIcon: Icon(Icons.person_outline_rounded),
                            ),
                            validator: (v) =>
                                (v == null || v.trim().length < 2)
                                    ? 'Enter at least 2 characters'
                                    : null,
                          ),
                          const SizedBox(height: 12),
                        ],
                        TextFormField(
                          controller: _emailCtrl,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            labelText: 'Email Address',
                            hintText: 'you@domain.com',
                            prefixIcon: Icon(Icons.email_outlined),
                          ),
                          validator: (v) => (v == null ||
                                  !v.contains('@') ||
                                  !v.contains('.'))
                              ? 'Enter a valid email address'
                              : null,
                        ),
                        const SizedBox(height: 12),
                        if (_isRegister) ...[
                          TextFormField(
                            controller: _phoneCtrl,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                              labelText: 'Phone Number (Optional)',
                              hintText: '+91-98XXXXXXXX',
                              prefixIcon: Icon(Icons.phone_outlined),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        TextFormField(
                          controller: _passwordCtrl,
                          obscureText: true,
                          decoration: const InputDecoration(
                            labelText: 'Password',
                            prefixIcon: Icon(Icons.lock_outline_rounded),
                          ),
                          validator: (v) => (v == null || v.length < 6)
                              ? 'Minimum 6 characters required'
                              : null,
                        ),
                        if (_isRegister) ...[
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _orgCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Lab / Repair Bench / Org (Optional)',
                              prefixIcon: Icon(Icons.business_outlined),
                            ),
                          ),
                          const SizedBox(height: 12),
                          DropdownButtonFormField<GeoLocation>(
                            initialValue: _selectedLocation,
                            decoration: const InputDecoration(
                              labelText: 'Primary Locality',
                              prefixIcon: Icon(Icons.location_on_outlined),
                            ),
                            items: presets
                                .map(
                                  (loc) => DropdownMenuItem(
                                    value: loc,
                                    child: Text(loc.displayLabel),
                                  ),
                                )
                                .toList(),
                            onChanged: (v) {
                              if (v != null) {
                                setState(() => _selectedLocation = v);
                              }
                            },
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'Account Usage',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            children: const [
                              ('both', 'Offer & Request'),
                              ('provider', 'Offer Components'),
                              ('seeker', 'Find Components'),
                            ]
                                .map(
                                  (e) => ChoiceChip(
                                    label: Text(e.$2),
                                    selected: _accountIntent == e.$1,
                                    onSelected: (_) => setState(
                                      () => _accountIntent = e.$1,
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'Electronics Interests',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: ElectronicsCategoryType.values.map((cat) {
                              final selected = _interests.contains(cat);
                              return FilterChip(
                                avatar: Icon(
                                  cat.icon,
                                  size: 16,
                                  color: selected
                                      ? AppColors.primary
                                      : AppColors.inkSecondary,
                                ),
                                label: Text(cat.shortLabel),
                                selected: selected,
                                onSelected: (val) {
                                  setState(() {
                                    if (val) {
                                      _interests.add(cat);
                                    } else if (_interests.length > 1) {
                                      _interests.remove(cat);
                                    }
                                  });
                                },
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _bioCtrl,
                            maxLines: 2,
                            decoration: const InputDecoration(
                              labelText: 'Short Bio (Optional)',
                              hintText: 'Electronics background or lab focus',
                            ),
                          ),
                        ],
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: state.isAuthBusy ? null : _submit,
                            child: state.isAuthBusy
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text(
                                    _isRegister
                                        ? 'Create Verified Account'
                                        : 'Sign In',
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  if (!_isRegister) ...[
                    const SizedBox(height: 22),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceSubtle,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Test Accounts (Live Serverpod PostgreSQL)',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: AppColors.navy,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              ActionChip(
                                avatar: const Icon(
                                  Icons.verified_rounded,
                                  size: 16,
                                  color: AppColors.primary,
                                ),
                                label: const Text('Maya (Provider)'),
                                onPressed: () => _fillExistingAccount(
                                  'maya@relife.in',
                                  'Relife@123',
                                ),
                              ),
                              ActionChip(
                                avatar: const Icon(
                                  Icons.verified_rounded,
                                  size: 16,
                                  color: AppColors.primary,
                                ),
                                label: const Text('Rohan (Provider)'),
                                onPressed: () => _fillExistingAccount(
                                  'rohan@relife.in',
                                  'Relife@123',
                                ),
                              ),
                              ActionChip(
                                avatar: const Icon(
                                  Icons.verified_rounded,
                                  size: 16,
                                  color: AppColors.primary,
                                ),
                                label: const Text('Kabir (Provider)'),
                                onPressed: () => _fillExistingAccount(
                                  'kabir@relife.in',
                                  'Relife@123',
                                ),
                              ),
                              ActionChip(
                                avatar: const Icon(
                                  Icons.verified_rounded,
                                  size: 16,
                                  color: AppColors.primary,
                                ),
                                label: const Text('Priya (Provider)'),
                                onPressed: () => _fillExistingAccount(
                                  'priya@relife.in',
                                  'Relife@123',
                                ),
                              ),
                              ActionChip(
                                avatar: const Icon(
                                  Icons.search_rounded,
                                  size: 16,
                                  color: AppColors.cyanAccent,
                                ),
                                label: const Text('Vikram (Seeker)'),
                                onPressed: () => _fillExistingAccount(
                                  'vikram@relife.in',
                                  'Relife@123',
                                ),
                              ),
                              ActionChip(
                                avatar: const Icon(
                                  Icons.admin_panel_settings_outlined,
                                  size: 16,
                                  color: AppColors.navy,
                                ),
                                label: const Text('Admin'),
                                onPressed: () => _fillExistingAccount(
                                  'admin@relife.in',
                                  'Admin@123',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TabPill extends StatelessWidget {
  const _TabPill({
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
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.navy.withAlpha(14),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? AppColors.navy : AppColors.inkSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
