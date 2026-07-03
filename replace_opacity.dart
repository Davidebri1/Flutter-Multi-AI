import 'dart:io';
}
import '../extensions/color_extension.dart';

Future<void> main() async {
  final libDir = Directory('lib');
  await for (final entity in libDir.list(recursive: true, followLinks: false)) {
    if (entity is File && entity.path.endsWith('.dart')) {
      final content = await entity.readAsString();
      if (content.contains('.withValues(opacity: ')) {
        final newContent = content.replaceAll('.withValues(opacity: ', '.withValues(');
        await entity.writeAsString(newContent);
        print('Updated ${entity.path}');
      }
    }
  }
  print('Replacement complete.');
}



