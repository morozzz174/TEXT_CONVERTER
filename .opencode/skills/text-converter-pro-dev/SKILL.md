---
name: text-converter-pro-dev
description: Скилл для разработки, настройки, кастомизации и публикации приложения Text Converter Pro (Flutter). Используй этот скилл когда пользователь спрашивает о настройке Flutter app с подпиской, интеграции платежей (Google Play Billing, RuStore), добавлении новых конвертеров, изменении дизайна, развертывании приложения на Google Play или RuStore, отладке ошибок сборки, или вообще любых вопросах связанных с Text Converter Pro. Также используй этот скилл для помощи в публикации приложения, понимании архитектуры, добавлении функций, тестировании и монетизации.
---

# Text Converter Pro - Dev Skill

Полный скилл для разработки, кастомизации и публикации Flutter приложения Text Converter Pro с системой подписок.

---

## 📋 Структура проекта

```
text_converter_pro/
├── lib/
│   ├── main.dart                           # Точка входа, инициализация
│   ├── providers/
│   │   ├── subscription_provider.dart      # Управление подписками (Google Play Billing)
│   │   └── converter_provider.dart         # Логика преобразования текста
│   ├── screens/
│   │   ├── home_screen.dart               # Главный экран с UI
│   │   └── subscription_screen.dart        # Экран выбора плана подписки
│   ├── widgets/
│   │   ├── converter_selector.dart        # Dropdown для выбора конвертера
│   │   └── premium_banner.dart            # Баннер с предложением подписки
│   └── theme/
│       └── app_theme.dart                 # Material Design 3 (светлый/темный)
├── android/
│   ├── app/build.gradle                   # Конфиг уровня приложения
│   ├── build.gradle                       # Конфиг уровня проекта
│   └── app/src/main/AndroidManifest.xml   # Манифест с разрешениями
├── pubspec.yaml                           # Зависимости и конфиг
├── DEPLOYMENT_GUIDE_RU.md                 # Гайд по публикации
└── QUICK_START_RU.md                      # Быстрый старт
```

---

## 🚀 Быстрая настройка

### Первый запуск
```bash
cd text_converter_pro
flutter pub get
flutter run
```

### Сборка для публикации
```bash
# APK для RuStore
flutter build apk --release

# AAB для Google Play (рекомендуется)
flutter build appbundle --release
```

---

## 🎯 Частые задачи

### 1. Добавить новый конвертер

**Шаг 1:** Добавь ID в `lib/providers/converter_provider.dart`:
```dart
// Бесплатный
static const List<String> freeConverters = [
  'uppercase',
  'lowercase',
  'reverse',
  'wordcount',
  'your_new_converter',  // ← новый
];

// Или премиум
static const List<String> premiumConverters = [
  'md5',
  'sha256',
  'your_premium_converter',  // ← новый
];
```

**Шаг 2:** Реализуй логику в `_performConversion()`:
```dart
case 'your_new_converter':
  return yourConversionLogic(text);
```

**Шаг 3:** Добавь название в `converter_selector.dart`:
```dart
final converterNames = {
  // ... другие
  'your_new_converter': '🎯 Мой конвертер',
};
```

### 2. Изменить цены подписки

**В Google Play Console:**
1. Monetize → Products → Subscriptions
2. Выбери подписку
3. Edit pricing
4. Сохрани (вступает в силу через несколько часов)

**В RuStore Console:**
1. Продукты → Внутриприложные товары → Подписки
2. Выбери подписку
3. Изменить цену
4. Сохрани

### 3. Изменить цвета/дизайн

**Основные цвета в `lib/theme/app_theme.dart`:**
```dart
static const Color primaryColor = Color(0xFF6366F1);      // Фиолетовый
static const Color secondaryColor = Color(0xFF8B5CF6);    // Сиреневый
static const Color accentColor = Color(0xFFEC4899);       // Розовый
static const Color errorColor = Color(0xFFEF4444);        // Красный
static const Color successColor = Color(0xFF10B981);      // Зеленый

// Для темного режима
static const Color darkBg = Color(0xFF0F172A);
static const Color darkSurface = Color(0xFF1E293B);
```

**Изменить шрифты:** добавь в `pubspec.yaml` и используй через `TextStyle`

### 4. Добавить локализацию (другие языки)

```bash
flutter pub add intl
```

Создай файл `lib/l10n/app_en.arb`:
```json
{
  "appTitle": "Text Converter Pro",
  "uppercase": "UPPERCASE",
  "premium": "Premium"
}
```

