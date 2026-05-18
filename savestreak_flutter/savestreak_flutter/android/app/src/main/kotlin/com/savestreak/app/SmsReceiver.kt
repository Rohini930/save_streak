package com.savestreak.app

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build
import android.provider.Telephony
import android.telephony.SmsMessage

/**
 * Listens for incoming SMS messages, extracts a transaction amount via Regex
 * (keywords: debited, spent, paid, Rs., INR, ₹) and forwards the parsed data
 * back to Flutter through a callback.
 */
class SmsReceiver(
    private val onParsed: ((sender: String, body: String, amount: Double?) -> Unit)? = null
) : BroadcastReceiver() {

    companion object {
        // Matches: "debited Rs. 1,234.56", "spent INR 250", "paid ₹99.00", etc.
        private val AMOUNT_REGEX = Regex(
            pattern = "(?i)(?:debited|spent|paid|withdrawn|purchase\\s+of)[^0-9₹]*(?:rs\\.?|inr|₹)?\\s*([0-9,]+(?:\\.[0-9]{1,2})?)",
        )

        private val KEYWORD_REGEX = Regex("(?i)(debited|spent|paid|rs\\.?|inr|₹)")
    }

    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != "android.provider.Telephony.SMS_RECEIVED") return

        val messages: Array<SmsMessage> = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.KITKAT) {
            Telephony.Sms.Intents.getMessagesFromIntent(intent)
        } else {
            @Suppress("DEPRECATION")
            val pdus = intent.extras?.get("pdus") as? Array<*> ?: return
            pdus.mapNotNull { it as? ByteArray }
                .map { SmsMessage.createFromPdu(it) }
                .toTypedArray()
        }

        // Group multi-part SMS by originating address
        val grouped = messages.groupBy { it.originatingAddress ?: "Unknown" }

        grouped.forEach { (sender, parts) ->
            val body = parts.joinToString(separator = "") { it.messageBody ?: "" }

            // Only forward if it looks like a financial transaction
            if (KEYWORD_REGEX.containsMatchIn(body)) {
                val amount = extractAmount(body)
                onParsed?.invoke(sender, body, amount)
            }
        }
    }

    private fun extractAmount(body: String): Double? {
        val match = AMOUNT_REGEX.find(body) ?: return null
        val raw = match.groupValues.getOrNull(1) ?: return null
        return raw.replace(",", "").toDoubleOrNull()
    }
}
