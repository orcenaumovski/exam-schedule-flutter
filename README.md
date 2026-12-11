# Распоред за испити

Flutter апликација со статичка листа од 10 испити, хронолошко подредување,
различен изглед за поминати и идни испити и детален преглед со преостанато
време.

## Слики од апликацијата

### Листа на испити

![Листа на испити](screenshots/1.png)

### Детали за поминат испит

![Детали за поминат испит](screenshots/2.png)

### Детали за иден испит

![Детали за иден испит](screenshots/3.png)

## Број на индекс

Бројот на индекс е поставен во `lib/config/app_constants.dart`.

## Стартување

```powershell
flutter pub get
flutter run
```

За стартување во Chrome:

```powershell
flutter run -d chrome
```

## Проверки

```powershell
flutter analyze
flutter test
flutter build apk --debug
```
