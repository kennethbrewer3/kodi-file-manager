import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MetaSection extends StatelessWidget {
  const MetaSection({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 20),
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        ...children,
      ],
    );
  }
}

class MetaTextField extends StatelessWidget {
  const MetaTextField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.maxLines = 1,
    this.hint,
  });

  final String label;
  final String? value;
  final ValueChanged<String?> onChanged;
  final int maxLines;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        initialValue: value ?? '',
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
        onChanged: (text) {
          final trimmed = text.trim();
          onChanged(trimmed.isEmpty ? null : trimmed);
        },
      ),
    );
  }
}

class MetaIntField extends StatelessWidget {
  const MetaIntField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final int? value;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        initialValue: value?.toString() ?? '',
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'-?\d*'))],
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
        onChanged: (text) {
          final trimmed = text.trim();
          if (trimmed.isEmpty) {
            onChanged(null);
            return;
          }
          onChanged(int.tryParse(trimmed));
        },
      ),
    );
  }
}

class MetaDoubleField extends StatelessWidget {
  const MetaDoubleField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final double? value;
  final ValueChanged<double?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        initialValue: value?.toString() ?? '',
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
        onChanged: (text) {
          final trimmed = text.trim();
          if (trimmed.isEmpty) {
            onChanged(null);
            return;
          }
          onChanged(double.tryParse(trimmed));
        },
      ),
    );
  }
}

class MetaDateField extends StatelessWidget {
  const MetaDateField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.includeTime = false,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime?> onChanged;
  final bool includeTime;

  String _format(DateTime? dt) {
    if (dt == null) return '';
    final d = dt.toLocal();
    final date =
        '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
    if (!includeTime) return date;
    return '$date ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _pick(BuildContext context) async {
    final initial = value?.toLocal() ?? DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (date == null) return;
    if (!includeTime) {
      onChanged(DateTime.utc(date.year, date.month, date.day));
      return;
    }
    if (!context.mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (time == null) {
      onChanged(DateTime.utc(date.year, date.month, date.day));
      return;
    }
    onChanged(DateTime.utc(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
        child: Row(
          children: [
            Expanded(child: Text(_format(value).isEmpty ? '—' : _format(value))),
            TextButton(onPressed: () => _pick(context), child: const Text('Pick')),
            if (value != null)
              TextButton(onPressed: () => onChanged(null), child: const Text('Clear')),
          ],
        ),
      ),
    );
  }
}
