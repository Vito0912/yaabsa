import 'package:backend_abs/backend_abs.dart' show supportsMediaProgressAndBookmarkRoutes;

export 'package:backend_abs/backend_abs.dart' show serverVersionAtLeast;

bool serverSupportsMediaProgressAndBookmarkRoutes(String? version) => supportsMediaProgressAndBookmarkRoutes(version);
