# BonGusto Clientes

App Flutter para clientes.

## Ubicacion

- carpeta: [clientes](/c:/Users/sebas/Desktop/bongusto_django/flutter/clientes)
- backend relacionado: [bongusto_django](/c:/Users/sebas/Desktop/bongusto_django/backend/bongusto_django)

## Arranque local

```powershell
cd C:\Users\sebas\Desktop\bongusto_django\flutter\clientes
flutter pub get
flutter run --dart-define=API_PORT=8001
```

Desde la raiz:

```powershell
.\scripts\run_clientes.ps1
```

## Integracion

- consume el backend en `backend/bongusto_django`
- no comparte codigo Python con Django
