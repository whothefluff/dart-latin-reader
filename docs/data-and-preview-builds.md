# Data & builds

**Contributors** (working from a fork) need no keys or secrets. Local builds work out of the box. Anything marked **Owner** is for the repo owner, and you can skip it.

## The basics

The app reads everything (texts, dictionary, frequencies) from one database file, `data.db`. That file is made from the CSVs in `assets/preprocessed_data/`.

Who generates it depends on the build:

| Build | Who creates `data.db` | When |
| --- | --- | --- |
| Local build (`flutter run` / `flutter build`) | The app itself, from the CSVs | First launch (slow) |
| Build from GitHub | GitHub. It ships inside the app **instead** of the CSVs | During the build. Fast launch |

## Changing CSV files

1. Edit the CSV.
2. Increase the number in `data_version.txt` by 1.
3. Commit and open a PR. GitHub rebuilds the database. Can fail from DB constraints.

Step 2 is for local builds. Those apps already have a `data.db` from an earlier launch. On every launch they compare `data_version.txt` with the number stored inside `data.db`, and only read the CSVs again when the file's number is higher. Skip the bump and they keep showing the old data.

Builds from GitHub don't need it: they get a new `data.db` whenever the data changes.

A new work changes `tool/core_editions.txt` too, which has the CTS URN of each work's edition.
The database build fails without it.
No work can leave that list, and GitHub's database job checks it with `tool/core_works_test.dart`.
Why: the app has no other source of that work for a user's library after a change of the import.
Another edition of a work can take the place of the earlier one.
The first pull request with one also has to put the earlier edition's id into the bundle's `EditionIds`,
before the new edition's own.
Why: the reading places of a work are under its first id there, and builds from before that table recorded no id.
The check reads the whole history, so a work withdrawn within its pull request has to leave the branch's commits too.

If the producer changed the columns of its CSV files, or how it combines several works, also update the test files in `test/fixtures/two_works_by_one_author/`. Its README explains how. New data alone, such as a new work, doesn't need it.

## Changing DB schema

Local builds refill data but never change the tables in an existing `data.db`. Delete it once and the next launch makes a new one:

- **Android:** Settings → Apps → latin_reader → Storage → **Clear cache**.
- **Windows:** delete `%LOCALAPPDATA%\com.magnetys\latin_reader\data.db`.
- **Linux:** delete `~/.cache/com.magnetys.latin_reader/data.db`.
- **macOS:** delete `~/Library/Containers/com.magnetys.latinReader/Data/Library/Caches/com.magnetys.latinReader/data.db`.

Your settings and your reading places live elsewhere, so they survive the deletion.
Builds from GitHub need nothing:
they compare their schema with the library's at each launch (see [Updating](#updating)).

## Changing the population code

The code that fills the tables is in the `db_util.dart` of each branch under `lib/src/component/`.
When the same CSVs give other rows after your change, add 1 to a version in `lib/src/external/population_version.dart`:

- **`importVersion`** for the rows of the texts, the morphology and the dictionary.
- **`derivationVersion`** for all others, such as those of the frequency and concordance tables.

Without it an installed library keeps its old rows, since its schema is still the same.

`population_version_test.dart` has a digest for each of the two,
and fails at each change of a statement, of a view behind it or of a value that goes into the tables.
Raise the version if the rows change, and put the new digest into the test in any case.
A comment or the layout changes nothing there.
Its files have a value in every column of the CSVs, and a second test checks that.
Give a new kind of row an example there too.

## Navigation golden tests

The **Checks** job compares the three navigation layouts with the PNGs in
`test/src/ui/widget/goldens/adaptive_navigation/`.
Each PNG has one hovered destination and one selected destination.
The tests load no fonts, so Flutter's test font draws every label and icon as a square.
`flutter test test/src/ui/widget/custom_adaptive_scaffold_golden_test.dart` runs the same comparison on any host.

After a mismatch, the `navigation-golden-failures-<run number>` artifact has the reference, the new image
and the differences.
For an intentional change, run the same command with `--update-goldens`, and review the changed PNGs before the commit.

## Integration tests

`integration_test/app_test.dart` launches the app and opens each tab: the first work at its first page, the first entry of the first dictionary, and the frequency, morphology and concordance tabs. A test fails on any severe log record (every failed provider writes one, so any error shown on a page counts) and on any framework error, such as an overflow.

