import '../entities/home_snapshot.dart';

abstract class HomeShareRepository {
  /// This home as a code to send; throws when not connected.
  Future<String> createCode();

  /// Reads a code out of [text] and sets this phone's home up like it;
  /// returns the shared home, whose connection is then made.
  Future<HomeSnapshot> join(String text);
}
