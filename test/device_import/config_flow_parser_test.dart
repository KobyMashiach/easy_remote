import 'package:easy_remote/features/device_import/data/datasources/config_flow_parser.dart';
import 'package:easy_remote/features/device_import/domain/entities/config_flow_step.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Tuya user step: a required text field', () {
    final step = ConfigFlowParser.parse({
      'type': 'form',
      'flow_id': 'f1',
      'handler': 'tuya',
      'step_id': 'user',
      'data_schema': [
        {'name': 'user_code', 'required': true, 'default': '', 'type': 'string'},
      ],
      'errors': {},
    });
    expect(step.type, FlowStepType.form);
    expect(step.fields.single.type, FlowFieldType.text);
    expect(step.fields.single.required, isTrue);
  });

  test('Tuya scan step: QR selector with its data, and a login error', () {
    final step = ConfigFlowParser.parse({
      'type': 'form',
      'flow_id': 'f1',
      'handler': 'tuya',
      'step_id': 'scan',
      'data_schema': [
        {
          'name': 'QR',
          'optional': true,
          'selector': {
            'qr_code': {'data': 'tuyaSmart--qrLogin?token=abc', 'scale': 5, 'error_correction_level': 'quartile'},
          },
        },
      ],
      'errors': {'base': 'login_error'},
    });
    final qr = step.fields.single;
    expect(qr.type, FlowFieldType.qrCode);
    expect(qr.qrData, 'tuyaSmart--qrLogin?token=abc');
    expect(qr.isInput, isFalse);
    expect(step.errors, {'base': 'login_error'});
  });

  test('HomeKit device pick: voluptuous select with pair options', () {
    final step = ConfigFlowParser.parse({
      'type': 'form',
      'flow_id': 'f2',
      'handler': 'homekit_controller',
      'step_id': 'user',
      'data_schema': [
        {
          'name': 'device',
          'required': true,
          'type': 'select',
          'options': [
            ['aa:bb', 'Eve Energy'],
            ['cc:dd', 'Hue Bridge'],
          ],
        },
      ],
    });
    final field = step.fields.single;
    expect(field.type, FlowFieldType.select);
    expect(field.options.map((o) => o.label), ['Eve Energy', 'Hue Bridge']);
    expect(field.options.first.value, 'aa:bb');
  });

  test('create_entry and abort finish the flow', () {
    expect(ConfigFlowParser.parse({'type': 'create_entry', 'flow_id': 'x', 'handler': 'tuya'}).isFinished, isTrue);
    final abort = ConfigFlowParser.parse({'type': 'abort', 'flow_id': 'x', 'handler': 'tuya', 'reason': 'already_configured'});
    expect(abort.isFinished, isTrue);
    expect(abort.reason, 'already_configured');
  });

  test('menu options from a map', () {
    final step = ConfigFlowParser.parse({
      'type': 'menu',
      'flow_id': 'x',
      'handler': 'h',
      'menu_options': {'a': 'A', 'b': 'B'},
    });
    expect(step.menuOptions, ['a', 'b']);
  });
}
