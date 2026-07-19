import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:kodi_file_manager_client/kodi_file_manager_client.dart';

import '../main.dart';
import '../widgets/person_avatar.dart';

class PersonProfileScreen extends StatefulWidget {
  const PersonProfileScreen({super.key, required this.personId});

  final int personId;

  @override
  State<PersonProfileScreen> createState() => _PersonProfileScreenState();
}

class _PersonProfileScreenState extends State<PersonProfileScreen> {
  late Future<PersonDetail> _detailFuture;
  Future<Uint8List?>? _imageFuture;
  final _nameController = TextEditingController();
  final _urlController = TextEditingController();
  var _busy = false;
  String? _status;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _urlController.dispose();
    super.dispose();
  }

  void _reload({PersonDetail? detail}) {
    if (detail != null) {
      _detailFuture = Future.value(detail);
      _nameController.text = detail.person.name;
      _urlController.text = detail.person.thumb ?? '';
    } else {
      _detailFuture = client.person.getDetail(widget.personId).then((d) {
        _nameController.text = d.person.name;
        _urlController.text = d.person.thumb ?? '';
        return d;
      });
    }
    _imageFuture = client.person.getImage(widget.personId).then((data) {
      if (data == null) return null;
      return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
    });
    setState(() {});
  }

  Future<void> _saveName() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _status = 'Name is required.');
      return;
    }
    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final detail = await client.person.updateName(widget.personId, name);
      _reload(detail: detail);
      setState(() {
        _busy = false;
        _status = 'Name saved.';
      });
    } catch (e) {
      setState(() {
        _busy = false;
        _status = '$e';
      });
    }
  }

  Future<void> _applyUrl() async {
    final url = _urlController.text.trim();
    if (url.isEmpty) {
      setState(() => _status = 'Enter an image URL first.');
      return;
    }

    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final detail = await client.person.setImageFromUrl(widget.personId, url);
      _reload(detail: detail);
      setState(() {
        _busy = false;
        _status = 'Image updated from URL.';
      });
    } catch (e) {
      setState(() {
        _busy = false;
        _status = '$e';
      });
    }
  }

  Future<void> _uploadImage() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: true,
      allowMultiple: false,
    );
    if (result == null || result.files.isEmpty) return;

    final file = result.files.first;
    final bytes = file.bytes;
    if (bytes == null || bytes.isEmpty) {
      setState(() => _status = 'Could not read the selected image.');
      return;
    }

    setState(() {
      _busy = true;
      _status = null;
    });
    try {
      final detail = await client.person.uploadImage(
        widget.personId,
        ByteData.sublistView(bytes),
        file.name,
        file.extension == null ? null : 'image/${file.extension}',
      );
      _reload(detail: detail);
      setState(() {
        _busy = false;
        _status = 'Image uploaded.';
      });
    } catch (e) {
      setState(() {
        _busy = false;
        _status = '$e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Person')),
      body: FutureBuilder<PersonDetail>(
        future: _detailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting && !_busy) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final detail = snapshot.data;
          if (detail == null) {
            return const Center(child: CircularProgressIndicator());
          }
          final person = detail.person;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Center(
                child: FutureBuilder<Uint8List?>(
                  future: _imageFuture,
                  builder: (context, imageSnapshot) {
                    final bytes = imageSnapshot.data;
                    if (bytes != null && bytes.isNotEmpty) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.memory(
                          bytes,
                          width: 220,
                          height: 330,
                          fit: BoxFit.cover,
                        ),
                      );
                    }
                    return PersonAvatar(
                      personId: person.id!,
                      hasLocalImage: detail.hasLocalImage,
                      radius: 64,
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Name',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Person name',
                  border: OutlineInputBorder(),
                ),
                enabled: !_busy,
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: FilledButton(
                  onPressed: _busy ? null : _saveName,
                  child: const Text('Save name'),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Profile image',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _urlController,
                decoration: const InputDecoration(
                  labelText: 'Image URL / thumbnail',
                  hintText: 'https://…',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.url,
                enabled: !_busy,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton.icon(
                    onPressed: _busy ? null : _applyUrl,
                    icon: const Icon(Icons.link),
                    label: const Text('Use URL'),
                  ),
                  OutlinedButton.icon(
                    onPressed: _busy ? null : _uploadImage,
                    icon: const Icon(Icons.upload),
                    label: const Text('Upload image'),
                  ),
                ],
              ),
              if (_busy) ...[
                const SizedBox(height: 12),
                const LinearProgressIndicator(),
              ],
              if (_status != null) ...[
                const SizedBox(height: 8),
                Text(_status!),
              ],
              const SizedBox(height: 24),
              Text('Credits', style: Theme.of(context).textTheme.titleMedium),
              if (detail.credits.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text('No linked credits.'),
                ),
              ...detail.credits.map(
                (credit) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(credit.mediaTitle),
                  subtitle: Text(
                    [
                      credit.mediaKind.name,
                      credit.role.name,
                      if (credit.character != null &&
                          credit.character!.isNotEmpty)
                        credit.character!,
                    ].join(' · '),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
