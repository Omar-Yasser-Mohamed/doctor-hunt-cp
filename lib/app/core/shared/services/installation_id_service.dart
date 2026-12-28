import 'package:doctor_hunt/app/core/constants/hive_constants.dart';
import 'package:doctor_hunt/app/core/shared/services/storage_service.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

abstract class InstallationIdService {
  Future<String> getOrCreateInstallationId();
  String? getExistingInstallationId();
}

@LazySingleton(as: InstallationIdService)
class InstallationIdServiceImpl implements InstallationIdService {
  InstallationIdServiceImpl(this._storageService, this._uuid);

  final StorageService _storageService;
  final Uuid _uuid;

  @override
  Future<String> getOrCreateInstallationId() async {
    final existing = getExistingInstallationId();
    if (existing != null) {
      return existing;
    }

    final newId = _uuid.v4();
    await _storageService.saveString(HiveConstants.installationIdKey, newId);
    return newId;
  }

  @override
  String? getExistingInstallationId() {
    final stored = _storageService.getString(HiveConstants.installationIdKey);
    if (stored != null && Uuid.isValidUUID(fromString: stored)) {
      return stored;
    }
    return null;
  }
}
