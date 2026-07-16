# SimpleApp — простое iOS-приложение → .ipa без Mac

Готовое SwiftUI-приложение (счётчик + список заметок) и пайплайн, который собирает
`.ipa` в облаке на бесплатных macOS-раннерах GitHub Actions. Mac и платный Apple
Developer аккаунт **не нужны**.

## Структура проекта

```
native-ios/
  project.yml          # описание Xcode-проекта для XcodeGen
  Sources/
    SimpleApp.swift     # точка входа приложения
    ContentView.swift    # экран со счётчиком и заметками
.github/workflows/
  ios-unsigned-ipa.yml   # workflow сборки unsigned .ipa
```

## Шаг 1. Собрать .ipa через GitHub Actions

1. Установи [Git](https://git-scm.com/) (если ещё нет) и зарегистрируйся на
   [github.com](https://github.com) (бесплатно).
2. Создай новый **публичный** репозиторий на GitHub (для публичных репо macOS-раннеры
   бесплатны без лимитов; для приватных есть бесплатный лимит минут в месяц).
3. Из папки проекта выполни:

   ```powershell
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/<твой-юзернейм>/<репозиторий>.git
   git push -u origin main
   ```

4. Открой репозиторий на GitHub → вкладка **Actions** → workflow
   **"Build Unsigned iOS IPA"** запустится автоматически после push (либо нажми
   **Run workflow** вручную).
5. Подожди 3–7 минут, пока сборка завершится (значок станет зелёным ✅).
6. Открой завершённый run → в разделе **Artifacts** скачай `SimpleApp-unsigned-ipa.zip`,
   распакуй — внутри будет `SimpleApp-unsigned.ipa`.

## Шаг 2. Установить .ipa на iPhone (через Sideloadly, Windows)

Файл собран **без подписи**, поэтому его нужно подписать твоим Apple ID перед
установкой — это делает Sideloadly прямо на Windows.

1. Установи [iTunes](https://apps.microsoft.com/detail/9pb2mz1zmb1s) или
   Apple Devices из Microsoft Store (нужны драйверы для связи с iPhone по USB).
2. Скачай [Sideloadly](https://sideloadly.io/) и установи.
3. Подключи iPhone к компьютеру по USB, разреши "Доверять этому компьютеру" на телефоне.
4. Открой Sideloadly, перетащи `SimpleApp-unsigned.ipa` в окно программы.
5. Укажи свой Apple ID (подойдёт обычный бесплатный, отдельный/тестовый — по желанию)
   и пароль, нажми **Start**.
6. После установки на iPhone: **Настройки → Основные → VPN и управление устройством**
   → выбери свой Apple ID → **Доверять**.
7. Приложение "SimpleApp" появится на главном экране.

Альтернатива Sideloadly — [AltStore](https://altstore.io/) (тоже работает на Windows,
но требует, чтобы AltServer работал в фоне на компьютере).

**Важно:** с бесплатным Apple ID приложение подписывается на **7 дней**, потом
перестанет открываться — нужно переустановить/переподписать через Sideloadly ещё раз.
Чтобы избежать этого ограничения, нужен платный Apple Developer аккаунт ($99/год)
или обход через TrollStore (работает только на некоторых версиях iOS).

## Как изменить приложение

- Экран приложения описан в `native-ios/Sources/ContentView.swift` — обычный SwiftUI-код,
  можно менять текст, добавлять кнопки, экраны и т.д.
- После любых правок — просто сделай `git push`, workflow пересоберёт `.ipa` автоматически.
- Название приложения и bundle id задаются в `native-ios/project.yml`
  (`INFOPLIST_KEY_CFBundleDisplayName` и `PRODUCT_BUNDLE_IDENTIFIER`).