Используй: `AppLocalizations.of(context)!.appTitle`

### 5. Добавить Firebase Analytics

```bash
flutter pub add firebase_core firebase_analytics
```

```dart
import 'package:firebase_analytics/firebase_analytics.dart';

final _analytics = FirebaseAnalytics.instance;

// Логирование события
_analytics.logEvent(name: 'premium_purchased');
```

---

## ⚠️ Часто встречаемые ошибки

### Ошибка: "Product not found"
**Причины:**
- Product IDs не совпадают в коде и консоли
- Подписка еще не активирована (ждать 1 час)
- Неверный пакет приложения

**Решение:**
```dart
// Проверь эти IDs совпадают с консолью
static const String _monthlySubscriptionId = 'text_converter_monthly';
static const String _yearlySubscriptionId = 'text_converter_yearly';
```

### Ошибка: "gradle build failed"
```bash
# 1. Очисти проект
flutter clean

# 2. Обнови зависимости
flutter pub get
flutter pub upgrade

# 3. Проверь версии в android/app/build.gradle
compileSdkVersion 34  # должно быть 34+
minSdkVersion 21      # должно быть 21+
```

### Приложение отклонено в Google Play
**Частые причины:**
- ❌ Нет Privacy Policy
- ❌ Неясное описание платежей
- ❌ Скриншоты не отражают функционал
- ❌ Нет Terms of Service

