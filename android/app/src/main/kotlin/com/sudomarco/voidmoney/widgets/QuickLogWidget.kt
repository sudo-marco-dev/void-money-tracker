package com.sudomarco.voidmoney.widgets

import android.content.Context
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.action.clickable
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.GlanceAppWidgetReceiver
import androidx.glance.appwidget.action.actionStartActivity
import androidx.glance.appwidget.cornerRadius
import androidx.glance.appwidget.provideContent
import androidx.glance.background
import androidx.glance.layout.Alignment
import androidx.glance.layout.Box
import androidx.glance.layout.Row
import androidx.glance.layout.Spacer
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.padding
import androidx.glance.layout.width
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import androidx.glance.text.TextStyle
import androidx.glance.unit.ColorProvider

class QuickLogWidget : GlanceAppWidget() {
    override suspend fun provideGlance(context: Context, id: GlanceId) {
        val snap = VoidWidgetStore.loadSnapshot(context)
        provideContent {
            QuickLogContent(context, snap)
        }
    }

    @Composable
    private fun QuickLogContent(context: Context, snap: VoidWidgetSnapshot) {
        val accent = VoidWidgetStore.parseColor(snap.accentHex)
        val firstTemplate = snap.topTemplates.firstOrNull()

        Box(
            modifier = GlanceModifier
                .fillMaxSize()
                .background(VoidWidgetStore.BgSurface)
                .cornerRadius(18.dp)
                .padding(horizontal = 10.dp, vertical = 8.dp),
            contentAlignment = Alignment.Center,
        ) {
            Row(
                modifier = GlanceModifier.fillMaxSize(),
                verticalAlignment = Alignment.CenterVertically,
            ) {
                ActionPill(
                    label = "- Expense",
                    bg = Color(0xFF28131A),
                    fg = VoidWidgetStore.ExpenseCoral,
                    modifier = GlanceModifier
                        .defaultWeight()
                        .clickable(
                            actionStartActivity(
                                VoidWidgetStore.launchIntent(context, "voidmoney://add?type=expense")
                            )
                        ),
                )
                Spacer(modifier = GlanceModifier.width(6.dp))
                ActionPill(
                    label = "+ Income",
                    bg = Color(0xFF0E251B),
                    fg = VoidWidgetStore.IncomeGreen,
                    modifier = GlanceModifier
                        .defaultWeight()
                        .clickable(
                            actionStartActivity(
                                VoidWidgetStore.launchIntent(context, "voidmoney://add?type=income")
                            )
                        ),
                )
                Spacer(modifier = GlanceModifier.width(6.dp))
                ActionPill(
                    label = "Transfer",
                    bg = VoidWidgetStore.BgElevated,
                    fg = VoidWidgetStore.TransferSky,
                    modifier = GlanceModifier
                        .defaultWeight()
                        .clickable(
                            actionStartActivity(
                                VoidWidgetStore.launchIntent(context, "voidmoney://add?type=transfer")
                            )
                        ),
                )
                if (firstTemplate != null) {
                    Spacer(modifier = GlanceModifier.width(6.dp))
                    ActionPill(
                        label = firstTemplate.name,
                        bg = VoidWidgetStore.BgElevated,
                        fg = accent,
                        modifier = GlanceModifier
                            .defaultWeight()
                            .clickable(
                                actionStartActivity(
                                    VoidWidgetStore.launchIntent(
                                        context,
                                        "voidmoney://add?type=${firstTemplate.type}&templateId=${firstTemplate.id}"
                                    )
                                )
                            ),
                    )
                }
            }
        }
    }

    @Composable
    private fun ActionPill(
        label: String,
        bg: Color,
        fg: Color,
        modifier: GlanceModifier,
    ) {
        Box(
            modifier = modifier
                .background(bg)
                .cornerRadius(12.dp)
                .padding(horizontal = 8.dp, vertical = 10.dp),
            contentAlignment = Alignment.Center,
        ) {
            Text(
                text = label,
                maxLines = 1,
                style = TextStyle(
                    color = ColorProvider(fg),
                    fontSize = 12.sp,
                    fontWeight = FontWeight.Bold,
                ),
            )
        }
    }
}

class QuickLogWidgetReceiver : GlanceAppWidgetReceiver() {
    override val glanceAppWidget: GlanceAppWidget = QuickLogWidget()
}
