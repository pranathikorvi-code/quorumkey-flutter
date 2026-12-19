import 'package:flutter/services.dart';
import 'package:quantamminds_369_client/quantamminds_369_client.dart';

/// Human-readable text for any thrown object. Serverpod exceptions carry a
/// clean [message]; anything else (JS interop objects on web, platform
/// exceptions) falls back to a safe generic string instead of leaking
/// "[object Object]" or stack-trace noise into the UI.
String errorText(Object error) {
  if (error is QuorumException) return error.message;
  if (error is ServerpodClientException) {
    final message = error.message.trim();
    if (message.isNotEmpty) return message;
  }
  if (error is PlatformException) {
    final message = error.message?.trim();
    if (message != null && message.isNotEmpty) return message;
  }
  final text = error.toString();
  if (text.isEmpty ||
      text == '[object Object]' ||
      text.startsWith('Instance of ')) {
    return 'Something went wrong. Please try again.';
  }
  return text;
}