**Решение:**
1. Создай Privacy Policy на https://privacypolicygenerator.info
2. Загрузи на сайт (https://yoursite.com/privacy)
3. Обновить скриншоты в консоли

### Ошибка: "BILLING_UNAVAILABLE"
**Причины:**
- Google Play Services не установлены
- Используется эмулятор без Google Play

**Решение:**
- Используй реальное устройство
- Или эмулятор с Google Play (API 30+)

---

## 🔑 Ключевые файлы для настройки

| Файл | Что менять | Пример |
|------|-----------|---------|
| `pubspec.yaml` | Название, версия, зависимости | `version: 1.0.0+1` |
| `lib/theme/app_theme.dart` | Цвета, шрифты, компоненты | `primaryColor = 0xFF6366F1` |
| `lib/providers/subscription_provider.dart` | Product IDs, логика платежей | `_monthlySubscriptionId` |
| `lib/providers/converter_provider.dart` | Добавить/изменить конвертеры | `case 'uppercase':` |
| `android/app/build.gradle` | Пакет, версии SDK | `namespace = "com.app"` |
| `android/app/src/main/AndroidManifest.xml` | Разрешения, метаданные | `<uses-permission>` |

---

## 📦 Управление зависимостями

### Добавить пакет
```bash
flutter pub add package_name
```

### Обновить пакеты
```bash
flutter pub upgrade
```

### Проверить несовместимости
```bash
flutter pub outdated
```

### Основные зависимости проекта
```yaml
provider: ^6.4.0                 # State management
in_app_purchase: ^3.1.10         # Платежи
shared_preferences: ^2.2.2       # Локальное хранилище
crypto: ^3.0.3                   # Хеширование
intl: ^0.19.0                    # Локализация
```

---

## 🧪 Тестирование

### Тестирование подписок локально

**Google Play:**
1. Google Play Console → Settings → License Testing
2. Добавь свой Google аккаунт
3. Установи приложение с этого аккаунта
4. Подписки будут бесплатными

**RuStore:**
1. Создай тестовый аккаунт в RuStore
2. Установи приложение
3. Подписки будут бесплатными для тестирования

### Запуск на устройстве
```bash
# Список устройств
flutter devices

# Запуск на конкретном
flutter run -d device_id
```

### Отладка
```bash
# Посмотри логи
flutter logs

# Реал-тайм логи
flutter logs -f

# Запусти в режиме debug с разработчиком
flutter run --verbose
```

---

## 📱 Публикация

### Google Play (Полный процесс)

1. **Создай аккаунт:**
   - https://play.google.com/console
   - Оплати $25

2. **Создай подписки:**
   - Monetize → Products → Subscriptions
   - ID: `text_converter_monthly`, `text_converter_yearly`
   - Цены: €2.99, €19.99

3. **Подпиши приложение:**
   ```bash
   keytool -genkey -v -keystore ~/key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias key
   
   flutter build appbundle --release
   ```

4. **Загрузи AAB:**
   - Google Play Console → Internal testing
   - Upload `build/app/outputs/bundle/release/app-release.aab`

5. **Заполни информацию:**
   - Скриншоты (минимум 5)
   - Описание
   - Privacy Policy ссылка
   - Categories

6. **Отправь на review:**
   - Submit for Review
   - Жди 24-48 часов

### RuStore (Полный процесс)

1. **Создай аккаунт:**
   - https://console.rustore.ru
   - Требуется российский номер

2. **Создай подписки:**
   - Продукты → Подписки
   - ID: `text_converter_monthly_ru`, `text_converter_yearly_ru`
   - Цены: 199 ₽, 1499 ₽

3. **Собери APK:**
   ```bash
   flutter build apk --release
   ```

4. **Загрузи APK:**
   - Версии → Добавить версию
   - Upload `build/app/outputs/apk/release/app-release.apk`

5. **Заполни метаданные:**
   - Скриншоты
   - Иконка, баннер
   - Описание

6. **Отправь на проверку:**
   - Жди 1-2 дня

---

## 💰 Монетизация

### Расчет доходов
```
Месячная подписка: €2.99
Google Play (30%): €2.09 чистый
RuStore (20%): €2.39 чистый

При 100 активных: €209-239/месяц
При 1000 активных: €2090-2390/месяц
```

### Способы увеличить доход
1. **A/B тестирование цен** - пробуй разные
2. **Добавь рекламу** (AdMob) - дополнительный доход
3. **Премиум функции** - больше преобразований
4. **Локализация** - многоязычность привлекает
5. **Маркетинг** - продвижение в соцсетях

---

## 🔍 Диагностика проблем

### Команды для отладки
```bash
# Полная диагностика
flutter doctor -v

# Анализ кода
flutter analyze

# Проверить всё собирается
flutter build apk --debug

# Получить подробные логи сборки
flutter build apk --release -v

# Проверить дерево зависимостей
flutter pub deps

# Найти устаревшие пакеты
flutter pub outdated
```

### Проверить версии
```bash
# Версия Flutter
flutter --version

# Версия Dart
dart --version

# Android SDK версия
flutter doctor -v | grep "Android SDK"
```

---

## 📚 Полезные ссылки

- [Flutter документация](https://flutter.dev/docs)
- [In-App Purchase Package](https://pub.dev/packages/in_app_purchase)
- [Google Play Console](https://play.google.com/console)
- [RuStore Developer](https://www.rustore.ru/help)
- [Material Design 3](https://m3.material.io/)
- [Dart Language](https://dart.dev)

---

## ✅ Чеклист для публикации

### Перед публикацией
- [ ] Обновить версию в `pubspec.yaml`
- [ ] Протестировать все функции
- [ ] Проверить работу подписок
- [ ] Обновить скриншоты (минимум 5)
- [ ] Создать Privacy Policy
- [ ] Написать Terms of Service
- [ ] Проверить на разных устройствах
- [ ] Оптимизировать батарею/память
- [ ] Проверить все разрешения нужны

### После публикации
- [ ] Мониторить отзывы
- [ ] Отвечать на каждый отзыв
- [ ] Отслеживать краш-репорты
- [ ] Анализировать метрики (DAU, retention)
- [ ] Планировать обновления каждые 2-4 недели

---

## 🎨 Кастомизация и расширение

### Темы (светлый/темный режим)
Полностью настраивается в `lib/theme/app_theme.dart`. Включает:
- Палитра цветов (первичный, вторичный, акцент)
- Typography (шрифты, размеры)
- Component themes (AppBar, Button, Card, TextField)

### Provider (State Management)
Используется для:
- `SubscriptionProvider` - управление подписками
- `ConverterProvider` - состояние преобразований

Легко добавить новые провайдеры для других функций.

### Навигация
Текущая навигация простая (MaterialPageRoute). Можно улучшить:
```bash
flutter pub add go_router  # Рекомендуется
```

---

## ⚡ Совет: Быстрое увеличение аудитории

1. **День 1:** Опубликуй MVP (минимальный продукт)
2. **День 8-15:** Собери первые отзывы
3. **День 15-30:** Добавь популярные функции
4. **День 30+:** Маркетинг и оптимизация цен

**Помни:** Лучше запустить несовершенное, чем долго полировать идеальное! 🚀

---

## 🆘 Если что-то не работает

1. **Проверь логи:** `flutter logs`
2. **Очисти проект:** `flutter clean && flutter pub get`
3. **Переустанови:** `flutter clean && flutter pub upgrade`
4. **Эмулятор:** перезагрузи
5. **Google Play Services:** убедись установлены (если нужны)
6. **Версии:** проверь `flutter doctor -v`

Если всё еще не работает - приходи с ошибкой, помогу! 💪
