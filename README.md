# I2D App

I2D ("Image to Data") turns paper documents into ERP entries. This Flutter
app is the scanner: a user logs in, scans paper documents with the camera and
uploads them to the I2D core service.

## How the repos fit together

| Repo | Role |
| --- | --- |
| `i2d-core` | Go HTTP API. Stores documents, supports many organisations (users only see their own organisation's data) and turns documents into ERP entries through adapters. |
| `i2d-app` (this repo) | Flutter scanner app for Android and iOS. Logs in and uploads scanned documents to `i2d-core`. |
| `i2d_frappe` | Frappe/ERPNext app. The first ERP adapter for `i2d-core`. |

## Run

The app reads the core API base URL from the `I2D_API_URL` build define.
It defaults to `http://10.0.2.2:8080` (the host machine as seen from an
Android emulator).

```sh
flutter pub get
flutter run --dart-define=I2D_API_URL=http://192.168.1.10:8080
```

## Test

```sh
flutter analyze
flutter test
```
