import '../../../../core/errors/app_exception.dart';
import '../../../../core/network/http_calls.dart';
import '../../domain/entities/config_flow_step.dart';
import 'config_flow_parser.dart';

abstract class ConfigFlowRemoteDataSource {
  Future<ConfigFlowStep> start(String handler);
  Future<ConfigFlowStep> submit(String flowId, Map<String, dynamic> data);
  Future<ConfigFlowStep> get(String flowId);
  Future<void> abort(String flowId);
}

/// Home Assistant's config-flow REST API (`/api/config/config_entries/flow`).
/// It needs an administrator's token.
class ConfigFlowRemoteDataSourceImpl implements ConfigFlowRemoteDataSource {
  final HttpCalls http;

  ConfigFlowRemoteDataSourceImpl(this.http);

  static const _path = '/api/config/config_entries/flow';

  ConfigFlowStep _parse(dynamic data) {
    if (data is! Map) {
      throw AppException(AppErrorType.invalidResponse, message: '$data');
    }
    return ConfigFlowParser.parse(Map<String, dynamic>.from(data));
  }

  @override
  Future<ConfigFlowStep> start(String handler) async {
    final response = await http.post(
      _path,
      data: {'handler': handler, 'show_advanced_options': false},
    );
    if (response?.statusCode == 404) {
      throw AppException(
        AppErrorType.serverError,
        message: 'integration_not_found:$handler',
      );
    }
    return _parse(response?.data);
  }

  @override
  Future<ConfigFlowStep> submit(
    String flowId,
    Map<String, dynamic> data,
  ) async => _parse((await http.post('$_path/$flowId', data: data))?.data);

  @override
  Future<ConfigFlowStep> get(String flowId) async =>
      _parse((await http.get('$_path/$flowId'))?.data);

  @override
  Future<void> abort(String flowId) async => http.delete('$_path/$flowId');
}
