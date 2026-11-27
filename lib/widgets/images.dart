import 'dart:async';
import 'dart:collection';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';

import '../app/providers.dart';
import '../data/database.dart';
import '../services/app_paths.dart';

/// Image remplaçante quand un set n'a pas d'image.
class ImagePlaceholder extends StatelessWidget {
  const ImagePlaceholder({
    super.key,
    this.size,
    this.icon = Icons.widgets_outlined,
  });

  final double? size;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      color: scheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: Icon(
        icon,
        color: scheme.outline,
        size: size == null ? 40 : (size! * 0.45).clamp(16, 64),
      ),
    );
  }
}

/// Image d'un fichier de l'application (chemin relatif).
class LocalImage extends ConsumerWidget {
  const LocalImage(
    this.relativePath, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.cacheWidth,
  });

  final String? relativePath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final int? cacheWidth;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rel = relativePath;
    if (rel == null || rel.isEmpty) {
      return ImagePlaceholder(size: width ?? height);
    }
    final paths = ref.watch(appPathsProvider);
    return Image.file(
      File(paths.absolute(rel)),
      width: width,
      height: height,
      fit: fit,
      cacheWidth: cacheWidth,
      gaplessPlayback: true,
      errorBuilder: (_, _, _) => ImagePlaceholder(size: width ?? height),
    );
  }
}

/// Vignette d'un set : image officielle, sinon photo d'un exemplaire.
class SetThumbnail extends StatelessWidget {
  const SetThumbnail({
    super.key,
    required this.set,
    this.photo,
    this.size = 56,
    this.fit = BoxFit.contain,
  });

  final SetEntry set;
  final PhotoEntry? photo;
  final double size;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final rel = (set.imagePath?.isNotEmpty ?? false)
        ? set.imagePath
        : photo?.filePath;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: size,
        height: size,
        color: Colors.white,
        child: LocalImage(
          rel,
          width: size,
          height: size,
          fit: fit,
          cacheWidth: (size * dpr).round(),
        ),
      ),
    );
  }
}

/// Image affichée en plein écran, avec zoom.
class FullScreenImagePage extends StatelessWidget {
  const FullScreenImagePage({super.key, required this.file, this.title});

  final File file;
  final String? title;

  static Future<void> open(BuildContext context, File file, {String? title}) {
    return Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute<void>(
        builder: (_) => FullScreenImagePage(file: file, title: title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: title == null ? null : Text(title!),
      ),
      body: InteractiveViewer(
        maxScale: 6,
        child: Center(
          child: Image.file(
            file,
            errorBuilder: (_, _, _) => const Text(
              'Image introuvable sur cet appareil.',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}

/// Image d'une pièce (inventaire), téléchargée une fois puis gardée dans le
/// cache de l'application (non exporté).
class PartImage extends ConsumerStatefulWidget {
  const PartImage({
    super.key,
    required this.url,
    this.size = 48,
    this.fallback,
  });

  final String? url;
  final double size;
  final Widget? fallback;

  @override
  ConsumerState<PartImage> createState() => _PartImageState();
}

class _PartImageState extends ConsumerState<PartImage> {
  File? _file;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(PartImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.url != widget.url) {
      _file = null;
      _failed = false;
      _load();
    }
  }

  Future<void> _load() async {
    final url = widget.url;
    if (url == null || url.isEmpty) return;
    final paths = ref.read(appPathsProvider);
    final client = ref.read(httpClientProvider);
    final file = await PartImageCache.fetch(paths, client, url);
    if (!mounted) return;
    setState(() {
      _file = file;
      _failed = file == null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final file = _file;
    final fallback =
        widget.fallback ??
        ImagePlaceholder(size: widget.size, icon: Icons.extension_outlined);
    if (file == null || _failed) {
      return SizedBox(width: widget.size, height: widget.size, child: fallback);
    }
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return Container(
      width: widget.size,
      height: widget.size,
      color: Colors.white,
      child: Image.file(
        file,
        fit: BoxFit.contain,
        cacheWidth: (widget.size * dpr).round(),
        errorBuilder: (_, _, _) => fallback,
      ),
    );
  }
}

/// Cache disque des images de pièces, avec 4 téléchargements simultanés au
/// plus.
class PartImageCache {
  PartImageCache._();

  static const int _maxConcurrent = 4;
  static int _running = 0;
  static final Queue<Completer<void>> _waiting = Queue();
  static final Map<String, Future<File?>> _inFlight = {};

  static Future<File?> fetch(AppPaths paths, http.Client client, String url) {
    return _inFlight.putIfAbsent(url, () async {
      try {
        return await _fetch(paths, client, url);
      } finally {
        _inFlight.remove(url);
      }
    });
  }

  static Future<File?> _fetch(
    AppPaths paths,
    http.Client client,
    String url,
  ) async {
    final dir = Directory(join(paths.cache.path, 'parts'));
    var ext = extensionOf(Uri.tryParse(url)?.path ?? '');
    if (!const ['jpg', 'jpeg', 'png', 'gif', 'webp'].contains(ext)) ext = 'jpg';
    final file = File(join(dir.path, '${_hash(url)}.$ext'));
    if (await file.exists()) return file;
    if (_running >= _maxConcurrent) {
      final c = Completer<void>();
      _waiting.add(c);
      await c.future;
    }
    _running++;
    try {
      final response = await client
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 30));
      if (response.statusCode != 200 || response.bodyBytes.isEmpty) return null;
      await dir.create(recursive: true);
      final tmp = File('${file.path}.tmp');
      await tmp.writeAsBytes(response.bodyBytes, flush: true);
      await tmp.rename(file.path);
      return file;
    } catch (_) {
      return null;
    } finally {
      _running--;
      if (_waiting.isNotEmpty) _waiting.removeFirst().complete();
    }
  }

  /// Empreinte FNV-1a sur 64 bits, stable d'une exécution à l'autre.
  static String _hash(String s) {
    var h = 0xcbf29ce484222325;
    const prime = 0x100000001b3;
    for (final c in s.codeUnits) {
      h ^= c;
      h = h * prime;
    }
    return (h & 0x0FFFFFFFFFFFFFFF).toRadixString(16).padLeft(15, '0');
  }
}
