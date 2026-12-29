enum CacheBucket {
  libraries,
  libraryDetails,
  libraryItems,
  itemDetails,
  itemChild,
  libraryFilterData,
  librarySeries,
  playlists,
  collections,
  userProfile;

  static const String extraKey = 'yaabsaCacheBucket';
  static const String noCacheExtraKey = 'noCache';
  static const String fallbackOnNetworkErrorOnlyKey = 'cacheFallbackOnNetworkErrorOnly';
}
