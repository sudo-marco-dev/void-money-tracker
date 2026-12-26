package com.sudomarco.voidmoney.widgets

import android.content.Context
import androidx.compose.runtime.Composable
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.action.ActionParameters
import androidx.glance.action.clickable
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.GlanceAppWidgetReceiver
import androidx.glance.appwidget.action.ActionCallback
import androidx.glance.appwidget.action.actionRunCallback
import androidx.glance.appwidget.action.actionStartActivity
import androidx.glance.appwidget.cornerRadius
import androidx.glance.appwidget.provideContent
import androidx.glance.appwidget.updateAll
import androidx.glance.background
import androidx.glance.layout.Alignment
import androidx.glance.layout.Box
import androidx.glance.layout.Column
import androidx.glance.layout.Row
import androidx.glance.layout.Spacer
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.fillMaxWidth
import androidx.glance.layout.height
import androidx.glance.layout.padding
import androidx.glance.layout.size
import androidx.glance.layout.width
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import androidx.glance.text.TextStyle
import androidx.glance.unit.ColorProvider

class ToggleWidgetPrivacyAction : ActionCallback {
    override suspend fun onAction(
        context: Context,
        glanceId: GlanceId,
        parameters: ActionParameters,
    ) {
        VoidWidgetStore.togglePrivacyMask(context)
        BalanceWalletsWidget().updateAll(context)
        SafeToSpendWidget().updateAll(context)
        PiggyBankWidget().updateAll(context)
    }
}

class BalanceWalletsWidget : GlanceAppWidget() {
    override suspend fun provideGlance(context: Context, id: GlanceId) {
        val snap = VoidWidgetStore.loadSnapshot(context)
        provideContent {
            BalanceWalletsContent(context, snap)
        }
    }

    @Composable
    private fun BalanceWalletsContent(context: Context, snap: VoidWidgetSnapshot) {
        val accent = VoidWidgetStore.parseColor(snap.accentHex)
        val masked = snap.privacyMasked

        Column(
            modifier = GlanceModifier
                .fillMaxSize()
                .background(VoidWidgetStore.BgSurface)
                .cornerRadius(20.dp)
                .padding(14.dp)
                .clickable(
                    actionStartActivity(
                        VoidWidgetStore.launchIntent(context, "voidmoney://home")
                    )
                ),
        ) {
            Row(
                modifier = GlanceModifier.fillMaxWidth(),
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Text(
                    text = "Void Money",
                    style = TextStyle(
                        color = ColorProvider(VoidWidgetStore.TextSecondary),
                        fontSize = 12.sp,
                        fontWeight = FontWeight.Medium,
                    ),
                )
                Spacer(modifier = GlanceModifier.defaultWeight())
                Box(
                    modifier = GlanceModifier
                        .background(VoidWidgetStore.BgElevated)
                        .cornerRadius(99.dp)
                        .padding(horizontal = 10.dp, vertical = 4.dp)
                        .clickable(actionRunCallback<ToggleWidgetPrivacyAction>()),
                ) {
                    Text(
                        text = if (masked) "Show" else "Hide",
                        style = TextStyle(
                            color = ColorProvider(VoidWidgetStore.TextSecondary),
                            fontSize = 11.sp,
                            fontWeight = FontWeight.Medium,
                        ),
                    )
                }
            }

            Spacer(modifier = GlanceModifier.height(4.dp))
            Text(
                text = if (masked) "₱••••" else snap.totalBalanceFormatted,
                maxLines = 1,
                style = TextStyle(
                    color = ColorProvider(VoidWidgetStore.TextPrimary),
                    fontSize = 24.sp,
                    fontWeight = FontWeight.Bold,
                ),
            )
            Text(
                text = if (masked) "Spendable ₱••••" else "Spendable ${snap.spendableFormatted}",
                maxLines = 1,
                style = TextStyle(
                    color = ColorProvider(accent),
                    fontSize = 12.sp,
                    fontWeight = FontWeight.Medium,
                ),
            )

            Spacer(modifier = GlanceModifier.height(10.dp))

            if (snap.wallets.isEmpty()) {
                Text(
                    text = "Open Void Money to add Cash & GCash",
                    style = TextStyle(
                        color = ColorProvider(VoidWidgetStore.TextSecondary),
                        fontSize = 12.sp,
                    ),
                )
            } else {
                Row(modifier = GlanceModifier.fillMaxWidth()) {
                    snap.wallets.take(3).forEachIndexed { idx, w ->
                        if (idx > 0) Spacer(modifier = GlanceModifier.width(6.dp))
                        val dotColor = VoidWidgetStore.parseColor(w.colorHex, accent)
                        Column(
                            modifier = GlanceModifier
                                .defaultWeight()
                                .background(VoidWidgetStore.BgElevated)
                                .cornerRadius(12.dp)
                                .padding(horizontal = 8.dp, vertical = 7.dp),
                        ) {
                            Row(verticalAlignment = Alignment.CenterVertically) {
                                Box(
                                    modifier = GlanceModifier
                                        .size(7.dp)
                                        .background(dotColor)
                                        .cornerRadius(99.dp),
                                ) {}
                                Spacer(modifier = GlanceModifier.width(5.dp))
                                Text(
                                    text = w.name,
                                    maxLines = 1,
                                    style = TextStyle(
                                        color = ColorProvider(VoidWidgetStore.TextSecondary),
                                        fontSize = 11.sp,
                                    ),
                                )
                            }
                            Spacer(modifier = GlanceModifier.height(2.dp))
                            Text(
                                text = if (masked) "₱•••" else w.balanceFormatted,
                                maxLines = 1,
                                style = TextStyle(
                                    color = ColorProvider(VoidWidgetStore.TextPrimary),
                                    fontSize = 13.sp,
                                    fontWeight = FontWeight.Bold,
                                ),
                            )
                        }
                    }
                }
            }
        }
    }
}

class BalanceWalletsWidgetReceiver : GlanceAppWidgetReceiver() {
    override val glanceAppWidget: GlanceAppWidget = BalanceWalletsWidget()
}
