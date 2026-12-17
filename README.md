# Lab L4 · Task navigation

Flutter lab for COE67-332. Home owns the task list. Add returns a Task when the user submits a nonblank title. Detail receives a Task through its constructor and returns true when the user taps Mark done. Back returns null.

## Run

```sh
flutter pub get
flutter run
flutter test
```

To see the lifecycle log on Android, open Detail, press the Android Home button, reopen the app, then return to the task list. Expected log order is Detail: initState, App: paused, Detail: dispose.
