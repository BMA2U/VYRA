# VYRA — فيرا

> **KNOW YOUR STOCK. CONTROL YOUR BUSINESS.**  
> An offline-first retail, inventory, POS, and customer management system built with Flutter and SQLite.

**Developed by:** Eng. Bassem Al-Taheri

[English](#vyra--english) • [العربية](#فيرا--العربية)

---

## VYRA — English

### Overview
**VYRA** is a general-purpose, offline-first Android store management application designed to unify products, batch-level inventory, purchases, point-of-sale (POS), customer balances, suppliers, cash shifts, expenses, and operational reports in one reliable local system.

### Key Features (Release 1.0 Roadmap)
- **Products & Barcodes:** SKU management, categories, multi-barcode support, and camera scanning (`mobile_scanner`).
- **Batch & Expiry Control (FEFO):** Track product batches, expiry dates, and enforce First-Expired-First-Out stock deduction.
- **POS & Sales Invoices:** Fast checkout, discounts, full/partial/mixed payments, and immutable invoice price/cost snapshots.
- **Customer CRM & Debts:** Customer ledger, open balances, collections, and multi-invoice payment allocations.
- **Suppliers & Purchases:** Purchase orders, stock receiving, batch generation, and supplier tracking.
- **Returns & Adjustments:** Full/partial returns with separate handling for sellable vs. damaged stock, plus stocktaking sessions.
- **Cash Shifts & Expenses:** Shift open/close reconciliation, cash movements, and categorized expenses.
- **Security & Reliability:** Role-based access control (RBAC) enforced in business logic, atomic SQLite transactions, audit logs, and local backup/restore.
- **Bilingual UI (i18n / l10n):** Full English (`LTR`) and Arabic (`RTL`) support via `.arb` localization files.

### Architecture & Tech Stack
VYRA follows a **Feature-First Clean Architecture** with strict separation of concerns (`Presentation → Domain → Data → SQLite`):

| Layer / Tool | Choice | Purpose |
| :--- | :--- | :--- |
| **Framework** | Flutter (Material 3) | Cross-platform UI & responsive components |
| **Language** | Dart | Type-safe application & domain logic |
| **State Management** | Riverpod (`flutter_riverpod`) | Reactive state & dependency injection |
| **Navigation** | GoRouter (`go_router`) | Declarative routing & route guards |
| **Local Database** | SQLite (`sqflite`) | Relational storage, foreign keys, & atomic transactions |
| **Localization** | `flutter_localizations` + `intl` | Centralized `.arb` translations (`en` / `ar`) |
| **Barcode Scanner** | `mobile_scanner` | Camera-based barcode scanning |
| **Preferences** | `shared_preferences` | Non-sensitive local user preferences |

### Project Structure
```text
lib/
├── app/                 # App entry configuration, GoRouter, and Theme/Color tokens
├── core/                # Shared utilities, extensions, database, and error handling
├── features/            # Feature-first modules (presentation, domain, data)
│   └── dashboard/       # Main dashboard module
└── l10n/                # Centralized ARB translation files & generated localizations
```

### Getting Started

#### Prerequisites
- Flutter SDK (`>= 3.47.x` / Dart `>= 3.13.x`)
- Android Studio / VS Code with Flutter & Dart extensions

#### Installation & Run
```bash
# 1. Clone the repository
git clone <your-repository-url>
cd vyra

# 2. Install dependencies and generate localization files (AppLocalizations)
flutter pub get

# 3. Run the application
flutter run
```

### Quality & Testing
Before committing any changes, run the standard quality checks:
```bash
dart format lib test
flutter analyze
flutter test
```

---

## فيرا — العربية

> **اعرف مخزونك. تحكم في أعمالك.**  
> نظام متكامل لإدارة المتاجر والمخزون ونقاط البيع والعملاء يعمل محلياً (**Offline-First**) باستخدام Flutter و SQLite.

**تطوير:** Eng. Bassem Al-Taheri

### نبذة عن المشروع
**فيرا (VYRA)** هو تطبيق لإدارة المتاجر والأنشطة التجارية يربط بين المنتجات، الدفعات وتواريخ الصلاحية، المشتريات، المبيعات (POS)، ديون العملاء والتحصيلات، الموردين، ورديات الصندوق، المصروفات، والتقارير التشغيلية في منظومة واحدة موثوقة وسريعة.

### المميزات الرئيسية (نطاق الإصدار 1.0)
- **المنتجات والباركود:** إدارة الأصناف والتصنيفات ورموز `SKU` ومسح الباركود بالكاميرا.
- **إدارة الدفعات والصلاحية (FEFO):** تتبع الدفعات وصرف الأقرب انتهاءً أولاً مع تنبيهات النقص والانتهاء.
- **نقطة البيع وفواتير المبيعات:** بيع سريع، خصومات، دفع كامل أو جزئي، وحفظ لقطة السعر والتكلفة وقت الفاتورة.
- **العملاء والديون:** دفتر العميل وتوزيع الدفعة الواحدة على عدة فواتير.
- **المشتريات والموردون والمرتجعات:** استلام البضائع وتوليد الدفعات، ومعالجة المرتجعات السليمة والتالفة.
- **الصندوق والمصروفات والتقارير:** فتح وإغلاق الورديات، مطابقة الصندوق، وتقارير المبيعات والأرباح التشغيلية.
- **الأمان والموثوقية:** صلاحيات مستخدمين في طبقة المنطق، معاملات SQLite ذرية، سجل تدقيق، ونسخ احتياطي محلي.
- **ثنائي اللغة (`i18n / l10n`):** دعم كامل للعربية (`RTL`) والإنجليزية (`LTR`) عبر ملفات `.arb`.

### تشغيل المشروع وفحص الجودة
```bash
flutter pub get
dart format lib test
flutter analyze
flutter test
flutter run
```
