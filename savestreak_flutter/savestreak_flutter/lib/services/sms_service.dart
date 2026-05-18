import 'dart:io';

import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';

typedef SmsParsedCallback = void Function(String sender, String body, double? amount);

/// Bridge to the native Kotlin SMS BroadcastReceiver.
/// On non-Android platforms this is a no-op.
class SmsService {
  SmsService._();
  static final SmsService instance = SmsService._();

  static const MethodChannel _channel = MethodChannel('com.savestreak.app/sms');

  SmsParsedCallback? onSmsParsed;

  Future<void> start() async {
    if (!Platform.isAndroid) return;

    final status = await Permission.sms.request();
    if (!status.isGranted) return;

    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onSmsReceived') {
        final args = Map<String, dynamic>.from(call.arguments as Map);
        final sender = (args['sender'] ?? 'Unknown') as String;
        final body = (args['body'] ?? '') as String;
        final amount = (args['amount'] as num?)?.toDouble();
        onSmsParsed?.call(sender, body, amount);
      }
    });

    try {
      await _channel.invokeMethod('startSmsListener');
    } on PlatformException {
      // Native side not available — safe to ignore in dev.
    }
  }

  Future<void> stop() async {
    if (!Platform.isAndroid) return;
    try {
      await _channel.invokeMethod('stopSmsListener');
    } on PlatformException {/* ignored */}
  }
}
