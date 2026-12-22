# ProductivDesk — Audit and Refurbishment Plan

_Audit date: 2026-12-22 · Branch audited: `main` @ `ae80156` · Read-only audit. This is the only file the audit wrote by hand; `flutter pub get` also touched a few files (see §1.4a)._

## Executive summary

- **Health: poor.** About 14,600 lines of Dart, mostly hand-styled UI. The data layer is thin, and several screens show hardcoded fake data. **Tasks are written to Firestore but never read back**, so the app's core feature disappears on every restart.
- **The Android build will not configure on this Mac as committed.** `android/gradle.properties` points Gradle at a Windows JDK path, and the release signing block throws if `key.properties` is missing (even for debug builds). Both are predicted from the config; no Gradle build was run (see §1.6).
- `flutter analyze` reports **0 errors** (15 warnings, 362 infos), so the problems are logic and runtime, not compilation. **No tests. No Firestore rules or indexes in the repo.** The repository also deletes *every* group in the database from one method (`deleteAllGroups`).
- **4-ticket verdict: realistic only for the cut scope in Phase 3** (auth, groups, join by code, group tasks with checklists, assignment, "My tasks"). The full current feature set (removal approvals, push notifications, photos, social sign-in) needs 7–8 tickets.
- **Top 3 actions:** (1) open the Firebase console and check what rules, indexes and data actually exist (Phase 5, Blocking). (2) Ticket 1: make it build, delete dead code and stub screens, stop tracking build output. (3) Ticket 2: rewrite the data layer around Firestore streams and one model per entity before touching any more UI.

---

## Phase 1 — Critical audit

### 1.1 Structure

There is no recognisable architecture, only a partial attempt at "feature folders" that wasn't followed through.

