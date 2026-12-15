<div align="center">

<img src="desktop/kinosfera.png" width="82" alt="">

# Киносфера

Смотрите фильмы и ролики вместе, даже если вы в разных городах. Хозяин комнаты управляет воспроизведением, а друзья смотрят синхронно, разговаривают и отправляют реакции. Для входа по приглашению достаточно браузера.

[**Открыть в браузере**](https://kino-access-production.up.railway.app/start) · [Конфиденциальность](https://maidenchaos.github.io/kinosfera/privacy.html) · [Все загрузки](https://github.com/maidenchaos/kinosfera/releases/latest) · [Инструкция для разработчиков](#разработка)

</div>

## [Установка](https://maidenchaos.github.io/kinosfera/downloads.html)

| Платформа | Файл | Как запустить |
| --- | --- | --- |
| Android 7 и новее | [Kinosfera-Connect-14.apk](https://github.com/maidenchaos/kinosfera/releases/download/v14.0.0/Kinosfera-Connect-14.apk) | Скачайте и откройте APK на телефоне. Это обновление Connect 13. С более ранними сборками приложение устанавливается отдельно. |
| Windows 10 и 11, x64 | [Kinosfera.exe](https://github.com/maidenchaos/kinosfera/releases/download/v14.0.0/Kinosfera.exe) | Переносимый запуск без установки. Можно закрепить ярлык на рабочем столе. |
| Linux, x86-64 | [Kinosfera.AppImage](https://github.com/maidenchaos/kinosfera/releases/download/v14.0.0/Kinosfera.AppImage) | Разрешите запуск файла по инструкции ниже. |
| macOS, iOS и другие системы | [Веб-версия](https://kino-access-production.up.railway.app/) | Откройте ссылку в актуальном браузере. На iPhone в Safari выберите «Поделиться» → «На экран Домой». |

Все версии требуют подключения к сети. Windows и Linux запускают сайт в отдельном окне установленного Edge, Chrome, Chromium или Brave, если поддерживается. Иначе откроется браузер по умолчанию. На Android используется системный WebView. Для голосового чата разрешите доступ к микрофону. Доступность видео зависит от источника и региона.

Windows и Linux поставляются без цифровой подписи издателя. Сверяйте файлы с [SHA256SUMS](https://github.com/maidenchaos/kinosfera/releases/download/v14.0.0/SHA256SUMS).

### Linux

В каталоге загрузки выполните

```sh
chmod +x Kinosfera.AppImage
./Kinosfera.AppImage
```

Если FUSE недоступен, используйте `./Kinosfera.AppImage --appimage-extract-and-run`.

## Настройки · Settings

Нажмите ⚙ рядом с друзьями в лобби или откройте **Профиль → Настройки**. Выберите русский или английский язык и один из шести фонов. Изменения применяются сразу и сохраняются на этом устройстве. Здесь же можно прочитать политику конфиденциальности.

**English:** Kinosfera is an open-source watch party app with synchronized playback, voice chat and private invitations. Open **⚙ → English** in the lobby or go to **Profile → Settings**. Language and background preferences are saved on this device.

## Как смотреть вместе

1. Создайте комнату и выберите видео.
2. Нажмите «Пригласить». Для приватной комнаты создайте ссылку на 24 часа и отправьте её друзьям.
3. По ссылке доступна история чата. Владелец может отозвать ссылку и передать корону другому участнику.
4. Управлять воспроизведением может владелец. Каждый участник отдельно регулирует громкость видео и голосов.

## Разработка

### Сайт и сервер

Для локального запуска установите Node.js 24 и npm. Из корня репозитория выполните

```sh
cd web
npm ci
npm test
npm run build
npm start
```

Откройте [localhost:3000](http://localhost:3000). Сервер создаёт пустую SQLite-базу в `web/data` и применяет миграции из `web/drizzle`. После правок интерфейса повторите `npm run build`. Для новой базы остановите сервер и запустите его с другим значением DATA_DIR.

| Переменная | Назначение |
| --- | --- |
| PORT, BIND | По умолчанию 3000 и 127.0.0.1 |
| DATA_DIR | Постоянный каталог SQLite вне public |
| PUBLIC_ORIGIN | Внешний HTTPS-адрес без завершающего слеша. Обязателен вместе с DATA_DIR при NODE_ENV=production |
| GOOGLE_CLIENT_ID | Необязательный публичный идентификатор Google OAuth для своего адреса |

Это переносимая редакция приложения с адаптером Node.js и SQLite. Рабочий сайт использует другую среду исполнения. Файлы чужих фильмов, постеры, полные индексы каталогов и коллекция GIF в сборку не входят. Вместо них есть ссылки на источники, сокращённые примеры, обложка и анимированные реакции. Для собственной установки укажите свой HTTPS-адрес в приложениях. Установка своего сервера создаёт отдельные комнаты и аккаунты.

### Android

В `android/` находятся манифест, ресурсы и Smali, восстановленные из выпущенного APK 14. Оригинальный Java-проект не сохранился. Для своей сборки нужны JDK 17+, [Apktool 2.11.1](https://github.com/iBotPeaches/Apktool/releases/tag/v2.11.1) и Android SDK Build Tools 35.0.0. Команды рассчитаны на утилиты в PATH и существующий собственный ключ в my-release.jks.

```sh
apktool b android -o unsigned.apk
zipalign -f -p 4 unsigned.apk aligned.apk
apksigner sign --ks my-release.jks --out my-build.apk aligned.apk
apksigner verify --verbose my-build.apk
```

Ключ издателя в репозитории отсутствует. Сборка с другой подписью не установится поверх официального APK. Адреса подключения заданы в `android/smali/app/kinosfera/watchalt/Main.smali`.

### Windows и Linux

Сборка выполняется из корня проекта в Linux x86-64. Для Windows нужны Zig 0.13.0 и ImageMagick 6. Для Linux установите squashfs-tools и curl. Скрипт проверяет контрольную сумму загружаемого AppImage runtime. Если upstream обновился, укажите проверенный локальный файл в переменной RUNTIME.

```sh
./desktop/build-win.sh
./desktop/build-linux.sh
```

Результат появится в `desktop/`. Для смены адреса отредактируйте `windows.c` и `AppRun`.

## Лицензия

Код проекта распространяется на условиях [MIT](LICENSE). Названия, видеоматериалы, метаданные сторонних каталогов и внешние сервисы принадлежат их правообладателям. Зависимости и [AppImage runtime](https://github.com/AppImage/type2-runtime) имеют собственные лицензии.
