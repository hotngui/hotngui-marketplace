# Jobs and the Apple APIs that do them

Starting points, not answers. Check each with `scripts/find-api.sh` for its OS version, and look for newer ones. "Limits" were seen on iOS 27.2 and 27.3; try them again on a newer OS.

## Screens

| In the code | Look at | Limits |
|---|---|---|
| Tooltip, coach mark, "new feature" bubble, seen-it flags | TipKit: `Tip`, `popoverTip`, `TipView`, `Tips` rules and events | A tip can come up over an open sheet and is then used up |
| Empty, error or no-results view | `ContentUnavailableView` | For missing content, not for a note over a live view |
| Banner or toast | None in SwiftUI; for a bar: `safeAreaBar`, `safeAreaInset` | |
| Side panel, split screen, fold handling | `inspector`, `NavigationSplitView`, `ArrangementView`, `reservedRegions` | `inspector` narrows the content beside it |
| Custom sheet, drawer, bottom card | `presentationDetents`, `presentationBackgroundInteraction` | |
| Title and value row, icon and text row | `LabeledContent` with a `LabeledContentStyle`, `Label` with a `LabelStyle` | Judge a style of your own, not only the automatic one |
| `onTapGesture` used as a button | `Button` with a `ButtonStyle` | |
| Button that is on or off, checkmark rows, segmented control | `Toggle` with `ButtonToggleStyle`, `Picker`, `isToggle` | |
| Progress ring, meter, rating bar, countdown | `Gauge`, `ProgressView` (also with `timerInterval`) | No separate bars or thresholds; `NSLevelIndicator` has them, on the Mac only |
| Text that shrinks or switches layout by size | `ViewThatFits`, `minimumScaleFactor`, `AnyLayout`, `containerRelativeFrame` | None notices a word that is wider than its line |
| Reading sizes with `GeometryReader` | `onGeometryChange`, `visualEffect`, `containerRelativeFrame` | A vertical `ScrollView` is only as wide as its content, and `containerRelativeFrame` measures that |
| Margins, readable width, safe area in UIKit | `layoutMarginsGuide`, `readableContentGuide`, `directionalLayoutMargins`, `viewLayoutMarginsDidChange` | |
| Scroll position, visible rows, paging, headers that fade | `scrollPosition`, `ScrollPosition`, `onScrollTargetVisibilityChange`, `scrollTargetBehavior`, `scrollEdgeEffectStyle` | The position APIs do nothing in `List` and `Form`; use `ScrollViewReader` |
| Search field, suggestions, filtering | `searchable`, `searchSuggestions`, `localizedStandardContains` | One field per screen |
| Color picker, photo picker, camera, document or web view | `ColorPicker`, `PhotosPicker`, `VNDocumentCameraViewController`, `quickLookPreview`, `WebView` | |
| Cropping, resizing, encoding pictures, cutting out a subject | `ImageRenderer`, `CGImageSourceCreateThumbnailAtIndex`, `CIContext`, `GenerateForegroundInstanceMaskRequest` | No round move-and-scale step |
| Text that runs through, keeping the screen awake, AirPlay button | `isIdleTimerDisabled`, `AVRoutePickerView` | No running text on iOS |
| Snow, sparks, confetti | `SKEmitterNode`, `CAEmitterLayer`, `Canvas` | |
| Charts drawn by hand | Swift Charts: `Chart` | |
| Animations by timer, a delay until an animation is over | `PhaseAnimator`, `KeyframeAnimator`, `TimelineView`, `symbolEffect`, `contentTransition`, `withAnimation` with `completionCriteria` | |
| Shapes cut or joined by hand, gradients, blur | `Shape` with `subtracting`, `MeshGradient`, `Material`, `glassEffect` | |
| Own pictures of arrows and common icons | SF Symbols: `systemName` | Stretching a symbol stretches its side padding too |
| Names of pictures and colors as text | `ImageResource`, `ColorResource` | |
| Haptics | `sensoryFeedback`, `CHHapticEngine` | |
| Sharing, copying, drag and drop | `ShareLink`, `PasteButton`, `Transferable`, `draggable` | A copy button of your own still needs the pasteboard |

## Text, numbers, dates

| In the code | Look at | Limits |
|---|---|---|
| Distances, speeds, power, sizes | `Measurement` with `MeasurementFormatUnitUsage`, `ByteCountFormatStyle`, `UnitLength(forLocale:usage:)` | |
| Rounded, grouped or percent numbers | `FloatingPointFormatStyle`, `IntegerFormatStyle`, `NumberFormatter` before iOS 15 | |
| Hours and minutes | `Duration.UnitsFormatStyle` (`condensedAbbreviated` has no commas), `Duration.TimeFormatStyle` | |
| Lists in words, plurals, names, addresses | `ListFormatStyle`, string catalogs, `PersonNameComponents`, `CNPostalAddressFormatter` | |
| Relative dates, recurring dates, holidays | `RelativeFormatStyle`, `DateComponents` with `nextDate`, `Calendar.RecurrenceRule`, `DateInterval` | |
| Comparing version numbers | `compare` with the option `numeric` | |
| Phone numbers, links, addresses in text | `NSDataDetector`, `DataDetector` | |
| Taking a URL apart | `URLComponents`, `URL.path(percentEncoded:)` | |
| Runs of whole numbers, set arithmetic | `IndexSet`, `RangeSet` | |
| Language, similar words, translation | NaturalLanguage: `NLTokenizer`, `NLEmbedding`; `translationTask` | Similar meaning isn't the same thing |

## Maps and places

