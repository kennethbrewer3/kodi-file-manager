import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../main.dart';

class PersonAvatar extends StatefulWidget {
  const PersonAvatar({
    super.key,
    required this.personId,
    this.hasLocalImage = false,
    this.radius = 24,
  });

  final int personId;
  final bool hasLocalImage;
  final double radius;

  @override
  State<PersonAvatar> createState() => _PersonAvatarState();
}

class _PersonAvatarState extends State<PersonAvatar> {
  Future<Uint8List?>? _future;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant PersonAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.personId != widget.personId ||
        oldWidget.hasLocalImage != widget.hasLocalImage) {
      _load();
    }
  }

  void _load() {
    if (!widget.hasLocalImage) {
      _future = Future.value(null);
      return;
    }
    _future = client.person.getImage(widget.personId).then((data) {
      if (data == null) return null;
      return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Uint8List?>(
      future: _future,
      builder: (context, snapshot) {
        final bytes = snapshot.data;
        if (bytes != null && bytes.isNotEmpty) {
          return CircleAvatar(
            radius: widget.radius,
            backgroundImage: MemoryImage(bytes),
          );
        }
        return CircleAvatar(
          radius: widget.radius,
          child: Icon(Icons.person, size: widget.radius),
        );
      },
    );
  }
}
