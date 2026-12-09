import '../../../../core/errors/app_exception.dart';
import '../../domain/entities/home_snapshot.dart';
import '../../domain/repositories/home_share_repository.dart';
import '../datasources/home_share_codec.dart';
import '../datasources/home_share_local_data_source.dart';

class HomeShareRepositoryImpl implements HomeShareRepository {
  final HomeShareLocalDataSource localDataSource;

  HomeShareRepositoryImpl({required this.localDataSource});

  @override
  Future<String> createCode() async {
    final home = await localDataSource.read();
    if (home == null) throw const AppException(AppErrorType.notConfigured);
    return HomeShareCodec.encode(home);
  }

  @override
  Future<HomeSnapshot> join(String text) async {
    final HomeSnapshot home;
    try {
      home = HomeShareCodec.decode(text);
    } on FormatException catch (e) {
      throw AppException(
        AppErrorType.invalidResponse,
        message: 'share:${e.message}',
      );
    }
    await localDataSource.apply(home);
    return home;
  }
}
