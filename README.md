# Harkstar Flutter starter

A small Flutter shop wired up with [Harkstar](https://harkstar.com): **event analytics and push
automation in one SDK**. Browse, add to cart, sign in, check out, and every step arrives in your
Harkstar dashboard as an event. Leave a cart behind, and an abandoned-cart campaign brings you back
with a push notification that opens the cart.

Use it to see Harkstar working in five minutes, or copy the parts you need into your own app. All
of the Harkstar code is in [`lib/analytics.dart`](lib/analytics.dart),
[`lib/notifications.dart`](lib/notifications.dart), [`lib/deeplinks.dart`](lib/deeplinks.dart) and
[`lib/app.dart`](lib/app.dart), plus the settings in the Android and iOS projects.

| | |
|---|---|
| **Shop** | Product list and product pages: `product_viewed` |
| **Cart** | `add_to_cart`, `remove_from_cart`, `checkout_started`, `purchase` |
| **Account** | Sign in and out (`identify`, `reset`), and this install's anonymous id |
| **Notifications** | Permission asked after the first add to cart; a tapped push opens the screen its link names |

Built with Flutter, go_router, FlutterFire and
[`harkstar_flutter`](https://pub.dev/packages/harkstar_flutter).

## Run it

You need Flutter 3.44 or later, and Android Studio or Xcode.

**1. Get the code.** Click **Use this template** on GitHub, or:

```bash
git clone https://github.com/HarkstarHQ/harkstar-flutter-starter.git
cd harkstar-flutter-starter
flutter pub get
```

**2. Add your Harkstar key.** [Sign up](https://harkstar.com) (free), create a project, and copy its
publishable key (`pk_live_…`) from **API keys**. Then:

```bash
cp harkstar.example.json harkstar.json
```

Set `apiKey` in `harkstar.json`, and pick a bundle id for the app, `bundleId`, such as
`com.yourname.harkstarshop`. Then write the iOS settings from it:

```bash
dart run tool/configure_ios.dart
```

Android reads `harkstar.json` when it builds. Run the iOS step again whenever you change the file.

**3. Add Firebase.** Harkstar sends notifications through your own Firebase project. With the
[FlutterFire CLI](https://firebase.google.com/docs/flutter/setup):

```bash
flutterfire configure
```

Choose your Firebase project, Android and iOS, and the bundle id from step 2. It writes
`lib/firebase_options.dart`, `android/app/google-services.json` and
`ios/Runner/GoogleService-Info.plist`, all ignored by git.

To send pushes, add your Firebase service account in the Harkstar dashboard under **Push settings →
Firebase credentials**, and for iOS, upload your APNs key to Firebase.
[Push notifications](https://harkstar.com/docs/flutter/push) has the details.

**4. Run it.**

```bash
flutter run
```

**5. See your events.** Tap around the shop, then open **Events** in your Harkstar dashboard. Events
are sent in batches every few seconds; **Send queued events now**, on the Account tab, sends them at
once.

## Try the abandoned cart

1. In the app, add something to the cart and leave without checking out.
2. In the dashboard, create a segment: people who did `add_to_cart`, and did `purchase` zero times,
   in the last day.
3. Create a campaign with that segment as its audience, triggered by `add_to_cart` after a wait (a
   few minutes while you test, two hours for real). Give it the deeplink `harkstarshop://cart`, and
   tick **Also send to people who haven't signed in** so it reaches guests too.
4. Close the app and wait. The push arrives; tapping it opens the cart.
5. Check out. The campaign's results count your `purchase` as a conversion.

When the wait is over, Harkstar checks the person still matches the segment, so someone who bought
in the meantime gets nothing. See
[Push notifications and campaigns](https://harkstar.com/docs/concepts/push).

## Settings

All in `harkstar.json`. Harkstar's library starts natively, before any Dart runs, so they go into the
app's `AndroidManifest.xml` (from [`android/app/build.gradle.kts`](android/app/build.gradle.kts)) and
`Info.plist` (from [`ios/Flutter/Harkstar.xcconfig`](ios/Flutter/Harkstar.xcconfig)).

| Setting | |
|---|---|
| `apiKey` | Your project's publishable key. Required. Never a secret key (`sk_live_…`). |
| `bundleId` | The iOS bundle id and Android package name, the same as your Firebase apps'. |
| `appleTeamId` | Your Apple team, to run on a real iPhone. |
| `endpoint` | Only if your project is not on Harkstar's cloud. |

To see what the library does while you test, turn on its debug log: see
[Troubleshooting](https://harkstar.com/docs/flutter/troubleshooting).

## Using it in your own app

- **Install:** `flutter pub add harkstar_flutter`, then add your key to the `AndroidManifest.xml`
  and `Info.plist`, as [Get started with Flutter](https://harkstar.com/docs/flutter) shows. iOS
  needs the Push Notifications capability and the `remote-notification` background mode, as here.
- **Events:** call `Harkstar.track(name, properties)` where things happen. Keep the names in one
  place, like [`lib/analytics.dart`](lib/analytics.dart).
- **People:** `Harkstar.identify(userId)` on sign-in and at every launch while signed in,
  `Harkstar.reset()` on sign-out.
- **Deeplinks:** listen to `Harkstar.deeplinks` for the app's whole life and route the links you
  expect, as [`lib/app.dart`](lib/app.dart) and [`lib/deeplinks.dart`](lib/deeplinks.dart) do.

## Licence

MIT. Do what you like with it.
