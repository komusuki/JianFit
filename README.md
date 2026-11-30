# JianFit

**Your AI form coach, Coach Zhang.** Only clean reps count.

JianFit is an Android app that coaches home bodyweight exercises through the phone's camera. It tracks your body in real time, counts only the reps done with good form (attempted reps are shown separately), and Coach Zhang speaks short corrections like "Go lower." when your form slips. Everything runs on the phone: it works offline, and no video leaves the device.

**Exercises (7):** bodyweight squat, jump squat, forward lunge, reverse lunge, knee push-up, standard push-up, forearm plank (a timed hold).

## Requirements

- **To install:** an Android phone running Android 7.0 or newer, with a camera. Tested on a Huawei Nova 5T.
- **To build:** Flutter (stable) with Dart 3.13.7 or newer (see `pubspec.yaml`), the Android SDK, and a phone or emulator. Run `flutter doctor` to check your setup.

## Build

```
git clone https://github.com/komusuki/JianFit.git
cd JianFit
flutter pub get
flutter build apk --release
```

The APK is written to `build/app/outputs/flutter-apk/app-release.apk`. To install it on a phone connected by USB (with USB debugging on), run `flutter install --release`.

## Install the APK

1. Download `JianFit-v1.0.apk` from the team Google Drive on the phone.
2. Open it. If Android asks, allow your browser or Drive to install unknown apps.
3. Open JianFit and allow camera access.

## How to use

The app has four tabs: **Today**, **Exercises**, **History** and **Settings**.

### Single exercise

1. Open **Exercises** (or pick an exercise on **Today**).
2. Choose the exercise, then set **Correct reps per set** (or seconds for the plank), **Sets**, **Rest between sets** and **Strictness**.
3. Tap **Start**. Place the phone as the setup screen shows (side view, 2 to 3 meters away; floor level for floor exercises, which turn the screen to landscape).
4. Stand or get into position and hold still until setup finishes, then start your reps.
5. During a set, the panel shows correct reps against the target and attempted reps. Use **Pause**, **Resume** or **Stop**. A set ends when you reach the target correct reps, then the rest timer starts.
6. After the last set, the **Workout summary** shows your sets and form accuracy.

### Routines

- **Build:** on **Today**, tap **Build a routine** (or **All routines**, then **New routine**). Name it, tap **Add exercise** for each exercise, set its targets, and tap **Save**.
- **Run:** tap **Start routine** on **Today**, or tap a routine in the list. Exercises run one after another, each with its own setup.
- **Skip:** during a routine, tap **Skip to** the next exercise.
- **Edit or delete:** in the routine list, use the **Edit** or **Delete** button next to a routine. Deleting a routine keeps its past sessions in History.

### History

- Open **History** to see past workouts, newest first.
- Tap a workout to open its summary.
- Tap **Delete** next to a workout to remove it.

### Settings

- **Strictness:** Beginner, Standard or Strict, used as the default for new workouts.
- **Voice cues:** turn Coach Zhang's spoken cues on or off.
- **Coach voice:** English (with a choice of installed English voices), Mandarin voice reading English cues, or Mandarin cues. **Test voice** plays a sample. Mandarin needs a Mandarin voice installed on the phone; otherwise the coach speaks English.
- **Colors:** choose one of four color sets for the app.

## Tips for good tracking

- Keep your whole body in the frame, in good light.
- Film from the side, with the phone steady (leaning on something or on a stand).
- Hold still for a moment at the start of each set so the setup can finish.

## Project

JianFit was built in 3 weeks by a 3-person team for an introductory AI course, using Flutter and Google ML Kit pose detection.
