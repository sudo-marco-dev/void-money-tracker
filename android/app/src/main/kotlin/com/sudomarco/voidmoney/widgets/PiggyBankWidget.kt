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

class PiggyBankWidget : GlanceAppWidget() {
    override suspend fun provideGlance(context: Context, id: GlanceId) {
        val snap = VoidWidgetStore.loadSnapshot(context)
        provideContent {
            PiggyBankContent(context, snap)
        }
    }

    @Composable
    private fun PiggyBankContent(context: Context, snap: VoidWidgetSnapshot) {
        val piggy = snap.pinnedPiggy
        val accent = if (piggy != null) {
            VoidWidgetStore.parseColor(piggy.colorHex)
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
                        VoidWidgetStore.launchIntent(context, "voidmoney://vault")
                    )
                ),
        ) {
            Row(modifier = GlanceModifier.fillMaxWidth()) {
                Text(
                    text = piggy?.name ?: "Piggy bank",
                    maxLines = 1,
                    style = TextStyle(
                        color = ColorProvider(VoidWidgetStore.TextSecondary),
                        fontSize = 12.sp,
                        fontWeight = FontWeight.Medium,
                    ),
                )
                Spacer(modifier = GlanceModifier.defaultWeight())
                Text(
                    text = if (piggy != null) "${piggy.percent}%" else "",
                    style = TextStyle(
                        color = ColorProvider(accent),
                        fontSize = 12.sp,
                        fontWeight = FontWeight.Bold,
                    ),
                )
            }

            Spacer(modifier = GlanceModifier.height(6.dp))
            if (piggy == null) {
                Text(
                    text = "Pin a goal",
                    style = TextStyle(
                        color = ColorProvider(VoidWidgetStore.TextPrimary),
                        fontSize = 17.sp,
                        fontWeight = FontWeight.Bold,
                    ),
                )
                Spacer(modifier = GlanceModifier.height(2.dp))
                Text(
                    text = "Open Vault to create & pin a piggy bank.",
                    style = TextStyle(
                        color = ColorProvider(VoidWidgetStore.TextSecondary),
                        fontSize = 11.sp,
                    ),
                )
            } else {
                Text(
                    text = if (masked) "₱••••" else piggy.savedFormatted,
                    maxLines = 1,
                    style = TextStyle(
                        color = ColorProvider(VoidWidgetStore.TextPrimary),
                        fontSize = 21.sp,
                        fontWeight = FontWeight.Bold,
                    ),
                )
                Text(
                    text = if (masked) "of ₱••••" else "of ${piggy.targetFormatted}",
                    maxLines = 1,
                    style = TextStyle(
                        color = ColorProvider(VoidWidgetStore.TextSecondary),
                        fontSize = 11.sp,
                    ),
                )
                Spacer(modifier = GlanceModifier.defaultWeight())
                LinearProgressIndicator(
                    progress = piggy.progress,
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
}

class PiggyBankWidgetReceiver : GlanceAppWidgetReceiver() {
    override val glanceAppWidget: GlanceAppWidget = PiggyBankWidget()
}
