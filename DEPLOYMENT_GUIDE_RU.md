# Text Converter Pro - Flutter App для монетизации

Готовое приложение на Flutter с подпиской для Google Play и RuStore.

## 📱 Функции

### Бесплатные:
- ✅ ЗАГЛАВНЫЕ БУКВЫ
- ✅ строчные буквы
- ✅ Перевернуть текст
- ✅ Счет слов и символов

### Премиум (с подпиской):
- 🔐 MD5 хеширование
- 🔐 SHA256 хеширование
- 📦 Base64 кодирование/декодирование
- 📡 Код Морзе
- 🔢 Двоичный код

---

## 🚀 Быстрый старт (5 минут)

### 1. Установка зависимостей
```bash
cd text_converter_pro
flutter pub get
```

### 2. Запуск на эмуляторе
```bash
flutter run
```

### 3. Тестирование подписок (Local)
Используй Google Play Billing для локального тестирования:
- Установи `google_play_billing` для симуляции платежей
- ID подписок: `text_converter_monthly`, `text_converter_yearly`

---

## 🎯 Настройка для Google Play

### Шаг 1: Создай аккаунт Google Play Developer
1. Перейди на https://play.google.com/console
2. Создай новый проект
3. Оплати регистрацию ($25 один раз)

### Шаг 2: Создай приложение
1. Нажми "Create app"
2. Заполни информацию:
   - **Название**: Text Converter Pro
   - **Описание**: Text conversion utility with premium features
   - **Категория**: Tools
   - **Тип**: Apps

### Шаг 3: Создай подписки (In-App Products)
1. Перейди в **Monetize → Products → Subscriptions**
2. Создай две подписки:

#### Подписка 1: Monthly
- **ID**: `text_converter_monthly`
- **Название**: Text Converter Pro Monthly
- **Описание**: Full access for 1 month
- **Цена**: €2.99 (или другая)
- **Период**: Monthly

#### Подписка 2: Yearly
- **ID**: `text_converter_yearly`
- **Название**: Text Converter Pro Yearly
- **Описание**: Full access for 1 year (save 30%)
- **Цена**: €19.99 (или другая)
- **Период**: Yearly

### Шаг 4: Настрой подписанный APK

```bash
# Создай ключ подписи (если его еще нет)
keytool -genkey -v -keystore ~/key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias key

# Подпиши APK
flutter build apk --release

# Или AAB (рекомендуется для Play Store)
flutter build appbundle --release
```

### Шаг 5: Загрузи на Google Play
1. В консоли Play переди в **Testing → Internal testing**
2. Загрузи файл `build/app/outputs/bundle/release/app-release.aab`
3. Заполни:
   - Screenshots (5 штук минимум)
   - Description
   - Privacy Policy (обязательно!)
4. Нажми **Save and continue**

### Шаг 6: Запросить на Review
1. Заполни все остальные разделы
2. Нажми **Submit for Review**
3. Жди утверждения (обычно 24-48 часов)

---

## 🎯 Настройка для RuStore

### Шаг 1: Создай аккаунт RuStore Developer
1. Перейди на https://console.rustore.ru/
2. Зарегистрируйся (требуется российский номер телефона)

### Шаг 2: Создай приложение
1. Нажми "Добавить приложение"
2. Заполни информацию:
   - **Название**: Text Converter Pro
   - **Описание**: Мощный инструмент для преобразования текста с премиум функциями
   - **Категория**: Утилиты

### Шаг 3: Создай подписки (внутриприложные товары)
1. Перейди в **Продукты → Внутриприложные товары → Подписки**
2. Создай две подписки (аналогично Google Play):

#### Подписка 1: Месячная
- **ID**: `text_converter_monthly_ru`
- **Название**: Полный доступ на месяц
- **Цена**: 199 ₽ (или другая)
- **Период**: 1 месяц

#### Подписка 2: Годовая
- **ID**: `text_converter_yearly_ru`
- **Название**: Полный доступ на год
- **Цена**: 1499 ₽ (или другая)
- **Период**: 1 год

### Шаг 4: Загрузи APK
1. Создай релизный APK:
```bash
flutter build apk --release
```

2. В консоли RuStore перейди в **Версии → Добавить версию**
3. Загрузи `build/app/outputs/apk/release/app-release.apk`

### Шаг 5: Заполни метаданные
- Скриншоты (минимум 2)
- Иконка (512x512)
- Баннер (1024x500)
- Описание

