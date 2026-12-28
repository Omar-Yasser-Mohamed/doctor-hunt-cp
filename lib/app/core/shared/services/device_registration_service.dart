import 'package:doctor_hunt/app/core/constants/supabase_constants.dart';
import 'package:doctor_hunt/app/core/error/error_handler.dart';
import 'package:doctor_hunt/app/core/error/failure.dart';
import 'package:doctor_hunt/app/core/shared/services/installation_id_service.dart';
import 'package:doctor_hunt/app/core/shared/services/notification_permission_service.dart';
import 'package:doctor_hunt/app/core/utils/either.dart';
import 'package:doctor_hunt/generated/translations.g.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class DeviceRegistrationService {
  Future<void> registerCurrentDevice({String? fid});
  Future<Either<Failure, void>> updateDeviceLanguage({
    required String languageCode,
  });
  Future<void> deactivateCurrentDevice();
}

@LazySingleton(as: DeviceRegistrationService)
class DeviceRegistrationServiceImpl implements DeviceRegistrationService {
  DeviceRegistrationServiceImpl(
    this._supabase,
    this._installationIdService,
    this._notificationPermissionService,
  );

  final SupabaseClient _supabase;
  final InstallationIdService _installationIdService;
  final NotificationPermissionService _notificationPermissionService;

  @override
  Future<void> registerCurrentDevice({String? fid}) async {
    try {
      if (_supabase.auth.currentSession == null) {
        return;
      }

      final isGranted = await _notificationPermissionService
          .isPermissionGranted();
      if (!isGranted) {
        return;
      }

      final platform = _getPlatform();
      if (platform == null) {
        return;
      }

      if (fid == null || fid.trim().isEmpty) {
        if (kDebugMode) {
          debugPrint('FID is unavailable; skipping device registration.');
        }
        return;
      }

      final installationId = await _installationIdService
          .getOrCreateInstallationId();

      final preferredLanguage = _normalizeLanguageCode(
        LocaleSettings.currentLocale.languageCode,
      );

      await _supabase.rpc(
        SupabaseConstants.registerDeviceProcedure,
        params: {
          'p_installation_id': installationId,
          'p_fid': fid.trim(),
          'p_platform': platform,
          'p_preferred_language': preferredLanguage,
        },
      );

      if (kDebugMode) {
        debugPrint(
          'Device registered successfully for platform: $platform ($preferredLanguage)',
        );
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Device registration failed: $e');
      }
    }
  }

  @override
  Future<Either<Failure, void>> updateDeviceLanguage({
    required String languageCode,
  }) async {
    try {
      if (_supabase.auth.currentSession == null) {
        return const Right(null);
      }

      final installationId = _installationIdService.getExistingInstallationId();
      if (installationId == null) {
        return const Right(null);
      }

      final preferredLanguage = _normalizeLanguageCode(languageCode);

      await _supabase.rpc(
        SupabaseConstants.updateDeviceLanguageProcedure,
        params: {
          'p_installation_id': installationId,
          'p_preferred_language': preferredLanguage,
        },
      );

      if (kDebugMode) {
        debugPrint('Device language updated successfully: $preferredLanguage');
      }
      return const Right(null);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<void> deactivateCurrentDevice() async {
    try {
      if (_supabase.auth.currentSession == null) {
        return;
      }

      final installationId = _installationIdService.getExistingInstallationId();
      if (installationId == null) {
        return;
      }

      await _supabase.rpc(
        SupabaseConstants.deactivateDeviceProcedure,
        params: {
          'p_installation_id': installationId,
        },
      );

      if (kDebugMode) {
        debugPrint('Device deactivated successfully.');
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Device deactivation failed: $e');
      }
    }
  }

  String _normalizeLanguageCode(String? languageCode) {
    return languageCode == AppLocale.ar.languageCode
        ? AppLocale.ar.languageCode
        : AppLocale.en.languageCode;
  }

  String? _getPlatform() {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return 'android';
      case TargetPlatform.iOS:
        return 'ios';
      default:
        return null;
    }
  }
}
