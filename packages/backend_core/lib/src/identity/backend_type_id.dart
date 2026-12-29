extension type const BackendTypeId(String value) {
  static const BackendTypeId abs = BackendTypeId('abs');
  static const BackendTypeId audiosilo = BackendTypeId('audiosilo');
  static const BackendTypeId storyteller = BackendTypeId('storyteller');

  bool get isAbs => value == 'abs';
  bool get isAudioSilo => value == 'audiosilo';
  bool get isStoryteller => value == 'storyteller';
}
