# flutter-widgets-taras

Практична робота 5 «Віджети і компоненти» - «Програмування для мобільних платформ».
Автор: Тарас Денис Миколайович (alk43).

Flutter-застосунок з власними віджетами (Stateless і Stateful, анімації), простим
керуванням станом через `ChangeNotifier` та адаптивною версткою.

## Інструкції з запуску

Потрібні Flutter SDK 3.16+ та Dart 3+.

```
flutter pub get
flutter analyze
flutter test
flutter run             # Android/iOS
flutter run -d chrome   # web-демо
```

## Структура

```
lib/
  main.dart
  screens/   home_screen.dart, products_screen.dart, profile_screen.dart
  widgets/   custom_button.dart, product_card.dart, profile_widget.dart, animated_counter.dart
  models/    user.dart, product.dart
  data/      products.dart (демонстраційні товари)
  utils/     constants.dart, themes.dart, app_state.dart
test/
  app_state_test.dart
  widgets/   custom_button_test.dart, app_flow_test.dart
docs/screenshots/
```

## Реалізовані віджети

| Віджет | Тип | Опис |
|---|---|---|
| `CustomButton` | Stateless | 4 стилі (primary, secondary, danger, outline), іконка, стан завантаження |
| `ProfileWidget` | Stateless | аватар з ініціалами, ім'я, email; компактний і розгорнутий режими, адаптація до ширини |
| `AnimatedCounter` | Stateful | анімація масштабу при зміні, перехід кольору на максимумі, плавний прогрес-бар, `dispose()` контролера |
| `ProductCard` | Stateful | анімація натискання, анімована іконка обраного, додавання в кошик, діалоги Material і Cupertino |

Екрани: `HomeScreen` (нижня навігація, showcase компонентів з інтерактивними контролами),
`ProductsScreen` (список або сітка залежно від ширини), `ProfileScreen`
(редагування імені, обране, кошик, темна тема).

## Керування станом

`AppState extends ChangeNotifier` - єдине джерело правди: обране, кількість товарів
у кошику, користувач, тема. `AppScope` (`InheritedNotifier`) передає його вниз по дереву
без сторонніх пакетів. Список обраного віддається лише як незмінна копія, оновлення
імені проходить валідацію.

## Скриншоти

Скриншоти головних екранів лежать у `docs/screenshots/`. Застосунок запущено командою `flutter run -d chrome` на Windows-ПК, знято вікно Chrome (Android-емулятора на цьому ПК немає).

| Компоненти | Каталог | Профіль |
|---|---|---|
| ![home](docs/screenshots/home.png) | ![products](docs/screenshots/products.png) | ![profile](docs/screenshots/profile.png) |

## Що ще не зроблено

- Swipe для обраного, zoom зображення та shimmer у `ProductCard` (товари без зображень).
- Деплой (Flutter Web / APK), відео-демонстрація, діаграми архітектури, Figma - потрібно
  зробити окремо й додати посилання сюди.

## Декларація використання ШІ

Відповідно до принципів академічної доброчесності зазначаю, що під час виконання роботи використовувався ШІ-асистент Claude (Anthropic) для: налагодження коду, пошуку довідкової інформації та форматування звітів і документації.

- Інструмент: Claude (Anthropic).
- Мета: налагодження коду, пошук довідкової інформації, форматування звітів і документації.
- Промпт: > TODO: вставити текст запиту, який подавався.
- Фрагменти, що увійшли до роботи: код у `lib/`, `test/`, текст README.
- Власне доопрацювання: > TODO: описати, що перевірено й змінено самостійно (запуск на емуляторі, `flutter analyze`, `flutter test`).
