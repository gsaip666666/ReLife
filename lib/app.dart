import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'data/local/device_location_service.dart';
import 'data/local/device_media_service.dart';
import 'data/serverpod/serverpod_backend_gateway.dart';
import 'domain/services/location_service.dart';
import 'domain/services/media_service.dart';
import 'domain/services/relife_backend_gateway.dart';
import 'features/auth/auth_screen.dart';
import 'features/shell/main_shell.dart';
import 'state/app_scope.dart';
import 'state/app_state.dart';

class RelifeApp extends StatefulWidget {
  const RelifeApp({
    super.key,
    this.api,
    this.locationService,
    this.mediaService,
  });

  final RelifeBackendGateway? api;
  final LocationService? locationService;
  final MediaService? mediaService;

  @override
  State<RelifeApp> createState() => _RelifeAppState();
}

class _RelifeAppState extends State<RelifeApp> {
  late final AppState _appState;

  @override
  void initState() {
    super.initState();
    _appState = AppState(
      api: widget.api ?? ServerpodBackendGateway(),
      locationService: widget.locationService ?? DeviceLocationService(),
      mediaService: widget.mediaService ?? DeviceMediaService(),
    );
  }

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: _appState,
      child: MaterialApp(
        title: 'RELIFE',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: ListenableBuilder(
          listenable: _appState,
          builder: (context, _) {
            if (_appState.isAuthenticated) {
              return const MainShell();
            }
            return const AuthScreen();
          },
        ),
      ),
    );
  }
}