Run them on a desktop or a device: `flutter test integration_test -d linux` (or `windows`, `macos`, an emulator's id). They use the database your build uses, like the app: the local `data.db`, filled from the CSVs on its first launch (slow). They run with settings of their own, set in the test, so yours are neither read nor changed.

GitHub runs them on Linux with the run's database, as **Integration tests**.
Outside main it runs them twice more, like two builds from main in a row,
since only those keep their library in `library.db` and update it.
Each of the two has a made-up revision, `--dart-define=LIBRARY_REVISION=1` and then `2`.
A revision brings one more test: it waits until the library has that revision,
and then leaves it in the header of `library.db`, in its `application_id`.
With `--dart-define=EARLIER_LIBRARY_REVISION=<n>` too, the test first looks there for the number of an earlier run,
0 in a new library.
So GitHub's second run finds the 1 of its first, and a new library in place of the first one's would have a 0 there.
Without that define the test looks for no number, and passes again over the same library.

## Getting the app from GitHub

### Everyone

| Latest main | App | Its database |
| --- | --- | --- |
| Android | [APK](https://github.com/whothefluff/dart-latin-reader/releases/download/android-preview/app-release.apk) | [`data.db`](https://github.com/whothefluff/dart-latin-reader/releases/download/android-preview/data.db) |
| Windows | [ZIP](https://github.com/whothefluff/dart-latin-reader/releases/download/windows-preview/latin-reader-windows.zip) | [`data.db`](https://github.com/whothefluff/dart-latin-reader/releases/download/windows-preview/data.db) |
| Linux | [tarball](https://github.com/whothefluff/dart-latin-reader/releases/download/linux-preview/latin-reader-linux.tar.gz) | [`data.db`](https://github.com/whothefluff/dart-latin-reader/releases/download/linux-preview/data.db) |
| macOS | [ZIP](https://github.com/whothefluff/dart-latin-reader/releases/download/macos-preview/latin-reader-macos.zip) | [`data.db`](https://github.com/whothefluff/dart-latin-reader/releases/download/macos-preview/data.db) |
| iOS | [IPA, unsigned](https://github.com/whothefluff/dart-latin-reader/releases/download/ios-preview/latin-reader-ios-unsigned.ipa) | [`data.db`](https://github.com/whothefluff/dart-latin-reader/releases/download/ios-preview/data.db) |

- **Android** installs as **Latin Reader Preview**, separate from your local build.
- **Windows:** unzip it and run `latin_reader\latin_reader.exe`.
- **Linux:** extract it and run `latin_reader/latin_reader`. It needs GTK 3, which desktop distros already have.
- **macOS:** unzip it, run `xattr -dr com.apple.quarantine latin_reader.app` once (the app isn't notarized, so macOS blocks it otherwise), then open it.
- **iOS:** the IPA is unsigned, so iOS won't install it as is. Sign and install it with your Apple ID through a sideloading tool such as AltStore or Sideloadly. With a free Apple ID the app stops opening after 7 days, until you install it again.
- **Windows, Linux and macOS** share settings and reading places with your local build on the same OS, but not data:
  they keep their own database.

Each `data.db` is the exact file packaged inside that build, for opening in an SQLite browser. The pre-release pages ([Android](https://github.com/whothefluff/dart-latin-reader/releases/tag/android-preview), [Windows](https://github.com/whothefluff/dart-latin-reader/releases/tag/windows-preview), [Linux](https://github.com/whothefluff/dart-latin-reader/releases/tag/linux-preview), [macOS](https://github.com/whothefluff/dart-latin-reader/releases/tag/macos-preview), [iOS](https://github.com/whothefluff/dart-latin-reader/releases/tag/ios-preview)) say when each build was made (UTC), from which commit, and the database's data version and SHA-256. The date GitHub shows next to the title is when the pre-release was first created, not the latest build.

### Updating

**Installing over the old build is enough.
No uninstall needed**, not even when the data or the DB schema changed.
Your settings and your reading places survive the update.

A build from main keeps one library, `library.db`, in the app's data folder:

- **At its first launch** the library is a copy of the build's own `data.db`.
- **After an update** the app opens the same library, and takes the newer data of its `data.db` in the background.
  What is older than the library's stays out, and so does a removed work.
- **Only one running instance has the library**, and a second one shows an error until the end of the first.
- **After a change of the DB schema, of `importVersion` or of `derivationVersion`**,
  the first launch makes a new library beside the old one, and puts it in its place at the end.
  It has the works of the build's `data.db`, and any other or later one out of the old library.
  Only a change of the import makes the old library's rows useless there.
  If the new library then can't have every work of the old one, the old one stays in its place,
  and the app shows an error.

Each build from main has a number for this, its library revision: the number of commits on main.
A branch or a fork has none, so its build uses a copy of its own `data.db`, `bundled-data-<SHA-256>.db`,
and never touches `library.db`.
The next launch of another build deletes that copy.

After a change in a work's text, its places can be some words off, or hundreds after a rework of the whole text.
The same goes for another edition of the work.
A place past the end of a shorter text opens at the last verse or sentence.
A concordance search in a part of a work finds that part in the new text by its number in the edition and its title,
and by those of the divisions over it.
Without a certain match the app asks for another pick.
Without any title there the search follows the numbers alone, after a renumbering too:
a search in poem 10 then goes through the new poem 10, even with another poem behind that number.

- **Android preview:** install the new APK over the old one.
- **Windows and Linux:** delete the old `latin_reader` folder and extract the new one in its place. Extracting on top also works, but can leave behind files the new build no longer has.
- **macOS:** replace `latin_reader.app` with the new one, and run the `xattr` command again.
- **iOS:** sign and install the new IPA the same way; it installs over the old app.

`library.db` and `bundled-data-<SHA-256>.db` are in:

- **Windows:** `%APPDATA%\com.magnetys\latin_reader\`
- **Linux:** `~/.local/share/com.magnetys.latin_reader/`
- **macOS:** `~/Library/Containers/com.magnetys.latinReader/Data/Library/Application Support/com.magnetys.latinReader/`

Desktop builds from GitHub (preview or branch) share that folder.
An older build from main works with the library of a newer one too, unless its import is another:
then it shows an error, and the library stays as it is for the newer build.

### Contributors

PR runs build and check every platform, but keep no builds to download: only main publishes previews. The checks on your PR are the ones that count.

If GitHub Actions is enabled in your fork, pushes there run the same workflow and keep each build as an artifact in your fork (the APK installs as **Latin Reader PR**). Nothing is published.

### Owner: any branch

Starting a workflow by hand needs write access to the repo.

Run `gh workflow run ci.yml --ref <branch>`. It builds every platform; download what you need from that run:

- **Android:** `latin-reader-apk-<number>`. It installs as **Latin Reader Preview**, over the current preview.
- **Windows:** `latin-reader-windows-<number>`.
- **Linux:** `latin-reader-linux-<number>`.
- **macOS:** `latin-reader-macos-<number>`.
- **iOS:** `latin-reader-ios-<number>`.
- **Database:** `latin-reader-database-<number>`.

Only runs on main update the pre-releases.

## Version numbers

- **Build number:** set automatically on Android builds to the CI run number. Nothing to do.
- **Visible version (`1.0.0`):** the part before `+` in `version:` in `pubspec.yaml`. Change it by hand.

## Owner only: required checks

Set in the branch ruleset for main. Require **Checks**, **Generated code**, **Database**, **Integration tests**, **Android / Build** and **Windows / Build**. Leave **Linux / Build**, **macOS / Build** and **iOS / Build** off: when they fail, the PR shows it, but they never block the merge.

**Checks**, **Generated code** and **Database** have to be on the list:
when one of them fails, the platform builds are skipped,
and GitHub counts a skipped required check as a pass.

What makes them fail, besides analyze and tests:

- **Checks:** unformatted code. Format the files you change (format on save does it). Don't run `dart format .`: it also reformats generated files, which then fail **Generated code**.
- **Generated code:** committed generated files that don't match what `flutter pub get` (l10n) and `dart run build_runner build --delete-conflicting-outputs` produce. Run both and commit what changes.
- **Integration tests:** a tab that fails on the real data (see [Integration tests](#integration-tests)). The job's log has each error with its stack trace.
- **Any job that tests or builds the app:** a failed download of SQLite.
  The `sqlite3` package takes its library from its releases on GitHub at the first test or build of a job.
  Re-run the failed jobs.

## Owner only: signing key and secrets

Android only installs an update if it's signed with the same key as the installed app. Preview APKs (from main or from branches run by hand) use one fixed key, stored in two repository secrets:

- `ANDROID_TEST_KEYSTORE_BASE64`
- `ANDROID_TEST_KEYSTORE_PASSWORD`

PR builds, including contributors', never use them.

- Keep a backup of the `.jks` file and its password outside the repo.
- If I lose them:
  1. Make a new key with alias `latin-reader-test`.
  2. Replace both secrets.
  3. Uninstall the preview app once.
- NOTE: Not a Play Store key. Windows, Linux and macOS builds aren't signed with a developer identity: macOS only gets the ad-hoc signature it needs to run, hence the `xattr` step. iOS builds aren't signed at all: the sideloading tool signs them with your Apple ID.

A PR from a first-time contributor may wait for my approval: open the run in the Actions tab and choose **Approve and run**.