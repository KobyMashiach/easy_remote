import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../data/datasources/energy_prefs_local_data_source.dart';

/// Asks for the price of a kWh in agorot; null when cancelled.
Future<double?> showPriceSheet(BuildContext context, double current) =>
    showAppSheet<double>(
      context,
      title: t.energy.price,
      builder: (context) => _PriceForm(current: current),
    );

class _PriceForm extends StatefulWidget {
  final double current;
  const _PriceForm({required this.current});

  @override
  State<_PriceForm> createState() => _PriceFormState();
}

class _PriceFormState extends State<_PriceForm> {
  late final _controller = TextEditingController(
    text: widget.current.toString(),
  );
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final value = parsePrice(_controller.text);
    if (value == null) {
      setState(() => _error = t.energy.priceInvalid);
      return;
    }
    Navigator.pop(context, value);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        0,
        AppSpacing.marginMobile,
        AppSpacing.md + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _controller,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textDirection: TextDirection.ltr,
            decoration: InputDecoration(
              labelText: t.energy.priceUnit,
              errorText: _error,
            ),
            onSubmitted: (_) => _save(),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(t.energy.priceHint, style: AppTextStyles.bodySecondary),
          const SizedBox(height: AppSpacing.md),
          FilledButton(onPressed: _save, child: Text(t.common.save)),
        ],
      ),
    );
  }
}
