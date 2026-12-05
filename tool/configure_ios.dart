// Writes ios/Flutter/Harkstar.local.xcconfig (ignored by git) from harkstar.json, for the iOS app's
// Info.plist and bundle id. Android reads harkstar.json itself. Run it after changing harkstar.json:
//
//   dart run tool/configure_ios.dart
import 'dart:convert';
import 'dart:io';

void main() {
  final file = File('harkstar.json');
  if (!file.existsSync()) {
    stderr.writeln('harkstar.json is missing: copy harkstar.example.json and add your key.');
    exit(1);
  }
  final settings = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  String value(String name) => (settings[name] as String? ?? '').trim();

  final apiKey = value('apiKey');
  if (!apiKey.startsWith('pk_') || apiKey.contains('your_key')) {
    stderr.writeln('harkstar.json: "apiKey" should be your publishable key, pk_live_…');
    exit(1);
  }

  final lines = [
    '// Written by tool/configure_ios.dart from harkstar.json. Not committed.',
    'HARKSTAR_API_KEY = $apiKey',
    if (value('bundleId').isNotEmpty) 'HARKSTAR_BUNDLE_ID = ${value('bundleId')}',
    if (value('appleTeamId').isNotEmpty) 'HARKSTAR_TEAM = ${value('appleTeamId')}',
    // In an xcconfig `//` starts a comment: $() keeps the two slashes apart.
    if (value('endpoint').isNotEmpty) 'HARKSTAR_ENDPOINT = ${value('endpoint').replaceFirst('//', r'/$()/')}',
  ];
  File('ios/Flutter/Harkstar.local.xcconfig').writeAsStringSync('${lines.join('\n')}\n');
  stdout.writeln('Wrote ios/Flutter/Harkstar.local.xcconfig');
}
