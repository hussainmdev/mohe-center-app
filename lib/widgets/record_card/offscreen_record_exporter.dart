import 'dart:io';
import 'dart:ui';

import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:mohe_center/models/record.dart';
import 'package:mohe_center/widgets/record_card/record_card.dart';
import 'package:share_plus/share_plus.dart';

class OffscreenRecordExporter extends HookWidget {
  const OffscreenRecordExporter({super.key, required this.record});

  final AppRecord record;

  // TODO: fix the look of the card
  @override
  Widget build(BuildContext context) {
    final exportKey = useState(GlobalKey());
    final captureImage = useMemoized(
      () => () async {
        final boundary = exportKey.value.currentContext?.findRenderObject();
        if (boundary is RenderRepaintBoundary) {
          final image = await boundary.toImage(pixelRatio: 3.0);
          final byteData = await image.toByteData(format: ImageByteFormat.png);
          return byteData?.buffer.asUint8List();
        }
        return null;
      },
      [exportKey.value],
    );
    final shareImage = useMemoized(
      () => () async {
        final bytes = await captureImage();
        if (bytes == null) return;
        final Directory tempDir = await Directory.systemTemp.createTemp();
        final String tempPath =
            '${tempDir.path}\\export_${DateTime.now().millisecondsSinceEpoch}.png';
        final tempFile = File(tempPath);
        tempFile.writeAsBytes(bytes);
        await SharePlus.instance.share(
          ShareParams(
            text: 'Check out this invoice!',
            files: [XFile(tempFile.path, mimeType: 'image/png')],
          ),
        );
      },
      [captureImage],
    );

    return Stack(
      children: [
        Align(
          alignment: .centerLeft,
          child: IconButton(
            onPressed: shareImage,
            icon: const Icon(FluentIcons.share, size: 20),
          ),
        ),
        Positioned(
          left: -99999,
          top: 0,
          child: RepaintBoundary(
            key: exportKey.value,
            child: RecordCard(
              customerName: record.clientName ?? "",
              serviceName: record.title ?? "",
              deviceModel: record.deviceModel ?? "",
              details: record.details,
              price: record.price.toString(),
              date: record.createdAt.toLocal(),
            ),
          ),
        ),
      ],
    );
  }
}
