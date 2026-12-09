import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/utils/i18n/strings.g.dart';

/// What went wrong, in words. A refused sign-in is a wrong password or a
/// wrong two-factor code; a refused token is a bad token.
String connectionErrorText(
  AppErrorType type,
  String message, {
  bool signIn = false,
}) {
  if (message.startsWith('tuya:')) return tuyaErrorText(type, message);
  return switch (type) {
    AppErrorType.notConfigured => t.connection.errors.notConfigured,
    AppErrorType.unreachable ||
    AppErrorType.timeout => t.connection.errors.unreachable,
    AppErrorType.unauthorized when signIn && message.contains('code') =>
      t.connection.errors.badCode,
    AppErrorType.unauthorized when signIn => t.connection.errors.badLogin,
    AppErrorType.unauthorized => t.connection.errors.unauthorized,
    _ => t.connection.errors.generic(message: message),
  };
}

/// Tuya's errors (`tuya:<code>:<msg>`), in words.
String tuyaErrorText(AppErrorType type, String message) {
  final parts = message.split(':');
  final code = parts.length > 1 ? parts[1] : '';
  final msg = parts.length > 2 ? parts.sublist(2).join(':') : message;
  final lower = msg.toLowerCase();
  if (type == AppErrorType.unreachable || type == AppErrorType.timeout) {
    return t.connection.errors.tuyaUnreachable;
  }
  if (code == 'nodevices') return t.connection.errors.tuyaNoDevices;
  if (type == AppErrorType.unauthorized) return t.connection.errors.tuyaKeys;
  if (code == '1106' ||
      lower.contains('permission') ||
      lower.contains('expire')) {
    return t.connection.errors.tuyaPermission;
  }
  return t.connection.errors.tuyaGeneric(message: '$msg ($code)');
}

class ConnectionError extends StatelessWidget {
  final String text;

  const ConnectionError(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.gutter),
      child: Row(
        children: [
          const Icon(
            Icons.error_outline_rounded,
            color: AppColors.danger,
            size: 18,
          ),
          const SizedBox(width: AppSpacing.base),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.bodySecondary.copyWith(
                color: AppColors.danger,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The main action button; shows a spinner and [busyLabel] while working.
class BusyButton extends StatelessWidget {
  final bool busy;
  final String label;
  final String busyLabel;
  final VoidCallback? onPressed;

  const BusyButton({
    super.key,
    required this.busy,
    required this.label,
    required this.busyLabel,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: busy ? null : onPressed,
      child: busy
          ? Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(busyLabel),
              ],
            )
          : Text(label),
    );
  }
}

/// Numbered instructions, one per line.
class NumberedSteps extends StatelessWidget {
  final List<String> steps;

  const NumberedSteps(this.steps, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < steps.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundColor: AppColors.primary,
                  child: Text(
                    '${i + 1}',
                    style: AppTextStyles.labelSm.copyWith(color: Colors.white),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: Text(steps[i], style: AppTextStyles.body)),
              ],
            ),
          ),
      ],
    );
  }
}

/// A Latin-only input (URLs, usernames, codes, tokens), whatever the UI
/// direction.
class LtrField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? hint;
  final TextInputType? keyboard;
  final bool obscure;
  final Widget? suffix;
  final Iterable<String>? autofillHints;
  final TextInputAction? action;
  final ValueChanged<String>? onSubmitted;

  const LtrField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.keyboard,
    this.obscure = false,
    this.suffix,
    this.autofillHints,
    this.action,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.gutter),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.label),
          const SizedBox(height: AppSpacing.xs),
          TextField(
            controller: controller,
            keyboardType: keyboard,
            obscureText: obscure,
            autocorrect: false,
            enableSuggestions: false,
            autofillHints: autofillHints,
            textInputAction: action,
            onSubmitted: onSubmitted,
            textDirection: TextDirection.ltr,
            decoration: InputDecoration(hintText: hint, suffixIcon: suffix),
          ),
        ],
      ),
    );
  }
}
