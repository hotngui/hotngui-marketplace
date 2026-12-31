# Trying an API before the verdict

Everything goes into the scratch folder: projects, build products, copies of data. Never build or write in the audited project: its script phases may rewrite its files.

**Logic, formats, files, databases: a Mac program.** Minutes shorter than an app, and enough for Foundation, Core Data, SwiftData, MapKit geometry, TabularData.

    swiftc -O x.swift -o x && ./x

Run ours and Apple's on the same input, real data where there is some, and print only the differences. Include the odd cases: empty, one item, broken input, other languages (`Locale(identifier:)`), and the time and memory of both.

**What a screen looks like: two copies of the project**, one unchanged, one with Apple's API.
- Give both the same way to open the screen, such as a launch argument.
- Build with `-derivedDataPath` (or `SYMROOT` and `OBJROOT`) in the scratch folder.
- Take screenshots with `xcrun simctl io <id> screenshot`, on the newest OS and the oldest one installed that the project supports, and compare them pixel by pixel.
- If ours is wrong to begin with, compare with the true values instead, printed by the app.
- First prove that the changed code is in the product that ran, for example by a log line. An old library that wasn't copied again looks like a valid result.

**What a system or test API does: a throwaway app with a UI test.** Create it with Xcode's MCP server (`XcodeNewProject`), if there.
- `xcodebuild build-for-testing` once, then `test-without-building -xctestrun` on several simulators at the same time, three at most.
- Variables that begin with `TEST_RUNNER_` reach the tests, without that beginning. Pass the folder for logs and pictures that way.

**Simulators:** create your own with `xcrun simctl create`, note their IDs, and delete exactly those at the end. If the app makes sounds, set `sim_volume` to 0 first, in the file that `xcrun simctl getenv <id> SIMULATOR_AUDIO_SETTINGS_PATH` names.

**Whatever the app or the system remembers** (settings, chosen icon, database): install the old version, use it, then install the changed one over it.
