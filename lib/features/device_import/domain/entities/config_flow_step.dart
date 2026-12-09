/// One step of a Home Assistant config flow (an integration's setup
/// wizard), as the config-flow REST API returns it.
enum FlowStepType {
  form,
  createEntry,
  abort,
  progress,
  menu,
  external,
  unknown,
}

enum FlowFieldType { text, number, boolean, select, qrCode, unsupported }

class FlowFieldOption {
  final String value;
  final String label;

  const FlowFieldOption(this.value, this.label);
}

class FlowField {
  final String name;
  final FlowFieldType type;
  final bool required;
  final Object? defaultValue;
  final List<FlowFieldOption> options;

  /// The text a QR field encodes (e.g. Tuya's `tuyaSmart--qrLogin?token=…`).
  final String? qrData;

  const FlowField({
    required this.name,
    required this.type,
    this.required = false,
    this.defaultValue,
    this.options = const [],
    this.qrData,
  });

  /// Whether the user types or picks something for it (a QR is display only).
  bool get isInput =>
      type != FlowFieldType.qrCode && type != FlowFieldType.unsupported;
}

class ConfigFlowStep {
  final String flowId;
  final String handler;
  final FlowStepType type;
  final String? stepId;
  final List<FlowField> fields;
  final Map<String, String> errors;
  final Map<String, String> placeholders;
  final String? reason;
  final String? title;
  final List<String> menuOptions;

  const ConfigFlowStep({
    required this.flowId,
    required this.handler,
    required this.type,
    this.stepId,
    this.fields = const [],
    this.errors = const {},
    this.placeholders = const {},
    this.reason,
    this.title,
    this.menuOptions = const [],
  });

  bool get isFinished =>
      type == FlowStepType.createEntry || type == FlowStepType.abort;
}
