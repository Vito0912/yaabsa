String trimTrailingSlash(String url) {
  final trimmed = url.trim();
  if (trimmed.endsWith('/')) {
    return trimmed.substring(0, trimmed.length - 1);
  }

  return trimmed;
}

String? normalizeServerUrl(String input) {
  final trimmedInput = input.trim();
  if (trimmedInput.isEmpty) {
    return null;
  }

  final lowerInput = trimmedInput.toLowerCase();
  final hasExplicitHttpScheme = RegExp(r'^https?://').hasMatch(lowerInput);
  final hasExplicitScheme = lowerInput.contains('://');
  final isIncompleteHttpScheme =
      lowerInput == 'http' || lowerInput == 'https' || RegExp(r'^https?:/{0,2}$').hasMatch(lowerInput);

  if (isIncompleteHttpScheme || (hasExplicitScheme && !hasExplicitHttpScheme)) {
    return null;
  }

  final withScheme = hasExplicitHttpScheme ? trimmedInput : 'https://$trimmedInput';
  final uri = Uri.tryParse(withScheme);
  final scheme = uri?.scheme.toLowerCase();

  if (uri == null || !uri.hasAuthority || uri.host.isEmpty || (scheme != 'http' && scheme != 'https')) {
    return null;
  }

  final pathSegments = uri.pathSegments.where((segment) => segment.trim().isNotEmpty).toList(growable: false);
  final normalizedPath = pathSegments.isEmpty ? '' : '/${pathSegments.join('/')}';

  final normalized = uri.replace(path: normalizedPath, query: null, fragment: null).toString();
  return trimTrailingSlash(normalized);
}

String joinUrlPath(String baseUrl, String path) {
  final normalizedBase = trimTrailingSlash(baseUrl);
  if (path.isEmpty) {
    return normalizedBase;
  }

  final normalizedPath = path.startsWith('/') ? path : '/$path';
  return '$normalizedBase$normalizedPath';
}

String? resolveRelativeUri({required String baseUrl, required String? rawPath}) {
  final trimmed = rawPath?.trim();
  if (trimmed == null || trimmed.isEmpty) {
    return null;
  }

  if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
    return trimmed;
  }

  return joinUrlPath(baseUrl, trimmed);
}
