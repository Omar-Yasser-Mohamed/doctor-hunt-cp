import 'package:doctor_hunt/app/core/constants/supabase_constants.dart';
import 'package:doctor_hunt/app/features/common/notifications/data/models/app_notification_model.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class NotificationsService {
  Future<List<AppNotificationModel>> getNotifications({
    int page = 1,
    int limit = 20,
  });
  Future<int> getUnreadCount();
  Future<void> markAsRead(String notificationId);
  Future<void> markAllAsRead();
  void subscribeToNotifications({
    required void Function(AppNotificationModel notification) onInsert,
    required void Function(AppNotificationModel notification) onUpdate,
  });
  Future<void> unsubscribe();
}

@LazySingleton(as: NotificationsService)
class NotificationsServiceImpl implements NotificationsService {
  NotificationsServiceImpl(this._client);

  final SupabaseClient _client;
  RealtimeChannel? _channel;
  String? _subscribedUserId;

  String? get _currentUserId => _client.auth.currentUser?.id;

  @override
  Future<List<AppNotificationModel>> getNotifications({
    int page = 1,
    int limit = 20,
  }) async {
    final userId = _currentUserId;
    if (userId == null) {
      throw const AuthException(
        'User is not authenticated',
        code: 'user_not_authenticated',
      );
    }

    final from = (page - 1) * limit;
    final to = from + limit - 1;

    final response = await _client
        .from(SupabaseConstants.notificationsTable)
        .select()
        .eq('recipient_user_id', userId)
        .order('created_at', ascending: false)
        .range(from, to);

    return response
        .map<AppNotificationModel>(
          (json) => AppNotificationModel.fromJson(json),
        )
        .toList();
  }

  @override
  Future<int> getUnreadCount() async {
    final userId = _currentUserId;
    if (userId == null) {
      return 0;
    }

    final response = await _client
        .from(SupabaseConstants.notificationsTable)
        .select('id')
        .eq('recipient_user_id', userId)
        .isFilter('read_at', null)
        .count(CountOption.exact);

    return response.count;
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    final userId = _currentUserId;
    if (userId == null) {
      throw const AuthException(
        'User is not authenticated',
        code: 'user_not_authenticated',
      );
    }

    await _client
        .from(SupabaseConstants.notificationsTable)
        .update({
          'read_at': DateTime.now().toUtc().toIso8601String(),
        })
        .eq('id', notificationId)
        .eq('recipient_user_id', userId);
  }

  @override
  Future<void> markAllAsRead() async {
    final userId = _currentUserId;
    if (userId == null) {
      throw const AuthException(
        'User is not authenticated',
        code: 'user_not_authenticated',
      );
    }

    await _client
        .from(SupabaseConstants.notificationsTable)
        .update({
          'read_at': DateTime.now().toUtc().toIso8601String(),
        })
        .eq('recipient_user_id', userId)
        .isFilter('read_at', null);
  }

  @override
  void subscribeToNotifications({
    required void Function(AppNotificationModel notification) onInsert,
    required void Function(AppNotificationModel notification) onUpdate,
  }) {
    final userId = _currentUserId;
    if (userId == null) {
      return;
    }

    if (_channel != null && _subscribedUserId == userId) {
      return;
    }

    unsubscribe();

    _subscribedUserId = userId;
    _channel = _client
        .channel('public:${SupabaseConstants.notificationsTable}:$userId')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: SupabaseConstants.notificationsTable,
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'recipient_user_id',
            value: userId,
          ),
          callback: (payload) {
            final record = payload.newRecord;
            if (record.isEmpty) return;
            onInsert(AppNotificationModel.fromJson(record));
          },
        )
        .onPostgresChanges(
          event: PostgresChangeEvent.update,
          schema: 'public',
          table: SupabaseConstants.notificationsTable,
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'recipient_user_id',
            value: userId,
          ),
          callback: (payload) {
            final record = payload.newRecord;
            if (record.isEmpty) return;
            onUpdate(AppNotificationModel.fromJson(record));
          },
        )
        .subscribe();
  }

  @override
  Future<void> unsubscribe() async {
    final channel = _channel;
    _channel = null;
    _subscribedUserId = null;
    if (channel != null) {
      await _client.removeChannel(channel);
    }
  }
}
