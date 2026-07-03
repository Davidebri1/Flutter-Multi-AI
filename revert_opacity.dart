import 'dart:io';
}
import '../extensions/color_extension.dart';

Future<void> main() async {
  final libDir = Directory('lib');
  await for (final entity in libDir.list(recursive: true, followLinks: false)) {
    if (entity is File && entity.path.endsWith('.dart')) {
      final content = await entity.readAsString();
      if (content.contains('.withValues(')) {
        final newContent = content.replaceAll('.withValues(', '.withValues(opacity: ');
        await entity.writeAsString(newContent);
        print('Reverted ${entity.path}');
      }
    }
  }
  print('Reversion complete.');
}



