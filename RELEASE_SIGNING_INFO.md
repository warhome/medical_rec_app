# Информация о релизной подписи APK

## Расположение файлов

- **Keystore файл**: `android/app/upload-keystore.jks`
- **Конфигурация подписи**: `android/key.properties`
- **Релизный APK**: `build/app/outputs/flutter-apk/app-release.apk`

## Параметры keystore

- **Алиас ключа**: upload
- **Пароль keystore**: android123
- **Пароль ключа**: android123
- **Срок действия**: 10000 дней (до 18 апреля 2053 года)
- **Алгоритм**: RSA 2048 бит
- **Подпись**: SHA384withRSA

## Информация о сертификате

- **DN**: CN=Medical Rec App, OU=Development, O=Medical Rec, L=Moscow, ST=Moscow, C=RU
- **SHA-256**: de6080c998391f7b27da7fd5696ef857097b376ad226e21afe0f12a6f1fd58f6
- **SHA-1**: 4be14f4d991d3050593bbb9009af8596a5576f60

## Сборка релизного APK

Для сборки нового релизного APK используйте команду:

```bash
flutter build apk --release
```

APK будет автоматически подписан сертификатом из keystore.

## ВАЖНО!

⚠️ **Храните файл `android/app/upload-keystore.jks` в безопасном месте!**

Без этого файла и паролей вы не сможете обновлять приложение в Google Play Store.

Рекомендуется:
1. Создать резервную копию keystore файла
2. Сохранить пароли в надежном месте (password manager)
3. Добавить `android/app/upload-keystore.jks` в `.gitignore` (уже добавлено)
4. Рассмотреть использование Google Play App Signing для дополнительной безопасности

## Размещение в Google Play

Текущий релизный APK готов для загрузки в Google Play Console:
- Файл: `build/app/outputs/flutter-apk/app-release.apk`
- Размер: ~46 МБ
- Подпись: Проверена ✓

Для загрузки:
1. Перейдите в Google Play Console
2. Выберите ваше приложение
3. Перейдите в раздел "Релизы" → "Production"
4. Загрузите `app-release.apk`
5. Заполните необходимые метаданные и опубликуйте

---

*Дата создания: 1 декабря 2025*

