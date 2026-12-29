part of 'app_database.dart';

String? _trimToNull(String? value) {
  final trimmed = value?.trim();
  if (trimmed == null || trimmed.isEmpty) {
    return null;
  }

  return trimmed;
}

extension StoredUserAuthUpdates on AppDatabase {
  User? _decodeStoredUserRow(StoredUserEntry row) {
    try {
      return User.fromJson(jsonDecode(row.userDataJson));
    } catch (e, s) {
      logger(
        'ERROR decoding stored user metadata. Row ID: ${row.id}. Error: ${e.runtimeType}. Stack: $s',
        tag: 'AppDatabase',
        level: InfoLevel.error,
      );
      return null;
    }
  }

  Future<bool> hasStoredUserRow(String userId) async {
    final row =
        await (selectOnly(storedUsers)
              ..addColumns([storedUsers.id])
              ..where(storedUsers.id.equals(userId))
              ..limit(1))
            .getSingleOrNull();

    return row != null;
  }

  Future<StoredUserEntry?> getStoredUserRow(String userId) {
    return (select(storedUsers)..where((tbl) => tbl.id.equals(userId))).getSingleOrNull();
  }

  Future<List<StoredUserEntry>> getAllStoredUserRows() {
    return select(storedUsers).get();
  }

  Future<String> getStoredUserBackendType(String userId) async {
    final row = await getStoredUserRow(userId);
    final rawType = _trimToNull(row?.backendType);
    return rawType ?? 'abs';
  }

  Stream<StoredUserEntry?> watchStoredUserRow(String userId) {
    return (select(storedUsers)..where((tbl) => tbl.id.equals(userId))).watchSingleOrNull();
  }

  Future<User?> getStoredUserMetadata(String userId) async {
    final row = await (select(storedUsers)..where((tbl) => tbl.id.equals(userId))).getSingleOrNull();
    if (row == null) {
      return null;
    }

    return _decodeStoredUserRow(row);
  }

  Future<List<User>> getAllStoredUsersMetadata() async {
    final rows = await select(storedUsers).get();
    final users = <User>[];

    for (final row in rows) {
      final decoded = _decodeStoredUserRow(row);
      if (decoded != null) {
        users.add(decoded);
      }
    }

    return users;
  }

  Future<String?> getReauthenticationReason(String userId) async {
    final entry = await getUserSetting(userId, SettingKeys.authReauthenticationReason);
    return _trimToNull(entry?.value);
  }

  Stream<String?> watchReauthenticationReason(String userId) {
    return watchUserSetting(
      userId,
      SettingKeys.authReauthenticationReason,
    ).map((entry) => _trimToNull(entry?.value)).distinct();
  }

  Future<void> markReauthenticationRequired(String userId, String reason) async {
    if (!await hasStoredUserRow(userId)) {
      return;
    }

    final normalizedReason = _trimToNull(reason) ?? 'reauthenticationRequired';
    await setUserSetting(userId, SettingKeys.authReauthenticationReason, normalizedReason);
  }

  Future<void> clearReauthenticationRequired(String userId) {
    return (delete(
      userSettings,
    )..where((tbl) => tbl.userId.equals(userId) & tbl.key.equals(SettingKeys.authReauthenticationReason))).go();
  }

  Future<void> updateStoredUserMetadata(User user) async {
    if (!await hasStoredUserRow(user.id)) {
      return;
    }

    final sanitized = _sanitizeUserForStorage(user);
    await (update(storedUsers)..where((tbl) => tbl.id.equals(user.id))).write(
      StoredUsersCompanion(userDataJson: Value(jsonEncode(sanitized.toJson()))),
    );
  }

  Future<bool> saveRefreshedUserSession({required User user, String? previousRefreshToken}) async {
    if (!await hasStoredUserRow(user.id)) {
      return false;
    }

    final nextAccessToken = nonEmptyAuthSecret(user.accessToken) ?? nonEmptyAuthSecret(user.token);
    final nextRefreshToken = nonEmptyAuthSecret(user.refreshToken) ?? nonEmptyAuthSecret(previousRefreshToken);

    await _authSecretStore.writeForUser(
      user.id,
      legacyToken: null,
      accessToken: nextAccessToken,
      refreshToken: nextRefreshToken,
      apiKey: null,
      clearMissing: true,
    );

    if (!await hasStoredUserRow(user.id)) {
      await _authSecretStore.deleteForUser(user.id);
      return false;
    }

    final sanitized = _sanitizeUserForStorage(user);
    await transaction(() async {
      await (update(storedUsers)..where((tbl) => tbl.id.equals(user.id))).write(
        StoredUsersCompanion(userDataJson: Value(jsonEncode(sanitized.toJson()))),
      );
      await clearReauthenticationRequired(user.id);
    });

    return true;
  }

  Future<void> saveSignedInAccount(User user, {String backendType = 'abs', String? remoteUserId}) async {
    await _authSecretStore.writeForUser(
      user.id,
      legacyToken: nonEmptyAuthSecret(user.token),
      accessToken: nonEmptyAuthSecret(user.accessToken),
      refreshToken: nonEmptyAuthSecret(user.refreshToken),
      apiKey: nonEmptyAuthSecret(user.apiKey),
      clearMissing: true,
    );

    final sanitized = _sanitizeUserForStorage(user);
    final normalizedBackendType = _trimToNull(backendType) ?? 'abs';
    final normalizedRemoteUserId = _trimToNull(remoteUserId) ?? sanitized.id;
    final companion = StoredUsersCompanion(
      id: Value(sanitized.id),
      backendType: Value(normalizedBackendType),
      remoteUserId: Value(normalizedRemoteUserId),
      userDataJson: Value(jsonEncode(sanitized.toJson())),
    );

    await transaction(() async {
      await into(storedUsers).insert(companion, mode: InsertMode.replace);
      await clearReauthenticationRequired(user.id);
    });
  }

  Future<void> removeStoredAccountPermanently(String userId) async {
    await _authSecretStore.deleteForUser(userId);

    await transaction(() async {
      final profiles = await getSmartDownloadProfiles(userId);
      final profileIds = profiles.map((profile) => profile.id).toList(growable: false);

      await deleteStoredMediaProgressByUser(userId);
      await deleteStoredBookmarkSyncByUser(userId);
      await deleteBookPlaybackSpeedsByUser(userId);
      await clearExternalWorkMatchesForUser(userId);
      await (delete(listeningDownloadProgress)..where((row) => row.userId.equals(userId))).go();
      await (delete(storedSyncs)..where((row) => row.userId.equals(userId))).go();
      await (delete(userSettings)..where((row) => row.userId.equals(userId))).go();

      if (profileIds.isNotEmpty) {
        await (delete(smartDownloadClaims)..where((row) => row.profileId.isIn(profileIds))).go();
        await (delete(smartDownloadSources)..where((row) => row.profileId.isIn(profileIds))).go();
      }
      await (delete(smartDownloadProfiles)..where((row) => row.userId.equals(userId))).go();

      await (delete(storedDownloads)..where((row) => row.userId.equals(userId))).go();
      try {
        await (delete(storedDownloadFiles)..where((row) => row.userId.equals(userId))).go();
      } catch (error) {
        if (!_isStoredDownloadFilesUnavailable(error)) {
          rethrow;
        }
      }

      await (delete(storedUsers)..where((tbl) => tbl.id.equals(userId))).go();
    });

    _storedDownloadCache.removeWhere((key, _) => key.startsWith('$userId\u0000'));
  }
}
