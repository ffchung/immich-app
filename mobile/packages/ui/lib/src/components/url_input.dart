import 'package:flutter/services.dart';

/// Shared configuration for URL input fields.
/// Should be applied anywhere users enter URLs.
class UrlInputConfig {
  static const keyboardType = TextInputType.url;
  static const autofillHints = [AutofillHints.url];
  static const autocorrect = false;
  static const smartDashesType = SmartDashesType.disabled;
  static const smartQuotesType = SmartQuotesType.disabled;
  static final inputFormatters = [
    FilteringTextInputFormatter.deny(RegExp(r'\s')),
  ];
}
