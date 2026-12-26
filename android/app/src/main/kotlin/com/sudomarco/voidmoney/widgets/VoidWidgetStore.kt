package com.sudomarco.voidmoney.widgets

import android.content.Context
import android.content.Intent
import android.net.Uri
import androidx.compose.ui.graphics.Color
import com.sudomarco.voidmoney.MainActivity
import org.json.JSONObject

data class WidgetWalletItem(
    val id: Int,
    val name: String,
    val colorHex: String,
    val balanceFormatted: String,
)

data class WidgetSafeToSpend(
    val dailyFormatted: String,
    val daysRemaining: Int,
    val cycleLabel: String,
    val progress: Float,
    val isOverBudget: Boolean,
)

data class WidgetPiggyItem(
    val id: Int,
    val name: String,
    val colorHex: String,
    val savedFormatted: String,
    val targetFormatted: String,
    val progress: Float,
    val percent: Int,
)

data class WidgetTemplateItem(
    val id: Int,
    val name: String,
    val type: String,
    val amountFormatted: String,
)

data class VoidWidgetSnapshot(
    val accentHex: String,
    val privacyMasked: Boolean,
    val totalBalanceFormatted: String,
    val spendableFormatted: String,
    val reservedFormatted: String,
    val wallets: List<WidgetWalletItem>,
    val safeToSpend: WidgetSafeToSpend,
    val pinnedPiggy: WidgetPiggyItem?,
    val topTemplates: List<WidgetTemplateItem>,
)

object VoidWidgetStore {
    private const val PREFS_NAME = "HomeWidgetPreferences"
    private const val SNAPSHOT_KEY = "void_widget_snapshot"
    private const val LOCAL_MASK_KEY = "void_widget_local_mask_override"

    val BgCanvas = Color(0xFF050507)
    val BgSurface = Color(0xFF0E0E12)
    val BgElevated = Color(0xFF181820)
    val TextPrimary = Color(0xFFF4F4F6)
    val TextSecondary = Color(0xFF9C9CAA)
    val IncomeGreen = Color(0xFF22C55E)
    val ExpenseCoral = Color(0xFFF43F5E)
    val TransferSky = Color(0xFF38BDF8)

    fun parseColor(hex: String, fallback: Color = Color(0xFF10B981)): Color {
        return try {
            val parsed = android.graphics.Color.parseColor(hex)
            Color(parsed)
        } catch (_: Exception) {
            fallback
        }
    }

    fun togglePrivacyMask(context: Context): Boolean {
        val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        val current = loadSnapshot(context).privacyMasked
        val next = !current
        prefs.edit().putBoolean(LOCAL_MASK_KEY, next).apply()
        return next
    }

    fun loadSnapshot(context: Context): VoidWidgetSnapshot {
        val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        val raw = prefs.getString(SNAPSHOT_KEY, null)
        val hasLocalOverride = prefs.contains(LOCAL_MASK_KEY)
        val localOverride = prefs.getBoolean(LOCAL_MASK_KEY, false)

        if (raw.isNullOrBlank()) {
            return VoidWidgetSnapshot(
                accentHex = "#10B981",
                privacyMasked = hasLocalOverride && localOverride,
                totalBalanceFormatted = "₱0",
                spendableFormatted = "₱0",
                reservedFormatted = "₱0",
                wallets = emptyList(),
                safeToSpend = WidgetSafeToSpend(
                    dailyFormatted = "₱0",
                    daysRemaining = 30,
                    cycleLabel = "Open Void Money",
                    progress = 0f,
                    isOverBudget = false,
                ),
                pinnedPiggy = null,
                topTemplates = emptyList(),
            )
        }

        return try {
            val json = JSONObject(raw)
            val snapMask = json.optBoolean("privacyMasked", false)
            val effectiveMask = if (hasLocalOverride) localOverride else snapMask

            val walletsArr = json.optJSONArray("wallets")
            val wallets = mutableListOf<WidgetWalletItem>()
            if (walletsArr != null) {
                for (i in 0 until walletsArr.length()) {
                    val w = walletsArr.getJSONObject(i)
                    wallets.add(
                        WidgetWalletItem(
                            id = w.optInt("id"),
                            name = w.optString("name", "Wallet"),
                            colorHex = w.optString("colorHex", "#10B981"),
                            balanceFormatted = w.optString("balanceFormatted", "₱0"),
                        )
                    )
                }
            }

            val safeObj = json.optJSONObject("safeToSpend")
            val safe = WidgetSafeToSpend(
                dailyFormatted = safeObj?.optString("dailyFormatted", "₱0") ?: "₱0",
                daysRemaining = safeObj?.optInt("daysRemaining", 1) ?: 1,
                cycleLabel = safeObj?.optString("cycleLabel", "This month") ?: "This month",
                progress = safeObj?.optDouble("progress", 0.0)?.toFloat()?.coerceIn(0f, 1f) ?: 0f,
                isOverBudget = safeObj?.optBoolean("isOverBudget", false) ?: false,
            )

            val piggyObj = json.optJSONObject("pinnedPiggy")
            val piggy = if (piggyObj != null) {
                WidgetPiggyItem(
                    id = piggyObj.optInt("id"),
                    name = piggyObj.optString("name", "Piggy Bank"),
                    colorHex = piggyObj.optString("colorHex", "#10B981"),
                    savedFormatted = piggyObj.optString("savedFormatted", "₱0"),
                    targetFormatted = piggyObj.optString("targetFormatted", "₱0"),
                    progress = piggyObj.optDouble("progress", 0.0).toFloat().coerceIn(0f, 1f),
                    percent = piggyObj.optInt("percent", 0),
                )
            } else {
                null
            }

            val tmplArr = json.optJSONArray("topTemplates")
            val templates = mutableListOf<WidgetTemplateItem>()
            if (tmplArr != null) {
                for (i in 0 until tmplArr.length()) {
                    val t = tmplArr.getJSONObject(i)
                    templates.add(
                        WidgetTemplateItem(
                            id = t.optInt("id"),
                            name = t.optString("name", "Quick"),
                            type = t.optString("type", "expense"),
                            amountFormatted = t.optString("amountFormatted", "₱0"),
                        )
                    )
                }
            }

            VoidWidgetSnapshot(
                accentHex = json.optString("accentHex", "#10B981"),
                privacyMasked = effectiveMask,
                totalBalanceFormatted = json.optString("totalBalanceFormatted", "₱0"),
                spendableFormatted = json.optString("spendableFormatted", "₱0"),
                reservedFormatted = json.optString("reservedFormatted", "₱0"),
                wallets = wallets,
                safeToSpend = safe,
                pinnedPiggy = piggy,
                topTemplates = templates,
            )
        } catch (_: Exception) {
            VoidWidgetSnapshot(
                accentHex = "#10B981",
                privacyMasked = false,
                totalBalanceFormatted = "₱0",
                spendableFormatted = "₱0",
                reservedFormatted = "₱0",
                wallets = emptyList(),
                safeToSpend = WidgetSafeToSpend("₱0", 30, "This month", 0f, false),
                pinnedPiggy = null,
                topTemplates = emptyList(),
            )
        }
    }

    fun launchIntent(context: Context, uriString: String): Intent {
        return Intent(context, MainActivity::class.java).apply {
            action = "es.antonborri.home_widget.action.LAUNCH"
            data = Uri.parse(uriString)
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
    }
}