| Evidence | Problem |
|---|---|
| `lib/features/tasks/data/repositories/group_repository.dart` | The group repository lives under `features/tasks/`. |
| `lib/model/` *and* `lib/features/tasks/data/models/` | Two model folders. `GroupModel` is in one, `TaskModel` in the other. |
| `lib/provider/` *and* `lib/features/tasks/providers/` | Two provider folders. The auth provider lives under `tasks/`. |
| `lib/features/auth/profile/` *and* `lib/features/home/profile/` | Profile screens split across two features. The sign-up step `profile_pic_upload.dart` sits under `home/`. |
| `lib/features/auth/controllers/navbar_controller.dart` | The bottom-nav controller lives under `auth/`. |
| `lib/features/home/views/edit_task..dart` | Double-dot filename. |
| `lib/features/auth/sign up/` and `lib/theme/custom theme/` | Spaces in paths. Imports have to use `sign%20up` ([router/get.router.dart:5](lib/router/get.router.dart#L5)). |
| `lib/enums/join_group-result.dart`, `lib/features/notification/notitfication.dart` | Hyphenated and misspelled filenames. |
| `-p/docs/` at repo root | Leftover from a botched `mkdir -p`. It holds the only Firestore schema notes (which contradict the code; see Phase 2). |
| `docs/mvp_audit.md` | A 2-byte file containing only a newline. |
| `lib/features/home/views/widgets/task_info.dart` | 0 bytes. |
| `linux/`, `macos/`, `windows/`, `web/`, `ios/` | Five platforms scaffolded. `firebase_options.dart` throws `UnsupportedError` for Linux. |

UI widgets talk to Firestore and Storage directly in places (`add_group.dart:47` holds a `FirebaseStorage` instance; `utils/helpers.dart:27` has an upload function). Screens also construct repositories directly (`member_space.dart`, `group_settings.dart:240`), so the repository/provider layer is skipped.

### 1.2 State management

**Three state systems are declared, two are used, and they're mixed in the same widgets.**

- **Riverpod** (`flutter_riverpod`) holds the app data: `taskNotifierProvider`, `todoNotifierProvider`, `groupNotifierProvider`, `adminGroupNotifierProvider`, `memberGroupNotifierProvider`, `removalRequestNotifierProvider`, `themeModeProvider`, `authProvider`, `profileNotifierProvider`. The style is mixed: legacy `StateNotifier` ([auth_provider.dart](lib/features/tasks/providers/auth_provider.dart), [theme_notifier.dart](lib/provider/theme_notifier.dart)) alongside `Notifier`. `riverpod_generator` and `build_runner` are dependencies, but there is no codegen.
- **GetX** handles navigation (`Get.to`/`Get.back`/`Get.toNamed`, 31 files import `package:get`), `GetMaterialApp`, and two `GetxController`s (`NavbarController`, `OnboardingController`). `Get.put(NavbarController())` is called inside `build()` methods in 7 places (e.g. [navbar.dart:31](lib/features/home/views/navbar.dart#L31), [add_task.dart:40](lib/features/home/views/add_task.dart#L40) as a field initialiser).
- **Bloc** (`bloc`, `flutter_bloc`, `equatable`) has **zero imports**. Empty `auth_bloc.dart` files were added in `87cff14` and later deleted.
- Plus `setState` in almost every screen, and `OverlayEntry` stored as mutable fields to fake dialogs (more than 10 places).

**Riverpod is being used wrongly, not just inconsistently:**

- **Three notifiers hold three independent copies of the group list** with no link between them. A new group is added to `groupNotifierProvider` ([add_group.dart:715](lib/features/group/add_group.dart#L715)), but the "My groups" tab renders `adminGroupNotifierProvider` ([admin_page.dart:55](lib/features/group/admin_page.dart#L55)). The new group doesn't appear until the tab is rebuilt from scratch. Rename and colour changes ([group_notifier.dart:46-84](lib/provider/group_notifier.dart#L46-L84)) update a list the screen doesn't watch. Joining a group ([group_card.dart:788](lib/features/group/group_card.dart#L788)) updates `groupNotifierProvider`, but the "Joined" tab watches `memberGroupNotifierProvider`.
- **`TaskNotifier.build()` returns `[]` and the load call is commented out** ([task_notifier.dart:10-24](lib/features/tasks/providers/task_notifier.dart#L10-L24)). See 1.3.
- **`todoNotifierProvider` is a global singleton that is never reset** (`deleteAll()` has no callers). Todos added while creating task A are still there when creating task B. Edit Task saves this global list as the edited task's todos ([edit_task..dart:74](lib/features/home/views/edit_task..dart#L74)).
- `AuthProvider.uid` *throws* if signed out ([auth_provider.dart:12-18](lib/features/tasks/providers/auth_provider.dart#L12-L18)), and screens call it in `build()`/`initState` with `!`.

### 1.3 Backend and data

**Backend:** Firebase Auth (email/password), Cloud Firestore and Firebase Storage. Initialised in [main.dart](lib/main.dart) via `firebase_options.dart`. The Gradle `google-services` plugin is commented out in [android/app/build.gradle:4](android/app/build.gradle#L4), which is fine because Dart-side options are used.

**Firestore layout as the code writes it:**

```
users/{uid}                      ← written at sign-up (auth_services.dart:69); never read anywhere
groups/{groupId}                 ← GroupModel; members[] and admins[] are uid arrays
groups/{groupId}/tasks/{taskId}  ← TaskModel; todos embedded as todoList[]
groups/{groupId}/removalRequests/{uid}
```

**Data flow:** Widget → (sometimes) Riverpod notifier → repository → Firestore `get()`/`set()`. **No `.snapshots()` anywhere in `lib/`**, so nothing updates in real time. Other members' changes are never seen without leaving and re-entering a screen.

**Data-layer bugs (all verified in source):**

| # | Location | Bug |
|---|---|---|
| D1 | [task_notifier.dart:10-24](lib/features/tasks/providers/task_notifier.dart#L10-L24), [task_repository.dart:46](lib/features/tasks/data/repositories/task_repository.dart#L46) | **Tasks are write-only.** `fetchTasks` exists but nothing calls it. After an app restart every group shows "No tasks yet". |
| D2 | [group_repository.dart:50-61](lib/features/tasks/data/repositories/group_repository.dart#L50-L61) | `deleteAllGroups()` fetches the **entire `groups` collection** and batch-deletes it: every user's groups. It's reachable via `GroupNotifier.deleteAllGroups()`. It only fails to wipe the database if the security rules stop it. |
| D3 | [task_model.dart:91-92](lib/features/tasks/data/models/task_model.dart#L91-L92) | `toMap()` always writes `createdAt: serverTimestamp()`, so every `updateTask` overwrites the creation date. |
| D4 | [edit_task..dart:71-82](lib/features/home/views/edit_task..dart#L71-L82) | Edit builds a new `TaskModel` without `priority`, `groupId`, `assignedTo` or `userId`. A full update writes `null` over them. |
| D5 | [task_model.dart:110-117](lib/features/tasks/data/models/task_model.dart#L110-L117), [group_model.dart:95-99](lib/model/group_model.dart#L95-L99) | `(map['createdAt'] as Timestamp)` with no null handling. Any snapshot with a pending server timestamp, or any doc missing the field, throws. This becomes fatal the moment streams are introduced. |
| D6 | [group_repository.dart:175](lib/features/tasks/data/repositories/group_repository.dart#L175) | Status typo `'appoved'`. Approval also doesn't decrement `membersCount` (join increments it, line 116). The count drifts. |
| D7 | [group_repository.dart](lib/features/tasks/data/repositories/group_repository.dart) (most methods), [task_repository.dart:11-18](lib/features/tasks/data/repositories/task_repository.dart#L11-L18) | Errors are caught and `print`ed, then the method returns normally. The notifier then reports success: `createGroup` failing still shows the group as created. |
| D8 | [group_repository.dart:23-30](lib/features/tasks/data/repositories/group_repository.dart#L23-L30) | Deleting a group leaves its `tasks` and `removalRequests` subcollections orphaned. |
| D9 | [member_space.dart:128](lib/features/group/member_space.dart#L128) | The join preview reads `data['description']`. The field is `groupDescription`. |
| D10 | [member_space.dart:141](lib/features/group/member_space.dart#L141) | "Group not found" snackbar fires unconditionally, even after a group *was* found and shown. |
| D11 | [add_group.dart:722-724](lib/features/group/add_group.dart#L722-L724) | Group icon upload is commented out. `groupIconUrl` is always `''`. |
| D12 | [add_group.dart:741](lib/features/group/add_group.dart#L741) | `addGroup` isn't awaited, and `Get.back()` runs immediately. Errors after navigation are lost. |
| D13 | [group_model.dart](lib/model/group_model.dart) `membersCount` + `members[]` | Denormalised count, maintained inconsistently (see D6). The group creator is added via `members: [creatorId]` while `membersCount` comes from a UI field `members = 1` ([add_group.dart:37](lib/features/group/add_group.dart#L37)). |
| D14 | [group_repository.dart:125-138](lib/features/tasks/data/repositories/group_repository.dart#L125-L138) | `isMember(uid)` checks whether the user is in *any* group, not a specific one. It's unused, which is lucky. |

**Security rules and indexes:** **None in the repo.** `firebase.json` has no `firestore` or `storage` section, and there's no `firestore.rules`, `storage.rules` or `firestore.indexes.json`. What's deployed is unknown and must be checked in the console (Phase 5).

- *Guess, needs checking:* if the project was created in **test mode**, those rules expire 30 days after creation. All reads and writes would then be denied, which would look like "the app is broken".
- These queries **require composite indexes** that aren't in the repo: `admins array-contains` + `orderBy createdAt` ([group_repository.dart:64-68](lib/features/tasks/data/repositories/group_repository.dart#L64-L68)), `members array-contains` + `orderBy createdAt` (lines 80-84), and `status ==` + `orderBy requestedAt` on `removalRequests` (lines 220-226). If the indexes weren't created in the console, these calls fail with `FAILED_PRECONDITION`.
- Join-by-code ([group_repository.dart:92-102](lib/features/tasks/data/repositories/group_repository.dart#L92-L102)) needs any signed-in user to be able to *list/query* the whole `groups` collection. Rules can't restrict a query to "only by code", so this design leaks every group to every user.

**Offline behaviour:** never designed for. Firestore's default Android cache means `get()` can serve cached data. But every write is `await`ed in the notifiers (e.g. [group_notifier.dart:19](lib/provider/group_notifier.dart#L19)), and while offline a Firestore write future doesn't complete until the server acknowledges it. So offline, the UI sits in `AsyncValue.loading()` indefinitely.

**Committed config:** `android/app/google-services.json`, `ios/Runner/GoogleService-Info.plist` and `lib/firebase_options.dart` are tracked in git. Firebase client keys aren't secrets in the strict sense, but with no rules in the repo they're the only thing between the internet and your database. I couldn't check whether the GitHub repo is public (`gh` isn't installed and I didn't query GitHub).

### 1.4 Code quality

**God widgets** (lines): `group_settings.dart` 1146, `group_card.dart` 1121, `add_task.dart` 934, `add_group.dart` 753, `edit_task..dart` 600, `profile.dart` 600, `task_card.dart` 509, `account.dart` 496. `group_card.dart` is one widget doing a preview card, a list card, a grid card, a rename dialog, a colour picker, a delete confirmation and the join action, all through hand-built `OverlayEntry`s.

**Duplication:**
- The same 9-colour palette list is built inline in at least 4 `build()` methods (`add_group.dart:107`, `homescreen.dart:65`, `removal_request.dart:42`, and others).
- `_formatDate` with a hand-written months array appears in `task_model.dart:140`, `member_space.dart:34`, `group_card.dart:105`, `admin_page.dart:24` and `add_task.dart:273`, even though `intl` is already a dependency.
- `getUserRole` is copy-pasted in `group_card.dart:83`, `task_screen.dart:51` and `task_card.dart`.
- Image-picker code (camera and gallery, each with the same error handling) is duplicated in `add_group.dart`, `profile.dart` and `profile_pic_upload.dart`.
- The text field with a character counter is written out twice per field (valid and over-limit branches) in `add_group.dart:187-314` and `add_task.dart`.
- `SystemChrome.setSystemUIOverlayStyle` is called inside `build()` in multiple screens.

**Crash bugs in UI code (verified):**

| Location | Bug |
|---|---|
| [add_group.dart:70](lib/features/group/add_group.dart#L70), [:93](lib/features/group/add_group.dart#L93) | Cancelling the image picker runs `const AssetImage(group) as File`, which is a guaranteed `TypeError`. It's caught and shown as a raw error snackbar. |
| [profile_pic_upload.dart:101](lib/features/home/profile/profile_pic_upload.dart#L101) | Same pattern: `const AssetImage(noUser) as XFile`. |
| [profile_pic_upload.dart:398](lib/features/home/profile/profile_pic_upload.dart#L398) | **Register** calls `XFile(selectedImage!.path)`. With no photo chosen this throws a null-check error. The `try` only catches `FirebaseAuthException`, so it's an uncaught exception. Registration isn't awaited either, and the screen navigates to Login whether or not it succeeded. |
| [add_group.dart:734](lib/features/group/add_group.dart#L734) | `color: selectedColor!`. Creating a group without choosing a colour shows "Error creating group: Null check operator…". |
| [profile_pic_upload.dart:130](lib/features/home/profile/profile_pic_upload.dart#L130) | **Skip** goes to `/navbar` without creating an account. The groups tabs then call `authProvider.uid!`, which throws "No authenticated user found". |

**Fake success and dead buttons (verified):**
- Profile **Save** shows "Profile updated successfully!" and saves nothing ([profile.dart:31-38](lib/features/auth/profile/profile.dart#L31-L38)).
- All Tasks **delete** loops over tasks with its body commented out, then shows "Tasks deleted" ([all_tasks.dart:43-51](lib/features/home/task_screen/all_tasks.dart#L43-L51)).
- Admin page delete icon: `onTap: () { // Delete logic }` ([admin_page.dart:69](lib/features/group/admin_page.dart#L69)).
- `add_members.dart:149`: `ActionButton(title: 'Create Group', onTap: () {})`.
- Security page action: `onTap: () {}` ([security.dart:107](lib/features/auth/profile/security.dart#L107)). The settings page has more empty handlers ([settings.dart:141](lib/features/auth/profile/settings.dart#L141)).
- Theme choice isn't persisted: the `prefs.setString` lines are commented out, and `loadTheme()` has no callers ([theme_notifier.dart:28-46](lib/provider/theme_notifier.dart#L28-L46)).

**Hardcoded or mock data shown as real:**
- Home: `"28 tasks"` ([homescreen.dart:221](lib/features/home/views/homescreen.dart#L221)), `'Group $index'` cards (lines 326, 338) and `'Good morning!'` whatever the time.
- View Members: 11 hardcoded names ([view_members.dart:77-97](lib/features/group/view_members.dart#L77-L97)).
- Task assignee picker: hardcoded `"Ayodele John"` and others ([add_task.dart:242](lib/features/home/views/add_task.dart#L242)). `assignedTo` is never set on create.
- Group Details: `'Flutter Dev Space'` ([group_details.dart:70](lib/features/group/group_details.dart#L70)).
- Assigned to me: one static `TaskCard` with `taskDateRange: "www"` ([assignedtomepage.dart:17-21](lib/features/home/views/assignedtomepage.dart#L17-L21)).
- Notifications: static `NotificationContainer()`s ([notitfication.dart](lib/features/notification/notitfication.dart)).

**Auth flow bugs:**
- Login pushes `Navbar` with `Get.to` ([login.dart:261](lib/features/auth/login/login.dart#L261)) on top of the `authStateChanges` gate in [app.dart:37-57](lib/app.dart#L37-L57), which has *already* switched to `Navbar`. You end up with two Navbars, and Back reveals the second one.
- Logout does `Get.toNamed(login)` ([account.dart:101](lib/features/auth/profile/account.dart#L101)), pushing Login onto the stack instead of resetting it.
- `AuthServices` swallows every exception and returns `null` ([auth_services.dart:30-41](lib/services/auth_services.dart#L30-L41)). Users see "Login Failed" with no reason (wrong password, no network and unknown email all look the same).
- The login form's validators never run: `handleLogin()` is unused, and the button calls the service directly.
- Two separate sign-up flows exist. `signup1 → profile_pic_upload` is used. `signup_page_2.dart` (with its own `createUserWithEmailAndPassword` that writes no `users` doc) is routed as `/signup2`, but nothing navigates there.
- Sign-up collects date of birth, gender and country, and stores none of them.

**Other quality issues:** 50 `print(` calls in `lib/`, 225 commented-out lines, 303 uses of the deprecated `Color.withOpacity`, and `Color.value` (deprecated) used for persistence. `analysis_options.yaml` (as committed) is the bare `flutter_lints` include.

### 1.4a Command output (all run 2026-12-22 on this Mac)

| Command | Result |
|---|---|
| `flutter --version` | Flutter **3.47.8** stable, Dart **3.13.7**. JDK 17.0.12 installed. |
| `flutter pub get` | **Succeeded** (exit 0). "Changed 10 dependencies!" in `pubspec.lock` (minor bumps, e.g. `vector_math 2.1.4 → 2.4.4`, `test_api 0.7.4 → 0.7.12`). 115 packages have newer versions blocked by constraints. |
| `flutter analyze` | **0 errors, 15 warnings, 362 infos** (377 issues, exit 1 because of the warnings). The Dart compiles statically. |
| `flutter pub outdated` | Firebase is **two majors behind**: `firebase_core` 3.15 (latest 5.3), `cloud_firestore` 5.6 (7.3), `firebase_auth` 5.6 (7.2), `firebase_storage` 12.4.7 (14.2). `flutter_riverpod` 2.6 (3.5). `flutter_lints` 4 (6). **Discontinued:** `build_resolvers` and `build_runner_core`, both pulled in transitively by the unused `build_runner`. |
| `flutter test` | **Fails:** `Test directory "test" not found.` (exit 1) |

**`flutter analyze` breakdown:**
- 307 × `deprecated_member_use` (almost all `withOpacity`, plus `Color.value`)
- 46 × `avoid_print`
- 6 × `unused_field`, 6 × `unused_local_variable`, 2 × `unused_element`, 1 × `unused_import`
- 5 × `use_build_context_synchronously` (real bugs: a `context` used after an `await`)
- 2 × `file_names` (`join_group-result.dart` and others)
- 1 each of `use_full_hex_values_for_flutter_colors` and `unnecessary_import`

The warnings confirm the dead code found by hand: `_validatePassword` unused ([login.dart:48](lib/features/auth/login/login.dart#L48)); `_authService` unused in sign-up ([signup1.dart:39](lib/features/auth/sign%20up/signup1.dart#L39)); `_storage` unused ([add_group.dart:47](lib/features/group/add_group.dart#L47)); the loop variable `task` in the no-op delete ([all_tasks.dart:47](lib/features/home/task_screen/all_tasks.dart#L47)); splash animation fields unused ([splashscreen.dart:16-17](lib/features/auth/onboarding/splashscreen.dart#L16-L17)).

**The 0 errors don't mean the app works.** Every critical bug in this report is a logic or runtime problem that the analyzer can't see.

**Side effects of the allowed commands (you should know about these):**
- `flutter pub get` **rewrote `analysis_options.yaml`**, adding an `analyzer.exclude` block for `build/**` and the platform folders. It also **modified `pubspec.lock`**, added `#include? "Pods/…"` lines to `ios/Flutter/*.xcconfig` and `macos/Flutter/*.xcconfig`, and created untracked `ios/Podfile` and `macos/Podfile`. That's standard Flutter tool behaviour, but these are working-tree changes. Revert with `git checkout -- analysis_options.yaml pubspec.lock ios/Flutter macos/Flutter && rm ios/Podfile macos/Podfile` if you don't want them.
- **Three files in `lib/` were modified by something other than this audit** at 00:49 (the first minute of the session, while a second `flutter pub get` was also running from your terminal or VS Code): `lib/features/auth/sign up/signup1.dart` (a real change to the date-of-birth `onConfirm` handler), `lib/features/tasks/providers/auth_provider.dart` and `lib/model/removal_request_model.dart` (trailing whitespace only). I didn't make or revert these. `flutter analyze` ran against the working tree *including* them.

### 1.5 Dependencies

**Unused (zero imports in `lib/`):** `bloc`, `flutter_bloc`, `equatable`, `hive`, `hive_flutter`, `get_storage`, `http`, `google_sign_in`, `riverpod_generator`, `build_runner`, `permission_handler`, `flutter_image_compress`, `flutter_switch`, `cupertino_icons`. `riverpod_annotation` is imported once ([todo_notifier.dart:5](lib/features/tasks/providers/todo_notifier.dart#L5)) without being used.

**Misplaced:** `build_runner` and `riverpod_generator` are listed under `dependencies` instead of `dev_dependencies`.

**Three icon packs** for one small app: `iconsax` (0.0.8, pre-1.0), `lucide_icons_flutter` and `material_design_icons_flutter`, on top of Material icons. Pick one.

**Pinned exactly:** `firebase_storage: 12.4.7`, with no caret, while the other Firebase packages use carets. This is a likely source of resolver conflicts.

**SDK constraint:** `sdk: ^3.5.4` (written for Flutter 3.24-era). Installed: Flutter 3.47.8 / Dart 3.13.7. The constraint allows it, and `pub get` resolved cleanly (§1.4a). The Dart side isn't a build blocker today.

**Firebase two majors behind** (§1.4a). It resolves and analyzes, but the old Firebase Android SDKs combined with a newer AGP is the most likely source of Gradle errors once the Android config is fixed. Recommendation: **don't** jump Firebase majors in ticket 1 unless the Gradle build forces it. Upgrade them as one deliberate step in ticket 2, where the data layer is rewritten anyway.

**Android toolchain** ([android/settings.gradle](android/settings.gradle), [android/build.gradle](android/build.gradle), [android/app/build.gradle](android/app/build.gradle)):
- AGP is declared **twice with different versions**: `8.1.3` in `settings.gradle` plugins, and `8.5.2` in the `build.gradle` buildscript classpath. Kotlin is `1.9.0`. The mix of the old buildscript style and the plugins DSL is a template-migration leftover.
- `compileSdk 35`, `targetSdk 34`, `minSdk 24`. Java/Kotlin target is 1.8.
- *Guess, needs checking:* Flutter 3.47 (Oct 2026) very likely warns about, or rejects, AGP 8.1.x and Kotlin 1.9 as below its supported minimum. The exact thresholds weren't checked because no Gradle build was run.
- Release `manifestPlaceholders applicationName: 'io.flutter.app.FlutterApplication'` refers to a v1-embedding class. *Guess:* it was removed from the engine and would break release builds at runtime.
- `resolutionStrategy.force 'androidx.core:core:1.15.0'` is a manual override, probably added to paper over a plugin conflict.

### 1.6 Build health (Android)

**No Gradle build was run.** `flutter build`/`flutter run` aren't on the allowed list for this session, and they write `android/local.properties`, the Gradle wrapper and `build/`. The findings below come from reading the config. Three blockers are certain from the files alone:

1. **`org.gradle.java.home=C:/Program Files/Java/jdk-17`** in [android/gradle.properties:5](android/gradle.properties#L5). On macOS Gradle stops immediately with "Java home supplied is invalid". The project was last built on Windows. JDK 17.0.12 *is* installed here; the path is just wrong.
2. **The release `signingConfigs` block throws `GradleException` when `key.properties` is absent** ([android/app/build.gradle:62-66](android/app/build.gradle#L62-L66)). This runs at *configuration* time, so it breaks `flutter run` debug builds too, not just release. `key.properties` is gitignored and not present.
3. **AGP declared at two versions** (8.1.3 vs 8.5.2). At best a warning, at worst a classpath conflict. Fix it either way.

Likely but unverified: AGP/Kotlin minimum-version errors on Flutter 3.47, and native-side incompatibilities from the two-majors-old Firebase plugins (see 1.5). The Dart side is fine: `flutter analyze` reports 0 errors.

**Verdict:** as committed, this app does **not** build on Android on this Mac (blockers 1 and 2 are certain). Once those are fixed it may build. That's unproven, and it's the first thing ticket 1 has to establish.

There's also **no `android/local.properties`, `gradlew` or `build/` on disk**, consistent with this project never having been built on this machine.

**Repo hygiene affecting builds:** **500 of 755 tracked files are `android/app/.cxx/` CMake output**, including a `CMakeCache.txt` with absolute paths from another machine. Every commit since `87cff14` modifies `configure_fingerprint.bin`. `.cxx/` isn't in `.gitignore`.

### 1.7 Tests

There's **no `test/` directory**, so there are zero tests. `flutter test` exits 1 with `Test directory "test" not found.` Nothing is tested: not the models' `fromMap`/`toMap` (where bugs D3 and D5 live), not the repositories, not the rules.

### 1.8 Half-finished work and abandoned direction

- **Git history:** 8 commits, all on `main`, with no branches. Messages are `'update'`, `updated`, `Updated`, `'updated'` and `updated main`, so the history is useless for tracing intent. The last two commits are huge: `87cff14` changed about 90 files, `ae80156` 27 files and +2419/−1314 lines.
- **Abandoned directions visible in history:**
  - Bloc auth (`lib/features/auth/bloc/auth_*.dart`, empty files, added then removed)
  - Separate admin/member task screens (`member_task_screen.dart` deleted, `admin_task_screen.dart` renamed to `task_screen.dart`)
  - `add_contributors.dart`, `add_todo.dart`, `logout.dart` and `me_page.dart` deleted, but the routes `addContributors`, `addTodo`, `logout`, `profilePicUpload`, `addTask`, `editTask` and `admintaskScreen` are still declared in [get.router.dart:15-35](lib/router/get.router.dart#L15-L35). `Get.toNamed(AppRouter.addContributors)` is still called from `add_members.dart:106,136` and `edit_task..dart:517`, and `Get.toNamed(AppRouter.addTodo)` from `edit_task..dart:459`. **Those buttons navigate to routes that don't exist.**
  - Onboarding/splash art deleted in `87cff14`, but `splashscreen.dart` still references the deleted `DarkModeDesk.png`/`LightModeDesk.png`. `constants.dart` still declares 8 more deleted assets. The splash route `/splash` is unreachable (the app uses `home:` instead).
- **Commented-out code:** `loadTasks` (task_notifier), group icon upload (add_group), profile image upload (auth_services:59-65), `ProfileModel` creation (profile_pic_upload), theme persistence, the `assignedTaskInfo` and `groupSettings` routes, and the old `loginUserWithEmailAndPassword`.
- **Defined but not wired:** removal requests work against Firestore, but the admin side shows uids, not names. Notifications are mock-only. "Assigned to me" is mock-only. Third-party sign-in buttons (Google/Facebook/X) have `onPressed: () {}` ([login.dart:240](lib/features/auth/login/login.dart#L240)). Group Details is a mock page.
- **TODOs:** only the two Flutter-template `TODO`s in `android/app/build.gradle`. The real unfinished work is in commented-out code and empty handlers, not in TODOs.

### 1.9 Severity-ranked findings

**Critical (app can't work without fixing it)**
1. Android build fails at configuration: Windows `org.gradle.java.home`, and signing throws without `key.properties` (§1.6).
2. Tasks are never loaded from Firestore. The core feature is write-only (D1).
3. Group lists come from three disconnected notifiers. Created and joined groups don't show up (§1.2).
4. Firestore rules and indexes are unknown and not version-controlled. The required composite indexes may be missing (§1.3).
5. `deleteAllGroups()` can wipe every user's data (D2).
6. Sign-up: Register crashes without a photo, isn't awaited, and "Skip" enters the app with no account (§1.4).
7. Task assignment and the members list are hardcoded fakes. "Group task management" doesn't exist beyond creating a task (§1.4).

**Major (will cause bugs or slow every change)**
1. GetX + Riverpod + unused Bloc. Controllers `Get.put` inside `build()`.
2. Global `todoNotifierProvider` leaks todos between tasks. Edit overwrites todos, priority and groupId (D4).
3. `createdAt` overwritten on every update (D3). Unsafe `Timestamp` casts (D5).
4. Errors swallowed in repositories and AuthServices. Fake success snackbars.
5. Login/logout navigation fights the auth gate (stacked Navbars).
6. No real-time updates (no streams). Shared group state is never fresh.
7. God widgets of 750–1150 lines, with overlays used as dialogs.
8. Routes to deleted screens are still navigated to (`addContributors`, `addTodo`).
9. 500 tracked `.cxx` build files. Firebase config committed. No `.gitignore` coverage.
10. No tests at all.
11. Join-by-code requires world-listable `groups` (security design flaw).

**Minor**
- 14 unused packages, 3 icon packs, exact-pinned `firebase_storage`, build tools in `dependencies`.
- Misspelled or odd filenames (`notitfication.dart`, `edit_task..dart`, spaces in paths), stray `-p/` folder, empty files.
- Typo `'appoved'`, `membersCount` drift, `"chaacters"`, `"descritption"`, `"prioity"`.
- 50 `print`s, 303 deprecated `withOpacity`, deprecated `Color.value`.
- Theme not persisted. "Good morning!" at any hour.
- Missing assets referenced by `constants.dart`/splash.
- Five desktop/web platform folders that will never be used.

---

## Phase 2 — What the app is (from the code only)

**Who it's for:** small teams, study groups or friend circles (the hardcoded names suggest a Nigerian student or dev-community context, *a guess*) who want to share task lists inside a group.

**Intended core flows:**
1. Onboarding carousel → sign up (name, email, DOB, gender, password → optional photo) → log in.
2. Create a group (name, description, colour, private/public, icon) → get a shareable code like `123 - 45 - AB` ([helpers.dart:96-117](lib/utils/helpers.dart#L96-L117)).
3. Others join by entering the code → preview card → "Join Group".
4. Inside a group: create tasks with title, description, colour, priority, start/end date, a todo checklist and assignees. Tick off todos to see progress. Mark a task done.
5. Home dashboard: greeting, deadlines, "your groups" with assigned tasks, search.
6. Leaving a group needs admin approval (member files a removal request; admin approves on a requests page).
7. Account: profile, settings (theme, notifications), security (password), logout.

**What works end to end** (assuming the Firebase rules and indexes allow it, which I couldn't verify):
- Email/password sign-up (only with a photo selected) and login. It creates the `users/{uid}` doc.
- Create group → appears in Firestore. It appears in "My groups" only after that tab is rebuilt.
- Join by code → member added in Firestore (transaction, `arrayUnion`).
- Request removal, withdraw request, admin approves → uid removed from `members[]`.
- Create task → document written to `groups/{id}/tasks`. Visible in that session only.
- Rename a group or change its colour → written to Firestore (UI may not reflect it).
- Logout (with the navigation glitch). Theme switch (not persisted).

**Partial or fake:** task list after restart (broken, D1), todo completion (held in a widget-local `Set`, [assigned_task_info.dart:64](lib/features/home/views/assigned_task_info.dart#L64), lost on exit; `TodoModel` has no `done` field), "Done" on a task (writes `completed: true`, but nothing reads it back), assignees (fake), members list (fake), home dashboard (fake), "Assigned to me" (fake), notifications (fake), profile edit (fake save), profile photo (upload commented out), group icon (upload commented out), group details (fake), security/password (empty handler), social sign-in (empty), delete-all buttons (no-op or dangerous).

**Where the code contradicts itself:**
- **Firestore schema, three versions.** `-p/docs/firestore _flow.md` describes (a) a top-level `tasks` collection with `groupId`, *and* (b) `groups/{id}/members/{uid}` subdocs with `role`. The code uses (c) `groups/{id}/tasks` subcollection plus `members[]`/`admins[]` arrays. `generateTaskId()` still makes IDs from a top-level `collection('tasks')` ([task_repository.dart:8](lib/features/tasks/data/repositories/task_repository.dart#L8)) while writing to the subcollection.
- **User identity, four representations:** `AuthUser {uid}` ([model/user.dart](lib/model/user.dart)), Firebase `User` in `authProvider`, `ProfileModel` (with `File? profilePhoto`, DOB, gender; in-memory only, its only writer is commented out), and the `users/{uid}` Firestore doc with `firstname` (lowercase n) and `lastName` (camel case). None of them is read back to show a name; the home greeting uses `FirebaseAuth.currentUser.displayName`.
- **Group roles:** `GroupRole {admin, member, guest}` exists, but `admins` is `List<dynamic>` while `members` is `List<String>` in the same model ([group_model.dart:8-9](lib/model/group_model.dart#L8-L9)). `getUserRole` is duplicated three times. The creator is both admin and member, so their groups appear in both the "Joined" and "My groups" tabs.
- **Member count:** `membersCount` (stored integer) vs `members.length` (array), maintained inconsistently.
- **Todo counts:** `TaskModel.todoCount` is stored separately from `todoList.length`. Completion counts live in a third place (`TodoNotifier.completedTodos`, a global `Set`) *and* a fourth (the local `Set` in `assigned_task_info`).
- **Sign-up:** two complete sign-up implementations (`signup1`+`profile_pic_upload` vs `signup_page_2`) with different fields and different persistence.
- **"Leaving" a group:** members can't leave, they can only *request* removal. Yet the admin card's "Delete" label and the "Are you sure you want to leave" text share one overlay ([group_settings.dart:114-218](lib/features/group/group_settings.dart#L114-L218)).
- **Private vs public groups:** `isPrivate` is stored but affects nothing. Every group is joinable by code, and the preview hardcodes `isPrivate: true` ([member_space.dart:123](lib/features/group/member_space.dart#L123)).

---

## Phase 3 — Refurbished idea

### Value proposition
**"A shared checklist for small groups: create a group, share a code, and everyone sees who's doing what and what's done, live."**

### Must-have (core) features
1. **Auth:** email/password sign-up (display name, email, password), login, logout, password reset email. Errors shown in plain language.
2. **Groups:** create (name, description, colour), see my groups in **one** list (role badge: owner/member), join by code, leave (immediately), owner can rename, recolour, regenerate the code, remove a member, and delete the group (with its tasks).
3. **Group tasks:** create, edit and delete tasks with title, optional description, due date, priority (Low/Med/High), checklist items with a persisted `done` flag, and **assignees chosen from real group members** (names from `users/{uid}`). Mark complete. Real-time updates across devices via Firestore streams.
4. **Home = "My tasks":** tasks assigned to me across all my groups, grouped by Overdue / Today / Upcoming, with a done filter. Real counts, no mock data.
5. **Settings:** theme (persisted), sign out. That's all.

### Cut or defer (with reasons)

| Feature | Decision | Reason |
|---|---|---|
| Removal-request approval flow | **Cut.** Members leave directly; owner can remove members | Adds a subcollection, two screens, a notifier and an index for an edge case. Groups of friends don't need gatekeeping to *leave*. |
| Notifications page / push (FCM) | **Defer** | Currently 100% mock. Real push needs FCM, Cloud Functions (Blaze billing plan) and token management, which is a project of its own. |
| Profile photos and group icons (Firebase Storage) | **Defer.** Use coloured initials avatars | Both uploads are already commented out. Storage adds rules, permissions, image compression and cost. Initials look fine. |
| DOB, gender, country, phone at sign-up | **Cut** | Collected and never used. More friction, privacy liability, no feature depends on them. |
| Social sign-in (Google/Facebook/X) | **Defer** | Buttons are empty. Google needs SHA-1 setup; Facebook/X need developer apps. Email works. |
| Private/public groups | **Cut** | The flag does nothing. With code-based joining, every group is effectively "invite by code". |
| Multiple admins / role management | **Cut to single owner** | The `admins[]` array plus role checks are copy-pasted three times. One `ownerId` is simpler, and rules are easy to write. |
| Task start date, task colour | **Cut start date; keep colour optional, or inherit the group colour** | Due date is what matters. Fewer fields, smaller forms. |
| Search on home | **Defer** | Nice-to-have. A filtered "My tasks" list covers it. |
| Onboarding carousel | **Keep as is** (it exists and works) | Zero cost to keep. Just fix the missing-asset references. |
| Splash screen, Group Details page, "Assigned to me" mock page, `signup_page_2` | **Delete** | Unreachable or fake. |
| Desktop/web platform folders | **Delete** (`linux/`, `macos/`, `windows/`, `web/`); keep `ios/` dormant | Goal is Android. Less noise. |
| Offline-first editing | **Accept Firestore's default cache. Don't `await` writes in the UI** | Proper offline sync is out of scope. Fire-and-forget writes plus streams give reasonable offline behaviour for free. |

### Target architecture

**State management:** **Riverpod only** (classic `Notifier`/`StreamProvider`, no codegen to keep the build simple). **Keep GetX for navigation only** (`Get.to`/`Get.back`/`Get.offAll`, `GetMaterialApp`), because ripping it out of 31 files is pure churn with no user-visible gain. Remove both `GetxController`s (replace with `StateProvider`/local state). The rule from now on: no `Get.put`, no `Obx`, no GetX state.

**Folder structure (target):**
```
lib/
  main.dart, app.dart
  core/            theme/, constants.dart, utils/ (date formatting via intl, initials, snackbar), widgets/ (shared buttons, text fields, avatar, palette)
  data/
    models/        app_user.dart, group.dart, task.dart (Task + ChecklistItem)
    repositories/  auth_repository.dart, user_repository.dart, group_repository.dart, task_repository.dart
    providers.dart repository providers + stream providers (authState, currentUser, myGroups, groupTasks(groupId), myTasks, groupMembers(groupId))
  features/
    auth/          onboarding/, login, signup, reset_password
    groups/        groups_list, create_group, join_group, group_detail (tasks tab + members tab), group_settings (owner)
    tasks/         task_form (create/edit), task_detail (checklist)
    home/          my_tasks
    settings/      settings
  router.dart      GetX route table (only real routes)
firestore.rules, firestore.indexes.json, firebase.json (with firestore section)
test/              model round-trip tests + rules tests (emulator) if time allows
```

**Data layer (Firestore):**
```
users/{uid}                      { displayName, email, createdAt }
groups/{groupId}                 { name, description, color(int), code, ownerId, memberIds[], createdAt, updatedAt }
groupCodes/{code}                { groupId }              ← get-only lookup; groups never listable by strangers
groups/{groupId}/tasks/{taskId}  { groupId, title, description, priority, dueDate, assigneeIds[], createdBy,
                                   completed, completedAt, createdAt, updatedAt, checklist: [{id, title, done}] }
```
- Every read is a `snapshots()` stream exposed through a `StreamProvider`. Screens watch providers and never call repositories in `initState`.
- "My tasks" = `collectionGroup('tasks').where('assigneeIds', arrayContains: uid)` plus a collection-group index and a matching rule.
- Models: null-safe `fromMap` (`Timestamp?`, defaults). `toMap()` for create sets `createdAt`; `toUpdateMap()` never touches `createdAt`.
- Repositories throw typed exceptions and **don't catch-and-print**. The UI shows errors once, via a shared helper.
- Rules: users read/write own `users` doc and read users who share a group with them (or, simpler, any signed-in user can read `users`; *decision in Phase 5*). Group read only if `request.auth.uid in resource.data.memberIds`. Group update by owner, *or* a self-only join/leave diff of `memberIds`. Tasks read/write only if a member of the parent group (`get()` on the parent). `groupCodes` get-only for signed-in users, written only when creating a group.

**Keep / rewrite / delete:**

| Keep (mostly as is) | Rewrite | Delete |
|---|---|---|
| `theme/` (`appcolors.dart`, `theme.dart`, appbar theme), fonts, assets that exist | `group_model.dart`, `task_model.dart` → new models | `bloc`, `hive`, `get_storage`, `http`, `google_sign_in` and the other 9 unused deps |
| `widget/custom_button.dart`, `textformfield.dart`, `textbutton.dart`, `priority_badge.dart`, `todo_tile.dart`, `status_count_tile.dart`, `deadline_container.dart`, `time_left_container.dart`, `horizontal_date_picker.dart`, `customdropdown.dart` (reuse inside new screens, fix props as needed) | `group_repository.dart`, `task_repository.dart`, `auth_services.dart` → stream-based repositories | `provider/admin_group_notifier.dart`, `member_group_notifier.dart`, `group_notifier.dart`, `removal_request_notifier.dart`, `profile_notifier.dart`, `todo_notifier.dart`, `task_notifier.dart` (replaced by stream providers + a form-local state) |
| Onboarding (`onboarding.dart`, `onboarding_page.dart`), with the controller moved off GetX | `login.dart`, `signup1.dart` (strip DOB/gender, call the repository, rely on the auth gate) | `removal_request.dart`, `model/removal_request_model.dart`, `notification/`, `notification_card.dart`, `notification_container.dart` |
| `helpers.dart`: `AppSnackbar`, `getInitials`, `generateGroupCode` (fix format) | `group_card.dart` → split into small `GroupTile` + dialogs using `showDialog` | `splashscreen.dart`, `group_details.dart`, `assignedtomepage.dart`, `signup_page_2.dart`, `profile_pic_upload.dart`, `add_members.dart`, `view_members.dart` (replaced by members tab), `task_info.dart` (empty), `model/user.dart`, `model/profile_model.dart`, `enums/join_group-result.dart` (or keep), `enums/group_role.dart` |
| `navbar.dart` shell (convert index to local state) | `group_settings.dart` (1146 → owner settings, ~250 lines) | `-p/`, `docs/mvp_audit.md`, `android/app/.cxx/` from git, `linux/ macos/ windows/ web/` |
| `account.dart`/`settings.dart` layout pieces | `add_task.dart` + `edit_task..dart` → one `task_form.dart` | Commented-out code throughout |
| | `homescreen.dart` → real "My tasks" | |
| | `assigned_task_info.dart` → `task_detail.dart` with persisted checklist | |
| | `add_group.dart` (drop icon/privacy, overlays → standard widgets) | |

Rough salvage estimate: about 30–40% of current lines survive (theme, widgets, onboarding, form layouts). The data layer and the big group screens are rewritten.

### Weaknesses of this direction
- **It's a crowded category.** Google Tasks, Todoist shared projects, Microsoft To Do shared lists, WhatsApp-native list bots and Notion all do "shared checklist". This version has no differentiator beyond simplicity and your own design. That's fine for a portfolio or a group of friends, but weak as a product.
- **Joining by code with client-side rules is only "security through unguessable IDs".** Anyone who obtains a group ID (or a code, via `groupCodes`) can add themselves. There's no approval, rate limit or code expiry without Cloud Functions, which need the Blaze billing plan.
- **No push notifications means no "you were assigned a task" ping.** That's the single most useful thing for a group task app, and it's deferred. Users have to open the app to notice anything.
- **Single owner:** if the owner deletes their account or leaves, the group is orphaned. There's no ownership transfer in scope.
- **Keeping GetX for navigation keeps a second paradigm in the codebase.** It's contained, but a future contributor will see GetX and use its state features again unless a lint or convention stops them.
- **Collection-group "My tasks" plus the rule's `get()` on the parent group** costs an extra document read per evaluation (billed reads). It's negligible at this scale but not free.
- **Reusing widgets means reusing their hardcoded ScreenUtil sizing and `dark ? x : y` colour branching** instead of theme-driven styles. The UI stays visually inconsistent in places unless you spend time on it, which this plan doesn't budget.
- **No migration:** the schema changes (e.g. `members` → `memberIds`, `todoList` → `checklist`, new `groupCodes`). Existing Firestore data won't load. The plan assumes you wipe test data (Phase 5 decision).

---

## Phase 4 — Plan (4 tickets)

**Definition of done:** the refurbished app builds cleanly (`flutter analyze` with 0 errors, `flutter build apk --debug` succeeds), runs stably on a real Android device, and every must-have feature from Phase 3 works end to end with two accounts on two devices.

---

### Ticket 1: Build fix, cleanup and Firebase baseline

**Goal:** the app builds and launches on a real Android device from a clean checkout on this Mac. Dead code, dead deps and tracked build output are gone. Firestore rules and indexes live in the repo.

**Scope:** `android/gradle.properties`, `android/app/build.gradle`, `android/build.gradle`, `android/settings.gradle`, `pubspec.yaml`, `.gitignore`, `firebase.json`, new `firestore.rules`, new `firestore.indexes.json`, `lib/router/get.router.dart`, `lib/utils/constants.dart`, deletions listed in Phase 3, `-p/`, `docs/mvp_audit.md`, `linux/ macos/ windows/ web/`.

**Tasks:**
1. Create branch `refurb/ticket-1` from `main`.
2. Remove `org.gradle.java.home` from `android/gradle.properties`.
3. Make release signing conditional: only define and use `signingConfigs.release` when `key.properties` exists, otherwise fall back to debug signing. Remove the `io.flutter.app.FlutterApplication` placeholder.
4. Align AGP, Gradle and Kotlin to what Flutter 3.47 supports. Use one declaration style (plugins DSL in `settings.gradle`) and drop the `buildscript` classpath block. Remove the `androidx.core` force unless it's still needed. Set Java/Kotlin target to 17.
5. Remove unused packages (the 14 listed in §1.5), move nothing else yet. Run `flutter pub get` and fix any resolution conflicts, including `firebase_storage` pinning (remove it entirely if Storage is cut).
6. Delete the dead screens and files listed in Phase 3's Delete column that have **no remaining importers**, and fix routes: remove declarations for deleted screens and every `Get.toNamed` to a non-existent route. Remove constants for missing assets.
7. Add `android/app/.cxx/`, `**/.cxx/` and `-p/` to `.gitignore`. Run `git rm -r --cached android/app/.cxx`.
8. Add `firestore.rules` (the Phase 3 rules, written against the *new* schema, deployed in ticket 2) and a `firestore` section in `firebase.json`. Add `firestore.indexes.json` with the collection-group index for `tasks.assigneeIds`.
9. Remove `GroupRepository.deleteAllGroups` and `GroupNotifier.deleteAllGroups` now (safety).
10. Run `flutter analyze` and fix all **errors** (warnings may remain). Run `flutter build apk --debug`, then `flutter run` on the device.
11. Add `test/smoke_test.dart` (a trivial widget test, or a model test) so `flutter test` runs green.

**Acceptance criteria (you can check):**
- `flutter analyze` shows 0 errors.
- `flutter build apk --debug` succeeds on this Mac with no `key.properties` present.
- The app launches on your phone, shows onboarding, and you can log in with an existing account.
- `git ls-files | grep -c .cxx` prints `0`.
- `flutter test` passes.
- `grep -rn "deleteAllGroups" lib` returns nothing.

**Dependencies:** Phase 5 Blocking items.

**Risks:** AGP/Kotlin bumps can cascade into plugin incompatibilities (e.g. `flutter_datetime_picker_plus`, `iconsax`). Budget time to swap a dead package for a maintained one or a Material built-in. Deleting dead code may surface hidden imports. Do the deletions in small steps with analyze after each.

---

### Ticket 2: Data layer, auth flow and security rules

**Goal:** one correct, stream-based data layer (models, repositories, providers) and a working auth flow, with rules deployed. Existing screens compile against the new layer, even if some are temporarily simplified.

**Scope:** new `lib/data/` (models, repositories, `providers.dart`), `lib/app.dart`, `lib/features/auth/login/login.dart`, `lib/features/auth/sign up/signup1.dart` → `lib/features/auth/signup.dart`, new `reset_password.dart`, `lib/features/auth/profile/account.dart` (logout), `lib/provider/theme_notifier.dart`, `firestore.rules`, `test/`. Delete the old `provider/*_group_notifier.dart`, `task_notifier.dart`, `todo_notifier.dart`, `auth_provider.dart`, `services/auth_services.dart` and old models once replaced.

**Tasks:**
1. Write models `AppUser`, `Group`, `Task`, `ChecklistItem` with null-safe `fromMap`, `toCreateMap`, `toUpdateMap` and `copyWith`. Store dates as `Timestamp`, colours as `int` (`toARGB32()`).
2. Write repositories: `AuthRepository` (sign up, which creates `users/{uid}`; sign in; sign out; reset; exceptions mapped to friendly messages), `UserRepository` (`watchUsers(ids)`), `GroupRepository` (`watchMyGroups(uid)`, `create`, which writes the group + `groupCodes/{code}` in a batch; `findByCode`, `join`, `leave`, `removeMember`, `rename`, `recolor`, `regenerateCode`, `delete`, which batch-deletes the tasks and code doc), and `TaskRepository` (`watchGroupTasks`, `watchMyTasks` via collection group, `create`, `update`, `toggleChecklistItem`, `setCompleted`, `delete`). No catch-and-print.
3. `providers.dart`: `authStateProvider` (StreamProvider), `currentUidProvider`, `myGroupsProvider`, `groupProvider(id)`, `groupTasksProvider(id)`, `myTasksProvider`, `groupMembersProvider(id)`.
4. Auth gate in `app.dart` watches `authStateProvider`. Login, sign-up and logout **don't navigate**; the gate swaps the screen. Use `Get.offAll` only where a stack reset is needed. Strip DOB/gender/photo from sign-up. Add "Forgot password". Persist the theme (`loadTheme` on start).
5. Finish and **deploy** `firestore.rules` and `firestore.indexes.json` (`firebase deploy --only firestore`, *or* paste them in the console if you don't want the CLI).
6. Temporarily point existing group and task screens at the new providers so the app compiles. Where that's too costly, stub the screen with "Coming in ticket 3/4" rather than leaving broken code.
7. Tests: model round-trip tests (`toCreateMap` → `fromMap`), including a missing/null timestamp.

**Acceptance criteria:**
- Sign up a new account. A `users/{uid}` doc with `displayName` appears in the console. You land on Home without pressing anything else.
- Kill and relaunch the app: you stay signed in.
- Wrong password shows a readable error (not "Login Failed").
- Logout returns to Login, and Back does **not** return to the app.
- Password reset email arrives.
- Theme choice survives a relaunch.
- In the console Rules Playground, an unauthenticated read of `groups/x` is **denied**.
- `flutter test` passes. `flutter analyze` shows 0 errors.

**Dependencies:** Ticket 1. Phase 5: Firebase console access, rules decision, data-wipe decision.

**Risks:** the largest-scope ticket. Rules and collection-group queries are easy to get subtly wrong (a "missing or insufficient permissions" error on the "My tasks" query is the classic one). If the session runs long, cut task 6 to "stub the screens" and move the wiring entirely into tickets 3 and 4.

---

### Ticket 3: Groups feature end to end

**Goal:** create, list, join, leave, members and owner settings all work, live, across two devices.

**Scope:** `lib/features/groups/` (new `groups_list.dart`, `create_group.dart`, `join_group.dart`, `group_detail.dart` with Tasks/Members tabs, `group_settings.dart`), reusing `widget/` components. Delete `features/group/admin_page.dart`, `member_space.dart`, `group_card.dart`, `group_settings.dart` (old), `groups_page.dart`, `add_group.dart` (after porting its layout), `view_members.dart`, `add_members.dart`. Touch `navbar.dart` and the router.

**Tasks:**
1. `groups_list.dart`: one list from `myGroupsProvider` with an owner/member badge, empty state, a "Create" action and a "Join with code" action. Replace the GetX `NavbarController` with local state.
2. `create_group.dart`: port the layout from `add_group.dart` (name and description counters, colour grid) with a **default colour**, and no icon or privacy options. On create, show the code in a dialog with a copy button.
3. `join_group.dart`: enter the code, preview the group (name, description, member count = `memberIds.length`), join. Handle not-found, already-a-member and errors.
4. `group_detail.dart`: header (name, colour, code with copy). Members tab with real names from `groupMembersProvider`, initials avatars, and "Remove" for the owner. Tasks tab shows a placeholder list from `groupTasksProvider` (the full UI comes in ticket 4).
5. `group_settings.dart` (owner only): rename, recolour, regenerate code, delete group (confirmation via `showDialog`). Non-owners get "Leave group".
6. Replace every `OverlayEntry` dialog in these screens with `showDialog`/`showModalBottomSheet`.

**Acceptance criteria (two accounts, two devices or a device plus an emulator):**
- A creates a group and it appears instantly in A's list. The code is shown and copyable.
- B joins with the code. B sees the group, and A's member list shows B's **real name** within a few seconds, without A refreshing.
- A renames and recolours: B sees the change live.
- B leaves: B's list drops the group and A's member list drops B.
- A removes B (after B rejoins): same result.
- A deletes the group: it disappears for everyone, and its tasks are gone in the console.
- Entering a wrong code shows "No group with that code".
- B can't see the settings or delete options.

**Dependencies:** Ticket 2.

**Risks:** porting layouts out of 1100-line widgets is slow. Resist porting the overlays and animations; use standard dialogs. The rule for "self-only join diff" on `memberIds` is fiddly, so test it in the Rules Playground before blaming the UI.

---

### Ticket 4: Tasks and "My tasks" end to end

**Goal:** group tasks with real assignees and persisted checklists, plus a real Home of tasks assigned to me, all live.

**Scope:** `lib/features/tasks/` (new `task_form.dart` replacing `add_task.dart` and `edit_task..dart`, new `task_detail.dart` replacing `assigned_task_info.dart`), `widget/task_card.dart`, `widget/todo_tile.dart`, `widget/priority_badge.dart`, `lib/features/home/` (`my_tasks.dart` replacing `homescreen.dart` and `widgets/assigned_tasks.dart`), group detail's Tasks tab. Delete `all_tasks.dart`, `task_screen.dart`, `assignedtomepage.dart` and the old files.

**Tasks:**
1. `task_form.dart` (create and edit in one form, local form state, **no global providers**): title, description, due date, priority (default Medium), checklist add/remove/reorder-free, and an assignee multi-select from `groupMembersProvider`. Validate inline. Edit only writes changed fields and never `createdAt`.
2. `task_detail.dart`: checklist with toggles that persist instantly (`toggleChecklistItem`), progress bar, "Mark complete"/"Reopen", edit and delete (creator or owner only, enforced in the UI and in the rules).
3. Group detail Tasks tab: live list from `groupTasksProvider`, sorted by due date, with a completed section collapsed. Update `TaskCard` props to take a `Task` model.
4. `my_tasks.dart` (Home): `myTasksProvider` grouped into Overdue / Today / Upcoming / Done. The greeting depends on the time of day. Counts are real. Tapping a task opens `task_detail`.
5. Remove the remaining mock data, `print`s and commented-out code in the touched files. Run `flutter analyze` and fix all errors and the warnings in touched files.
6. Final stability pass on the real device: airplane mode toggle while viewing and ticking a checklist, rotate, background/foreground, and fast double-taps on buttons.

**Acceptance criteria (two accounts):**
- A creates a task in a group, assigns B, adds 3 checklist items. B's Home shows it under the right date bucket within seconds.
- B ticks 2 items: A sees 2/3 progress live. Relaunch both apps and the progress is still 2/3.
- B marks it complete: it moves to Done for both.
- A edits the title and due date: the creation date in the console is unchanged, and priority and assignees are preserved.
- A deletes it: it disappears for both.
- Creating a task with an empty title shows an inline error. No crashes during the step-6 checklist.
- `flutter build apk --debug` succeeds and `flutter analyze` shows 0 errors.

**Dependencies:** Ticket 3 (needs groups, members and the detail screen).

**Risks:** the collection-group query plus rules (see ticket 2). Date bucketing bugs around time zones (store due dates as a date at local midnight, and say so in a comment). The `flutter_datetime_picker_plus` package may need replacing with Material `showDatePicker` if it broke in ticket 1.

---

### Feasibility verdict

**4 tickets is realistic, but only because Phase 3 cuts hard.** It's tight, not comfortable.

Why it fits:
- The deletion list is large, which shrinks the surface.
- Firebase does the backend work: no server code.
- The UI kit (theme, buttons, fields, tiles) is reusable.
- Each ticket is one vertical slice that ends in a runnable app.

Where it can break:
- **Ticket 2 is the heaviest.** Models, four repositories, rules, the auth flow and re-pointing old screens all land in one session. If it overruns, split it into 2a (data layer + rules) and 2b (auth flow + theme). That gives five tickets.
- **Ticket 1 depends on how bad the AGP/Kotlin/package upgrade cascade is.** That can't be known without running a Gradle build, which this audit didn't do.

The two options if 4 doesn't hold:
- **(a) Full refurbished scope plus the features cut above** (removal approvals, photos and group icons via Storage, push notifications via FCM + Cloud Functions, social sign-in, search): **honestly 7–8 tickets.** FCM + Functions alone is 1–2, and Storage photos is 1.
- **(b) To guarantee 4 with slack**, also cut: password reset (use the console if anyone forgets), owner "remove member" and "regenerate code", and multi-assignee (use a single `assigneeId`). That makes tickets 2 and 3 noticeably smaller.

Don't try to fit (a) into 4 tickets.

---

## Phase 5 — What you must do before handing off

In order:

| # | Item | Status |
|---|---|---|
| 1 | **Confirm you have Owner/Editor access** to the Firebase project named in `firebase.json` (Firebase console → Project settings → Users and permissions). Without it nobody can check rules, indexes or data. | **Blocking** |
| 2 | **Check the current Firestore rules** (Firestore → Rules). Tell the agent whether they're test-mode (`allow read, write: if request.time < …`), expired, or custom. Copy them somewhere so they're not lost. | **Blocking** |
| 3 | **Look at the current Firestore data** and decide: is any of it real user data you must keep? *Recommended answer: no. Wipe `groups`, `users` and subcollections after ticket 2 lands, because the schema changes.* | **Blocking** (decide now; wipe needed by ticket 2) |
| 4 | **Check Firestore → Indexes** for existing composite indexes, so you know whether the old queries ever worked. | Needed by ticket 1 (informational) |
| 5 | **Confirm Email/Password is enabled** in Authentication → Sign-in method. Leave Google/Facebook disabled. | Needed by ticket 2 |
| 6 | **Decide how rules get deployed.** *Recommended: install the Firebase CLI (`npm i -g firebase-tools`), run `firebase login` yourself (interactive), and let the agent run `firebase deploy --only firestore`.* Alternative: the agent writes the files and you paste them into the console. | Needed by ticket 2 |
| 7 | **Firebase config files:** `android/app/google-services.json` and `lib/firebase_options.dart` are present and tracked. Nothing to fetch. *Decision: keep them tracked (simplest, normal for Firebase client apps) **or** remove them from git and regenerate with `flutterfire configure`. Recommended: keep them tracked, but in Google Cloud console → APIs & Services → Credentials, restrict the Android API key to package `dev.davidokoeror.productivdesk` plus your SHA-1.* If the GitHub repo is public, the rules in ticket 2 matter even more. | Needed by ticket 2 |
| 8 | **Toolchain:** keep Flutter **3.47.8 stable** (installed) and JDK 17 (installed). Install or update the **Android SDK** via Android Studio (Platform 35 + Build-Tools, command-line tools), then run `flutter doctor --android-licenses` and `flutter doctor` yourself and fix any red items. I didn't run `flutter doctor` (not on the allowed list). | **Blocking** |
| 9 | **Devices:** one real Android phone with USB debugging enabled (Settings → About → tap Build number 7× → Developer options → USB debugging), plus **a second test identity**: a second phone, or an Android emulator (Android Studio → Device Manager, API 34+). Tickets 3 and 4 can't be accepted without two accounts at once. | Device: **Blocking**; second device/emulator: Needed by ticket 3 |
| 10 | **Two test accounts** (two email addresses you control) to sign up with during testing. | Needed by ticket 3 |
| 11 | **Product decisions** (answer these, or accept the recommendations): see the list below. | Needed by ticket 2 |
| 12 | **Git hygiene:** commit or stash anything local, then `git checkout -b refurb` from `main` and work in per-ticket branches off it. Before ticket 1, agree the `.gitignore` additions: `android/app/.cxx/`, `**/.cxx/`, `-p/`, `android/local.properties` (already covered by `android/.gitignore`), `*.keystore`/`*.jks`/`key.properties` (already covered), `.env*`, `coverage/`. Tracked `.cxx` files are removed in ticket 1 with `git rm --cached`. | **Blocking** (branch); `.gitignore` needed by ticket 1 |
| 13 | **Release keystore:** not needed for the definition of done (debug builds run on a device). If you have an existing keystore from an earlier `key.properties`, back it up somewhere safe *outside* the repo. Losing it matters only if you ever publish. | Not needed |

**Product decisions (with recommended answers):**

1. **Can members leave a group freely, or does the owner have to approve?** *Recommended: leave freely. The approval flow is cut.*
2. **One owner, or multiple admins?** *Recommended: one owner (`ownerId`). No ownership transfer for now; deleting the group is the owner's exit.*
3. **Can any group member create, edit and delete tasks, or only the owner?** *Recommended: any member can create. Edit/delete by the task creator or the group owner. Any assignee can tick checklist items and mark complete.*
4. **One assignee or several per task?** *Recommended: several (`assigneeIds[]`). Drop to one only if you take option (b).*
5. **Who can read a user's display name?** *Recommended: any signed-in user can read `users/{uid}` (it holds only `displayName` and `email`). If you don't want emails readable, split into `users/{uid}` (private: email) and `profiles/{uid}` (public: displayName).* I'd go with the simple version and keep email out of the readable doc.
6. **Keep the existing Firestore data?** *Recommended: no (see item 3).*
7. **Keep task colour?** *Recommended: tasks inherit the group colour. Drop the per-task colour picker.*
8. **Is the target Android only for now?** *Recommended: yes. Delete `linux/`, `macos/`, `windows/` and `web/`. Leave `ios/` in place but untested.*