### Шаг 6: Отправь на проверку
- Убедись что все заполнено корректно
- Нажми "Отправить на проверку"
- Обычно утверждение за 1-2 дня

---

## 📝 Важные настройки

### Product IDs (КРИТИЧНО!)
Измени Product IDs в коде на реальные ID из консоли:

**lib/providers/subscription_provider.dart:**
```dart
static const String _monthlySubscriptionId = 'YOUR_MONTHLY_ID_HERE';
static const String _yearlySubscriptionId = 'YOUR_YEARLY_ID_HERE';
```

### Privacy Policy
Создай Privacy Policy (требуется для обоих сторов):
- Используй https://privacypolicygenerator.info/
- Загрузи на свой сайт
- Ссылка в консолях сторов

### App Signing
- Google Play сам подпишет для вас
- RuStore требует собственной подписи

---

## 💰 Комиссии и доходы

### Google Play
- **Комиссия**: 30% (15% после 1 года если доход < $1M)
- **Вывод**: На Google Play Merchant Center
- **Минимум для вывода**: $100

### RuStore
- **Комиссия**: 20-30% (зависит от договора)
- **Вывод**: На российский банковский счет
- **Минимум для вывода**: 1500 ₽

### Примерные доходы
При 100 активных подписчиков по €2.99/месяц:
- **Месячный доход**: €299
- **Чистый (после Google Play)**: €209
- **Чистый (после RuStore)**: €239

---

## 🧪 Тестирование подписок

### Google Play Testing
1. Добавь тестовый аккаунт в консоли:
   **Settings → License Testing**
2. Добавь свой Google аккаунт
3. Устанавливай приложение только с этого аккаунта
4. Подписки будут бесплатными для тестирования

### RuStore Testing
1. Создай тестовый аккаунт в RuStore
2. Используй его для установки
3. Тестируй подписки перед публикацией

---

## 🔒 Безопасность и Compliance

### Обязательно:
- [ ] Privacy Policy на английском и русском
- [ ] Terms of Service
- [ ] Ясное описание периода подписки
- [ ] Информация о продлении подписки
- [ ] Легкий способ отмены (в Settings → Apps → Subscriptions)

### Рекомендуется:
- [ ] Crash reporting (Firebase)
- [ ] Analytics (Google Analytics)
- [ ] Регулярное обновление контента
- [ ] Быстрый ответ на отзывы

---

## 📊 Мониторинг и аналитика

Добавь Google Analytics (опционально):

```yaml
# pubspec.yaml
dependencies:
  firebase_core: ^2.24.0
  firebase_analytics: ^10.4.0
```

---

## ⚠️ Типичные проблемы и решения

### "Subscriptions not found"
- Убедись что Product IDs совпадают в коде и консоли
- Дождись активации подписок (может занять час)

### "PurchaseException: BILLING_UNAVAILABLE"
- Используй реальный аккаунт Google (не тестовый)
- Убедись что Google Play Services установлены на устройстве

### Приложение отклонено в Google Play
Частые причины:
- Нет Privacy Policy
- Нет Terms of Service
- Неясное описание платежей
- Скриншоты не отражают функционал

---

## 🚀 Что дальше?

1. **Добавь Analytics** - отслеживай пользователей
2. **Добавь Rating Prompt** - просиль оценки
3. **Добавь Push Notifications** - информируй о новых функциях
4. **Локализация** - переведи на 5+ языков
5. **A/B Testing** - тестируй цены подписок

---

## 📚 Полезные ссылки

- Google Play Billing: https://developer.android.com/google-play/billing
- RuStore API: https://www.rustore.ru/help
- Flutter In-App Purchase: https://pub.dev/packages/in_app_purchase
- Material Design 3: https://m3.material.io/

---

## ❓ Часто задаваемые вопросы

**Q: Можно ли зарабатывать без российского банка?**
A: Да, через Google Play. RuStore требует российский счет.

**Q: Как избежать комиссий?**
A: Нельзя. Это стандартная практика всех сторов.

**Q: Сколько времени до первого дохода?**
A: 2-3 недели после одобрения + 1 месяц до первой выплаты.

**Q: Нужен ли сертификат SSL?**
A: Для Privacy Policy да, используй HTTPS.

---

## 📞 Поддержка

Если есть вопросы:
1. Проверь официальные документы
2. Свяжись с поддержкой Google Play / RuStore
3. Посмотри на форумах Flutter

**Удачи в монетизации! 🚀💰**
