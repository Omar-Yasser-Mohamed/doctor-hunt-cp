import 'package:doctor_hunt/app/core/routing/app_routes.dart';
import 'package:doctor_hunt/app/core/shared/models/current_user_model.dart';
import 'package:doctor_hunt/app/core/shared/notifications/notification_payload.dart';
import 'package:doctor_hunt/app/core/shared/notifications/notification_type.dart';
import 'package:doctor_hunt/app/features/common/user/presentation/controller/bloc/user_bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

enum NotificationNavigationSource {
  foreground,
  background,
  terminated,
}

@lazySingleton
class NotificationRouter {
  NotificationRouter(this._router, this._userBloc);

  final GoRouter _router;
  final UserBloc _userBloc;

  NotificationPayload? _pendingPayload;
  bool _isRouterReady = false;

  NotificationPayload? get pendingPayload => _pendingPayload;
  bool get hasPendingPayload => _pendingPayload != null;
  bool get isRouterReady => _isRouterReady;

  static const Set<String> _authPaths = {
    '/',
    '/onboarding',
    '/chooseRole',
    '/login',
    '/register',
  };

  void markRouterReady() {
    _isRouterReady = true;
  }

  void clearPending() {
    _pendingPayload = null;
  }

  /// Handles a notification tap from foreground, background, or cold start.
  ///
  /// Returns `true` if navigation was executed immediately, or `false` if the
  /// intent was deferred (waiting for router/auth) or safely ignored (invalid
  /// or unsupported payload).
  bool handleNotificationTap(
    NotificationPayload payload, {
    NotificationNavigationSource source =
        NotificationNavigationSource.background,
  }) {
    final targetLocation = _resolveTargetLocation(payload);
    if (targetLocation == null) {
      if (kDebugMode) {
        debugPrint(
          'NotificationRouter: ignored invalid/unsupported payload '
          '(type: ${payload.type.value}, appointmentId: ${payload.appointmentId})',
        );
      }
      return false;
    }

    if (!_isRouterReady || source == NotificationNavigationSource.terminated) {
      _pendingPayload = payload;
      if (_isRouterReady && _userBloc.user != null) {
        return resolvePendingNavigation(
          user: _userBloc.user,
          establishBaseRoute: true,
        );
      }
      return false;
    }

    final currentUser = _userBloc.user;
    if (currentUser == null) {
      _pendingPayload = payload;
      _navigateToLoginIfNeeded();
      return false;
    }

    final roleAllowedTarget = _validateRoleDestination(payload, currentUser);
    if (roleAllowedTarget == null) {
      return false;
    }

    final currentPath = _currentPath;
    if (currentPath == roleAllowedTarget) {
      return true;
    }

    if (source == NotificationNavigationSource.background &&
        _authPaths.contains(currentPath)) {
      _goToBaseThenPush(currentUser, roleAllowedTarget);
    } else {
      _router.push(roleAllowedTarget);
    }

    return true;
  }

  /// Attempts to consume and navigate to a previously stored pending payload.
  ///
  /// Always validates the destination against the provided [user] (or
  /// `UserBloc.user` if omitted). Never trusts any role from the payload.
  bool resolvePendingNavigation({
    CurrentUserModel? user,
    bool establishBaseRoute = true,
  }) {
    if (!_isRouterReady) {
      return false;
    }

    final payload = _pendingPayload;
    if (payload == null) {
      return false;
    }

    final activeUser = user ?? _userBloc.user;
    if (activeUser == null) {
      return false;
    }

    _pendingPayload = null;

    final targetLocation = _validateRoleDestination(payload, activeUser);
    if (targetLocation == null) {
      return false;
    }

    final currentPath = _currentPath;
    if (targetLocation == const AdminAppointmentsRoute().location) {
      _router.go(targetLocation);
      return true;
    }

    if (establishBaseRoute || _authPaths.contains(currentPath)) {
      _goToBaseThenPush(activeUser, targetLocation);
    } else if (currentPath != targetLocation) {
      _router.push(targetLocation);
    }

    return true;
  }

  String? _resolveTargetLocation(NotificationPayload payload) {
    if (!payload.isSupported) {
      return null;
    }

    if (payload.type.isAppointmentEvent) {
      if (!payload.isValidAppointmentId) {
        return null;
      }
      return AppointmentDetailsRoute(
        appointmentId: payload.appointmentId!,
      ).location;
    }

    if (payload.type == NotificationType.dailyAppointmentsSummary) {
      return const AdminAppointmentsRoute().location;
    }

    return null;
  }

  String? _validateRoleDestination(
    NotificationPayload payload,
    CurrentUserModel user,
  ) {
    final targetLocation = _resolveTargetLocation(payload);
    if (targetLocation == null) {
      return null;
    }

    if (payload.type == NotificationType.dailyAppointmentsSummary &&
        !user.isAdmin) {
      if (kDebugMode) {
        debugPrint(
          'NotificationRouter: blocked admin-only notification for non-admin user.',
        );
      }
      return null;
    }

    if (payload.type == NotificationType.reviewSubmitted && !user.isAdmin) {
      if (kDebugMode) {
        debugPrint(
          'NotificationRouter: blocked review_submitted notification for non-admin user.',
        );
      }
      return null;
    }

    return targetLocation;
  }

  void _goToBaseThenPush(CurrentUserModel user, String targetLocation) {
    final baseLocation = user.isAdmin
        ? const AdminDoctorsRoute().location
        : const PatientHomeRoute().location;

    if (targetLocation == const AdminAppointmentsRoute().location) {
      _router.go(targetLocation);
      return;
    }

    _router.go(baseLocation);
    _router.push(targetLocation);
  }

  void _navigateToLoginIfNeeded() {
    if (!_authPaths.contains(_currentPath)) {
      _router.go(const LoginRoute().location);
    }
  }

  String get _currentPath =>
      _router.routerDelegate.currentConfiguration.uri.path;
}
