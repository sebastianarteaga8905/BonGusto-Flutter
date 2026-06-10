# BonGusto Mesero

App Flutter para meseros.

## Ubicacion

- carpeta: [mesero](/c:/Users/sebas/Desktop/bongusto_django/flutter/mesero)
- backend relacionado: [bongusto_django](/c:/Users/sebas/Desktop/bongusto_django/backend/bongusto_django)

## Arranque local

```powershell
cd C:\Users\sebas\Desktop\bongusto_django\flutter\mesero
flutter pub get
flutter run --dart-define=API_PORT=8001
```

Desde la raiz:

```powershell
.\scripts\run_mesero.ps1
```

## Integracion

- consume el backend en `backend/bongusto_django`
- no comparte codigo Python con Django
