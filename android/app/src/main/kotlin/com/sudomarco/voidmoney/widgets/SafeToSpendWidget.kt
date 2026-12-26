package com.sudomarco.voidmoney.widgets

import android.content.Context
import androidx.compose.runtime.Composable
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.action.clickable
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.GlanceAppWidgetReceiver
import androidx.glance.appwidget.LinearProgressIndicator
import androidx.glance.appwidget.action.actionStartActivity
import androidx.glance.appwidget.cornerRadius
import androidx.glance.appwidget.provideContent
import androidx.glance.background
import androidx.glance.layout.Column
import androidx.glance.layout.Row
import androidx.glance.layout.Spacer
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.fillMaxWidth
import androidx.glance.layout.height
import androidx.glance.layout.padding
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import androidx.glance.text.TextStyle
import androidx.glance.unit.ColorProvider

class SafeToSpendWidget : GlanceAppWidget() {
    override suspend fun provideGlance(context: Context, id: GlanceId) {
        val snap = VoidWidgetStore.loadSnapshot(context)
        provideContent {
            SafeToSpendContent(context, snap)
        }
    }

    @Composable
    private fun SafeToSpendContent(context: Context, snap: VoidWidgetSnapshot) {
        val accent = if (snap.safeToSpend.isOverBudget) {
            VoidWidgetStore.ExpenseCoral
        } else {
            VoidWidgetStore.parseColor(snap.accentHex)
        }
        val masked = snap.privacyMasked

        Column(
            modifier = GlanceModifier
                .fillMaxSize()
                .background(VoidWidgetStore.BgSurface)
                .cornerRadius(20.dp)
                .padding(14.dp)
                .clickable(
                    actionStartActivity(
                        VoidWidgetStore.launchIntent(context, "voidmoney://plan")
                    )
                ),
        ) {
            Row(modifier = GlanceModifier.fillMaxWidth()) {
                Text(
                    text = "Safe today",
                    style = TextStyle(
                        color = ColorProvider(VoidWidgetStore.TextSecondary),
                        fontSize = 12.sp,
                        fontWeight = FontWeight.Medium,
                    ),
                )
                Spacer(modifier = GlanceModifier.defaultWeight())
                Text(
                    text = "${snap.safeToSpend.daysRemaining}d left",
                    style = TextStyle(
                        color = ColorProvider(VoidWidgetStore.TextSecondary),
                        fontSize = 11.sp,
                    ),
                )
            }

            Spacer(modifier = GlanceModifier.height(6.dp))
            Text(
                text = if (masked) "₱••••" else snap.safeToSpend.dailyFormatted,
                maxLines = 1,
                style = TextStyle(
                    color = ColorProvider(
                        if (snap.safeToSpend.isOverBudget) VoidWidgetStore.ExpenseCoral
                        else VoidWidgetStore.TextPrimary
                    ),
                    fontSize = 23.sp,
                    fontWeight = FontWeight.Bold,
                ),
            )
            Text(
                text = snap.safeToSpend.cycleLabel,
                maxLines = 1,
                style = TextStyle(
                    color = ColorProvider(VoidWidgetStore.TextSecondary),
                    fontSize = 11.sp,
                ),
            )

            Spacer(modifier = GlanceModifier.defaultWeight())
            LinearProgressIndicator(
                progress = snap.safeToSpend.progress,
                modifier = GlanceModifier
                    .fillMaxWidth()
                    .height(6.dp)
                    .cornerRadius(99.dp),
                color = ColorProvider(accent),
                backgroundColor = ColorProvider(VoidWidgetStore.BgElevated),
            )
        }
    }
}

class SafeToSpendWidgetReceiver : GlanceAppWidgetReceiver() {
    override val glanceAppWidget: GlanceAppWidget = SafeToSpendWidget()
}
