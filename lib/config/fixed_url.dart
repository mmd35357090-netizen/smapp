/// Fixed school server link for this app build.
///
/// Each app (one per domain) is built with its own link:
///   flutter build apk --release --dart-define=BASE_URL=https://abc.com
///   flutter build apk --release --dart-define=BASE_URL=https://abcd.com
///
/// Do not add a trailing slash or /api.
const String kFixedBaseUrl = String.fromEnvironment(
  'BASE_URL',
  defaultValue: 'https://abc.com',
);
