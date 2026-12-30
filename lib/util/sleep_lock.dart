import 'package:wakelock_plus/wakelock_plus.dart';

typedef ReleaseSleepLock = Future<void> Function();

Future<ReleaseSleepLock> acquireSleepLock({
  Future<void> Function({required bool enable}) toggle = WakelockPlus.toggle,
}) async {
  await toggle(enable: true);
  return () => toggle(enable: false);
}
