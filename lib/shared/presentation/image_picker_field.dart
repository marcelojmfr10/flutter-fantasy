import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'l10n.dart';
import 'remote_image.dart';

/// Elige una imagen y la entrega en base64, como la espera el backend.
class ImagePickerField extends StatefulWidget {
  const ImagePickerField({
    super.key,
    required this.label,
    required this.onPicked,
    this.currentUrl,
  });

  final String label;
  final String? currentUrl;
  final ValueChanged<String> onPicked;

  @override
  State<ImagePickerField> createState() => _ImagePickerFieldState();
}

class _ImagePickerFieldState extends State<ImagePickerField> {
  Uint8List? _bytes;

  Future<void> _pick(ImageSource source) async {
    final file = await ImagePicker().pickImage(
      source: source,
      maxWidth: 800,
      imageQuality: 85,
    );
    if (file == null) return;
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    setState(() => _bytes = bytes);
    widget.onPicked(base64Encode(bytes));
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _bytes == null
            ? RemoteImage(widget.currentUrl, size: 80)
            : Image.memory(_bytes!, width: 80, height: 80, fit: BoxFit.cover),
        const SizedBox(width: 12),
        Expanded(child: Text(widget.label)),
        IconButton(
          tooltip: context.l10n.gallery,
          onPressed: () => _pick(ImageSource.gallery),
          icon: const Icon(Icons.photo_library_outlined),
        ),
        IconButton(
          tooltip: context.l10n.camera,
          onPressed: () => _pick(ImageSource.camera),
          icon: const Icon(Icons.photo_camera_outlined),
        ),
      ],
    );
  }
}
