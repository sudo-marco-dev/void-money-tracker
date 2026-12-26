# Void Money Design System Rules

Apply these rules across every Flutter screen, modal, and native Android Glance widget in `void-money-tracker`.

## Visual World
- **Mode**: Operate (daily personal finance tool). Precision, scannability, and restraint lead.
- **Dark theme (default)**: OLED Void Dark (`#050507` canvas, `#0E0E12` card surface, `#16161D` elevated input/sheet, `#23232E` 1px hairline border, `#F4F4F6` primary text, `#9292A0` secondary text).
- **Light theme**: Crisp Light (`#F6F7F9` canvas, `#FFFFFF` card surface, `#EEF0F4` elevated input/sheet, `#E2E5EC` 1px hairline border, `#0D0E12` primary text, `#5C6170` secondary text).
- **Accent presets**:
  - `emerald` (default): `#10B981` (dark interactive `#34D399`, light `#059669`)
  - `monochrome`: `#F4F4F6` (dark) / `#111216` (light)
  - `amber`: `#F59E0B`
  - `cobalt`: `#3B82F6`
- **Semantic colors**: Income `#22C55E`, Expense `#F43F5E`, Transfer `#38BDF8`, Warning `#F59E0B`.

## Craft Floor (Impeccable + Taste + Unslop)
- Declare elevation once: use `1px` hairline borders on Void cards. Do not combine borders with wide drop shadows.
- Card border radius: `14px`–`16px`; small interactive chips/controls: pill (`999px`) or `10px`–`12px`.
- Never nest cards inside cards. Use hairline dividers or tight spacing inside a single card.
- Never place uppercase eyebrow/kicker labels above headings. Use sentence-case headings.
- Never use emojis as UI icons. Use `lucide_icons_flutter` consistently at uniform stroke weight.
- Never use gradient text or one-sided accent bars on rounded cards.
- Bundle `Plus Jakarta Sans` TTF fonts in `assets/fonts/` for offline rendering.
- Apply `FontFeature.tabularFigures()` to every monetary figure, balance, percentage, and keypad display.
- Keep copy direct, concrete, and free of filler. Show exact `₱` numbers and recovery actions.
- Touch targets: minimum `44x44` logical pixels on all interactive controls, especially the Quick-Add calculator keypad.
