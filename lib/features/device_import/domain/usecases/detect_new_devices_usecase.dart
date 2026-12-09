import '../../../devices/domain/entities/ha_entity.dart';
import '../../../devices/domain/repositories/devices_repository.dart';

/// Which controllable devices appeared on the server since [snapshot] —
/// what an import just brought in. Integrations add their entities a few
/// seconds after setup finishes, so it polls for a while.
class DetectNewDevicesUseCase {
  final DevicesRepository repository;
  DetectNewDevicesUseCase(this.repository);

  Future<Set<String>> snapshot() async => {
    for (final e in await repository.getStates()) e.entityId,
  };

  Future<List<HaEntity>> call(
    Set<String> snapshot, {
    Duration timeout = const Duration(seconds: 20),
    Duration interval = const Duration(seconds: 2),
  }) async {
    final deadline = DateTime.now().add(timeout);
    var found = <HaEntity>[];
    var stableRounds = 0;
    while (DateTime.now().isBefore(deadline)) {
      await Future<void>.delayed(interval);
      final next = (await repository.getStates())
          .where(
            (e) =>
                !snapshot.contains(e.entityId) &&
                (e.isToggleable || e.domain == 'remote'),
          )
          .toList();
      // Stop once the new set has stopped growing for two polls.
      stableRounds = next.isNotEmpty && next.length == found.length
          ? stableRounds + 1
          : 0;
      found = next;
      if (stableRounds >= 2) break;
    }
    return found..sort((a, b) => a.friendlyName.compareTo(b.friendlyName));
  }
}
