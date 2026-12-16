# ApexFrame Launcher — starter project

Первая основа кроссплатформенного лаунчера Minecraft Java Edition на Flutter.

## Уже есть
- интерфейс для Android и настольных платформ;
- выбор версий Minecraft (пока список-пример);
- настройка памяти профиля;
- дополнительная панель настроек;
- честная заглушка вместо фиктивного запуска игры.

## Пока не реализовано
Этот проект пока НЕ скачивает Minecraft, НЕ выполняет вход в Microsoft, НЕ устанавливает Java и НЕ запускает игру. Для этого нужны отдельные модули.

Android Java Edition требует совместимого Java Runtime, графического и input-моста. На Windows/Linux/macOS запуск Java-процесса устроен иначе. Эти части будем подключать отдельно.

## Запуск проекта
1. Установи Flutter SDK.
2. Распакуй архив.
3. В папке проекта выполни `flutter pub get`.
4. Для Android: `flutter run` при подключённом устройстве.
5. Для Windows: `flutter run -d windows` после включения desktop support.

Используй официальную авторизацию Microsoft и игровые файлы, полученные законным способом. Не распространяй игровые JAR-файлы и ассеты Minecraft вместе с лаунчером.


## Build APK using GitHub Actions (without installing Flutter locally)
1. Create a GitHub repository and upload the project files.
2. Open the repository's **Actions** tab.
3. Select **Build Android APK** and press **Run workflow** (or push to `main`).
4. When the workflow finishes, open its run and download the `apexframe-launcher-apk` artifact.

The workflow generates the Android platform folder and compiles a release APK in GitHub's build environment. This workflow has been provided but has not been executed or verified in this environment.