| In the code | Look at | Limits |
|---|---|---|
| Projection, distances | `MKMapPoint`, `MKMapRect`, `CLLocation` | |
| Clustering | `MKClusterAnnotation` | `MKMapView` only, not SwiftUI's `Map` |
| Location button, permission, one position | `MapUserLocationButton`, `LocationButton`, `CLServiceSession`, `CLLocationUpdate` | |
| Search, place details, look around | `MKLocalSearchCompleter`, `mapItemDetailSheet`, `PlaceDescriptor`, `LookAroundPreview` | |
| Directions | `MKDirections`, `MKMapItem` | Two places at most when it opens Maps |

## Data and system

| In the code | Look at | Limits |
|---|---|---|
| Settings | `AppStorage`, `SceneStorage`, `NSUbiquitousKeyValueStore` | `AppStorage` works in views only |
| Database, migration, change tracking | SwiftData: `ModelActor`, `SchemaMigrationPlan`, `HistoryDescriptor`, `ResultsObserver`, `#Index` | Measure memory and speed on real data before a verdict |
| Replacing a store file | `replacePersistentStore` | Deleting an open database file isn't safe |
| Passwords, hashing, encryption | `SecItemAdd`, CryptoKit: `SHA256`, `AES` | |
| CSV, tables | TabularData: `DataFrame`, `CSVReadingOptions` | One short row makes the read throw; "NA" becomes nil |
| Compression, archives | `InputFilter`, `OutputFilter`, `ArchiveStream` | No zip files |
| Downloads, app assets, offline check | `URLSession`, `AssetPackManager`, `NWPathMonitor` | |
| Work in the background | `backgroundTask`, `BGAppRefreshTask`, `BGContinuedProcessingTask` | iOS decides when |
| Locks, observing, debouncing | `Mutex`, `Observations`, `AsyncStream` | No public timeout or debounce in Swift concurrency |
| Alternate app icons kept by hand | Icon sets and the build setting `ASSETCATALOG_COMPILER_ALTERNATE_APPICON_NAMES` | Keep the old names, or people lose their icon |
| Music from the user's library | MusicKit: `MusicLibraryRequest`, `MusicCatalogSearchRequest`, `ApplicationMusicPlayer` | |
| Logging, crash and speed figures | `Logger`, `OSSignposter`, `MXMetricManager` | |
| Asking for reviews, purchases, paywall | `requestReview`, `SubscriptionStoreView`, `StoreView`, `appStoreOverlay` | Limits how often, doesn't choose the moment |
| Playing, recording, sound level, effects | `AVAudioPlayer`, `AVAudioRecorder` (`averagePower`), `AVAudioEngine`, `SensoryFeedback` | |
| Tilt, shake, steps, a filter for gravity | `CMDeviceMotion` (`gravity`, `userAcceleration`), `CMMotionActivityManager`, `CMPedometer` | |
| Asking for a permission, a continuation around a callback | The `async` form of the same call, such as `AVAudioApplication` with `requestRecordPermission`, `PHPhotoLibrary` with `requestAuthorization` | |
| Folders and bundled files | `documentsDirectory`, `applicationSupportDirectory`, `Bundle` | |
| Settings page, opening apps, mail | `openSettingsURLString`, `openURL`, `MFMailComposeViewController` | |
| Sign-in, age, parental consent | `SignInWithAppleButton`, `ASAuthorizationController`, `AgeRangeService` | |
| Text recognition, summaries, classification | `RecognizeTextRequest`, `DataScannerViewController`, `LanguageModelSession` | |
| Alarms, timers on the Lock Screen | `AlarmManager`, `ActivityConfiguration` | |
| Grid paths, state machines, seeded random numbers | GameplayKit: `GKGridGraph`, `GKStateMachine`, `GKMersenneTwisterRandomSource` | Not Swift `RandomNumberGenerator`s |

## Accessibility

| In the code | Look at | Limits |
|---|---|---|
| Speaking a result, moving the focus | `AccessibilityNotification`, `AccessibilityFocusState`, `accessibilityDefaultFocus` | |
| Custom controls | `accessibilityRepresentation`, `accessibilityAdjustableAction`, `accessibilityRotor` | |
| Large bars and toolbars | `accessibilityShowsLargeContentViewer` | |

## Tests and tools

| In the code | Look at | Limits |
|---|---|---|
| Polling loops, `sleep` in UI tests | `waitForExistence`, `waitForNonExistence`, `wait(for:toEqual:timeout:)`, `XCTNSPredicateExpectation` | Nothing says that a map or animation has come to rest |
| Waiting in unit tests | `confirmation`, `Observations`, `timeLimit` | `confirmation` doesn't wait; the limit is in minutes |
| Loops over values, setup and cleanup, skipping | `@Test(arguments:)`, `TestScoping`, `.enabled(if:)`, `ConditionTrait` | |
| Contrast, tap areas, cut-off text | `performAccessibilityAudit` | Findings, no numbers |
| VoiceOver order and speech | `voiceOverService` | Can't activate or touch a point |
| Turning, folding, moving the device | `XCUIDevice` with `orientation`, `hinge`, `location` | `hinge` works on a Duo with 27.3, not with 27.1 or 27.2; its angle is in radians |
| Speed and memory | `XCTMetric`, `ContinuousClock` | `measure` has no async form |
| Screenshots of views, attachments | `ImageRenderer`, `Attachment` | |
| Contrast arithmetic, mixing colors | `Color.Resolved` (`linearRed` and others), `mix` | |
| Script that counts up the build number | Xcode's own numbering at upload; `xcrun agvtool` | A script phase that rewrites Info.plist changes the repository at each build |
| Reading build or test logs, string catalogs | `xcrun xcresulttool get test-results tests`, `xcrun xcstringstool` | `summary` gives only the first problem of each test |
