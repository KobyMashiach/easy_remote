import '../../domain/entities/config_flow_step.dart';

/// Reads the config-flow API's JSON: both voluptuous-serialized fields
/// (`{"name","type":"string"}`) and selector fields
/// (`{"name","selector":{"qr_code":{"data":…}}}`).
abstract class ConfigFlowParser {
  static ConfigFlowStep parse(Map<String, dynamic> json) {
    final type = switch (json['type']) {
      'form' => FlowStepType.form,
      'create_entry' => FlowStepType.createEntry,
      'abort' => FlowStepType.abort,
      'progress' => FlowStepType.progress,
      'menu' => FlowStepType.menu,
      'external' => FlowStepType.external,
      _ => FlowStepType.unknown,
    };
    final menu = json['menu_options'];
    return ConfigFlowStep(
      flowId: '${json['flow_id'] ?? ''}',
      handler: '${json['handler'] ?? ''}',
      type: type,
      stepId: json['step_id'] as String?,
      fields: [
        for (final raw
            in (json['data_schema'] as List? ?? const []).whereType<Map>())
          field(Map<String, dynamic>.from(raw)),
      ],
      errors: _stringMap(json['errors']),
      placeholders: _stringMap(json['description_placeholders']),
      reason: json['reason'] as String?,
      title: json['title'] as String?,
      menuOptions: switch (menu) {
        List() => menu.map((e) => '$e').toList(),
        Map() => menu.keys.map((e) => '$e').toList(),
        _ => const [],
      },
    );
  }

  static FlowField field(Map<String, dynamic> raw) {
    final name = '${raw['name']}';
    final required = raw['required'] == true;
    final defaultValue = raw['default'];
    final selector = raw['selector'];
    if (selector is Map && selector.isNotEmpty) {
      final kind = '${selector.keys.first}';
      final config = selector.values.first is Map
          ? selector.values.first as Map
          : const {};
      return switch (kind) {
        'qr_code' => FlowField(
          name: name,
          type: FlowFieldType.qrCode,
          qrData: config['data'] as String?,
        ),
        'text' => FlowField(
          name: name,
          type: FlowFieldType.text,
          required: required,
          defaultValue: defaultValue,
        ),
        'number' => FlowField(
          name: name,
          type: FlowFieldType.number,
          required: required,
          defaultValue: defaultValue,
        ),
        'boolean' => FlowField(
          name: name,
          type: FlowFieldType.boolean,
          required: required,
          defaultValue: defaultValue,
        ),
        'select' => FlowField(
          name: name,
          type: FlowFieldType.select,
          required: required,
          defaultValue: defaultValue,
          options: _options(config['options']),
        ),
        _ => FlowField(
          name: name,
          type: FlowFieldType.unsupported,
          required: required,
        ),
      };
    }
    return switch (raw['type']) {
      'string' => FlowField(
        name: name,
        type: FlowFieldType.text,
        required: required,
        defaultValue: defaultValue,
      ),
      'integer' || 'float' => FlowField(
        name: name,
        type: FlowFieldType.number,
        required: required,
        defaultValue: defaultValue,
      ),
      'boolean' => FlowField(
        name: name,
        type: FlowFieldType.boolean,
        required: required,
        defaultValue: defaultValue,
      ),
      'select' || 'multi_select' => FlowField(
        name: name,
        type: FlowFieldType.select,
        required: required,
        defaultValue: defaultValue,
        options: _options(raw['options']),
      ),
      _ => FlowField(
        name: name,
        type: FlowFieldType.unsupported,
        required: required,
      ),
    };
  }

  /// Options come as `[[value, label], …]`, `[{value, label}, …]`,
  /// `["value", …]` or `{value: label}`.
  static List<FlowFieldOption> _options(Object? raw) => switch (raw) {
    List() => [
      for (final o in raw)
        switch (o) {
          List() when o.length >= 2 => FlowFieldOption('${o[0]}', '${o[1]}'),
          Map() => FlowFieldOption(
            '${o['value']}',
            '${o['label'] ?? o['value']}',
          ),
          _ => FlowFieldOption('$o', '$o'),
        },
    ],
    Map() => [
      for (final e in raw.entries) FlowFieldOption('${e.key}', '${e.value}'),
    ],
    _ => const [],
  };

  static Map<String, String> _stringMap(Object? raw) => raw is Map
      ? {for (final e in raw.entries) '${e.key}': '${e.value}'}
      : const {};
}
