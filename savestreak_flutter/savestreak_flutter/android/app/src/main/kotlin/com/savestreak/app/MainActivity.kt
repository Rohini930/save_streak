package com.savestreak.app

import android.content.IntentFilter
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private val CHANNEL = "com.savestreak.app/sms"
    private var methodChannel: MethodChannel? = null
    private var smsReceiver: SmsReceiver? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        methodChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)

        methodChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "startSmsListener" -> {
                    startSmsListener()
                    result.success(true)
                }
                "stopSmsListener" -> {
                    stopSmsListener()
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun startSmsListener() {
        if (smsReceiver != null) return
        smsReceiver = SmsReceiver { sender, body, amount ->
            // Forward parsed SMS payload to Flutter
            runOnUiThread {
                val payload = mapOf(
                    "sender" to sender,
                    "body" to body,
                    "amount" to amount
                )
                methodChannel?.invokeMethod("onSmsReceived", payload)
            }
        }
        val filter = IntentFilter("android.provider.Telephony.SMS_RECEIVED")
        registerReceiver(smsReceiver, filter)
    }

    private fun stopSmsListener() {
        smsReceiver?.let {
            try {
                unregisterReceiver(it)
            } catch (_: IllegalArgumentException) {
                // Already unregistered
            }
        }
        smsReceiver = null
    }

    override fun onDestroy() {
        stopSmsListener()
        super.onDestroy()
    }
}
