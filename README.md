# Void Money

Offline-first personal finance tracker for Android (`com.sudomarco.voidmoney`), built with **Flutter**, **Drift (SQLite)**, **Riverpod**, and **native Android Jetpack Glance home-screen widgets**.

## Features

- **Offline-first local vault**: Zero account required, zero cloud tracking. Every peso is stored in integer centavos inside a local SQLite database.
- **PH-ready wallets**: Cash, GCash, Maya, SeaBank, GoTyme, BPI, BDO, and custom wallets.
- **Fast Quick-Add calculator sheet**: Built-in arithmetic keypad (`+ - × ÷`), quick templates, wallet-to-wallet transfers with optional cash-in/transfer fees, and Tarsi-style post-save safe-to-spend feedback toasts.
- **Hybrid Budget Projection**: Daily *Safe to spend today* allowance, monthly or PH **15th & 30th (Sweldo)** cycles, 30/60/90-day balance projection chart (*Committed Only* vs *With Burn Rate*), and an interactive *"Can I afford this?"* simulator.
- **Virtual Earmark Piggy Banks**: Reserve savings across multiple real wallets (e.g., SeaBank + Cash) so real wallet balances stay accurate while Spendable Balance subtracts reserves.
- **Utang & Debts tracker**: Track *Owed to me* and *I owe* balances with partial or full repayments linked directly to Cash or GCash transactions.
- **4 Native Android Jetpack Glance Widgets**:
  - `Void · Quick Log` (`4×1`) — one-tap `- Expense`, `+ Income`, `Transfer`, and top template deep links
  - `Void · Balance & Wallets` (`4×2`) — Net & Spendable totals, top wallets, and interactive home-screen privacy mask toggle
  - `Void · Safe to Spend` (`2×2`) — today's allowance, days left, and cycle progress bar
  - `Void · Piggy Bank` (`2×2`) — pinned savings goal progress bar
- **OLED Void Dark & Crisp Light themes** with 4 accent presets (Emerald, Monochrome, Warm Amber, Cobalt), optional 4-digit PIN + biometric lock, full JSON backup/restore, CSV export, and monthly statements.

## Development

```bash
flutter pub get
dart run build_runner build
flutter test
flutter build apk --release
```