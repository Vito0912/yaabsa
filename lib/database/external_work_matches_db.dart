part of 'app_database.dart';

extension ExternalWorkMatchesDb on AppDatabase {
  Future<ExternalWorkMatchEntry?> getExternalWorkMatch({required String userId, required String itemId}) {
    final query = select(externalWorkMatches)..where((tbl) => tbl.userId.equals(userId) & tbl.itemId.equals(itemId));
    return query.getSingleOrNull();
  }

  Future<void> upsertExternalWorkMatch({
    required String userId,
    required String itemId,
    required String? workId,
    required String status,
  }) {
    return into(externalWorkMatches).insertOnConflictUpdate(
      ExternalWorkMatchesCompanion.insert(
        userId: userId,
        itemId: itemId,
        workId: Value(workId),
        status: status,
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> deleteExternalWorkMatch({required String userId, required String itemId}) {
    return (delete(externalWorkMatches)..where((tbl) => tbl.userId.equals(userId) & tbl.itemId.equals(itemId))).go();
  }

  Future<void> clearExternalWorkMatchesForUser(String userId) {
    return (delete(externalWorkMatches)..where((tbl) => tbl.userId.equals(userId))).go();
  }
}
