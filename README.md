# Todo App with GetX

Todo app in Flutter. Tasks are grouped by type, saved on the device, and summarized in a report.

![Flutter](https://img.shields.io/badge/Flutter-3.44-02569B) ![Platform](https://img.shields.io/badge/platform-Android%20%7C%20iOS%20%7C%20web%20%7C%20desktop-lightgrey)

<p>
  <img src="docs/home.png" width="24%" alt="Task types">
  <img src="docs/detail.png" width="24%" alt="Todos of one type">
  <img src="docs/report.png" width="24%" alt="Report">
  <img src="docs/dark.png" width="24%" alt="Dark theme">
</p>

## Features

- Create a task type with an icon and a color
- Add todos, tap to finish them, swipe to delete finished ones
- Hold a card and drag it to the button to delete the type
- Report with the number of open, finished and all todos
- Light and dark theme, the choice is saved
- Everything is stored on the device with `get_storage`

## Run

```bash
git clone https://github.com/BaselAlbadish/Todo-application-with-GetX
cd Todo-application-with-GetX
flutter pub get
flutter run
```

Tests for the controller and the model: `flutter test`

## Structure

```
lib/app/
  core/       theme, colors, screen size extensions
  data/
    models/   Task
    providers/ and services/   read and write the local storage
  modules/
    home/     controller, page, dialogs
    detail/   todos of one type
    report/   statistics
```

GetX is used for three things:

| | |
|---|---|
| State | lists in `HomeController` are observable, `Obx` rebuilds only the widgets that read them |
| Dependencies | `HomeBinding` creates the controller with its repository, so tests can pass another one |
| Navigation | `Get.to` and `Get.back` without a context |

The controller does not know how tasks are stored. It works with `TaskRepository`, which uses `TaskProvider`, which writes JSON to the storage. The controller saves the list whenever it changes.
