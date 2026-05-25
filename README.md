# 🎬 LR12: Анімації - Login Screen з анімаціями

Цей проєкт є виконанням лабораторної роботи **LR12: Анімації - Login Screen з анімаціями**.

У додатку реалізовано login screen з послідовними анімаціями появи, анімованою кнопкою, loading state, success animation, error shake та mock-перевіркою credentials.

🌐 **Live Demo:** [https://animation-3dad6.web.app](https://animation-3dad6.web.app)

---

## 🎯 Мета роботи

Створити Login екран з різними типами анімацій у Flutter:

- fade in анімація логотипу;
- slide in анімація форми;
- scale анімація кнопки при натисканні;
- loading spinner під час mock-запиту;
- success checkmark з scale та fade ефектом;
- error shake при неправильних credentials;
- коректний lifecycle для `AnimationController` та `TextEditingController`.

---

## ✅ Виконані обов'язкові завдання

### 1. Setup AnimationController

- Створено `LoginScreen extends StatefulWidget`.
- State клас використовує `SingleTickerProviderStateMixin`.
- Додано `AnimationController` для shake-анімації.
- `AnimationController` ініціалізується в `initState()`.
- Контролер очищається в `dispose()`.

### 2. Logo Fade In Animation

- Логотип реалізовано через окремий widget `LoginLogo`.
- Для появи логотипу використано `AnimatedOpacity`.
- Анімація запускається після delay.
- Тривалості винесено в `AppDurations`.

### 3. Form Slide In Animation

- Форма з'являється знизу через `AnimatedPositioned`.
- Для позиціонування використано `Stack`.
- Додано custom curve `EntranceCurve`.
- Розміри та відступи винесено в `AppDimensions`.

### 4. Button Press Animation

- Кнопка `Login` має scale-анімацію при натисканні.
- Для зміни масштабу використано `AnimatedScale`.
- Стан натискання керується через `LoginController`.

### 5. Loading State Animation

- Після натискання `Login` показується `CircularProgressIndicator`.
- Перемикання між формою, loading та success станами реалізовано через `AnimatedSwitcher`.
- Mock-запит триває 2 секунди.

### 6. Success Animation

- Після успішного входу показується success animation.
- Використано `AnimatedScale` та `AnimatedOpacity`.
- Checkmark реалізовано через Lottie animation.
- Після success виконується перехід на окремий `SuccessScreen`.

### 7. Error Shake Animation

- При помилці форма труситься.
- Shake реалізовано через `AnimationController`, `TweenSequence`, `AnimatedBuilder` та `Transform.translate`.
- Після помилки показується `SnackBar`.
- Error state автоматично скидається після короткої затримки.

### 8. Email та Password TextFormFields

- Додано `TextFormField` для email.
- Додано `TextFormField` для password.
- Password поле використовує `obscureText`.
- Поля мають prefix icons.
- Валідація винесена в `Validators`.
- `TextEditingController` очищаються в `dispose()` через `LoginController`.

### 9. Mock Login Logic

- Додано mock auth service.
- Correct credentials:
  - email: `test@test.com`
  - password: `123456`
- Неправильні credentials показують error state та shake.
- Правильні credentials запускають success animation.
- Auth логіка працює через `AuthService` interface та `MockAuthService`.

### 10. Комбінування всіх анімацій

- Анімації працюють у правильній послідовності:
  - logo fade in;
  - form slide in;
  - staggered поява email, password та button;
  - loading spinner;
  - success або error animation.
- Додано можливість повторної спроби після помилки.
- Усі controllers очищаються коректно.

---

## 🌟 Додаткові завдання

У проєкті реалізовано всі додаткові варіанти:

### Варіант A: Hero Animation

- Додано `Hero` animation для логотипу.
- Після успішного входу відкривається `SuccessScreen`.
- Логотип плавно переходить між login screen та success screen.

### Варіант B: Lottie Animation

- Додано залежність `lottie`.
- Success checkmark замінено на Lottie animation.
- Lottie asset зберігається локально в `assets/animations/success_check.json`.

### Варіант C: Staggered Animations

- Email, password та button з'являються по черзі.
- Delays винесено в `AppDurations`.
- Staggered state керується через `LoginEntranceController`.

### Варіант D: Custom Curve

- Створено власний curve class `EntranceCurve`.
- Для руху використано `Cubic`.
- Custom curve застосовано до появи форми та form items.

---

## 🧪 Тестові credentials

Для успішного входу використовуйте:

```text
Email: test@test.com
Password: 123456
```

Сценарії для перевірки:

- порожні поля -> validation error + shake;
- неправильні credentials -> loading -> error shake;
- правильні credentials -> loading -> success animation -> Hero перехід.

---

## 📁 Структура проєкту

```text
lib/
├── main.dart
├── animations/
│   ├── entrance_curve.dart
│   └── shake_animation.dart
├── constants/
│   ├── app_assets.dart
│   ├── app_dimensions.dart
│   ├── app_durations.dart
│   ├── app_keys.dart
│   ├── app_strings.dart
│   ├── app_theme.dart
│   ├── auth_constants.dart
│   ├── hero_tags.dart
│   └── validation_constants.dart
├── controllers/
│   ├── login_controller.dart
│   └── login_entrance_controller.dart
├── models/
│   ├── login_result.dart
│   └── login_submission_result.dart
├── screens/
│   ├── login_screen.dart
│   └── success_screen.dart
├── services/
│   ├── auth_service.dart
│   └── mock_auth_service.dart
├── utils/
│   └── validators.dart
└── widgets/
    ├── animated_form_item.dart
    ├── error_actions.dart
    ├── loading_panel.dart
    ├── login_form_panel.dart
    ├── login_logo.dart
    ├── login_scene.dart
    ├── panel_shell.dart
    └── success_panel.dart
```

---

## 🚀 Як запустити

1. Встановити залежності:

```bash
flutter pub get
```

2. Запустити додаток:

```bash
flutter run
```

3. Запустити web-версію:

```bash
flutter run -d chrome
```

4. Перевірити код:

```bash
flutter analyze
flutter test
```

---

## 👤 Автор

| Поле | Деталі |
| :--- | :--- |
| **Студент** | Войтюк Назарій |
| **Група** | КН-311 |
| **Завдання** | LR12 - Анімації: Login Screen з анімаціями |
| **Live Demo** | [animation-3dad6.web.app](https://animation-3dad6.web.app) |
