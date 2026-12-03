import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../data/event_content.dart';

/// Ouvre le formulaire d'évènement ; `null` si la personne renonce.
Future<EventDefinition?> composeEvent(BuildContext context) =>
    Navigator.of(context).push<EventDefinition>(
      MaterialPageRoute(builder: (_) => const EventComposerScreen()),
    );

/// « Nouvel évènement » : titre, début (et fin facultative), lieu ou « en
/// ligne », description courte. La même page en discussion à deux et en
/// groupe — c'est l'appelant qui l'envoie par le bon chemin chiffré.
class EventComposerScreen extends StatefulWidget {
  const EventComposerScreen({super.key, this.now});

  /// Pour les tests : l'instant de référence des valeurs par défaut.
  final DateTime? now;

  @override
  State<EventComposerScreen> createState() => _EventComposerScreenState();
}

class _EventComposerScreenState extends State<EventComposerScreen> {
  final _title = TextEditingController();
  final _place = TextEditingController();
  final _description = TextEditingController();
  late DateTime _startsAt;
  DateTime? _endsAt;
  bool _online = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    // Par défaut : demain, à l'heure ronde suivante — un évènement se
    // prévoit rarement pour dans cinq minutes.
    final now = widget.now ?? DateTime.now();
    _startsAt = DateTime(now.year, now.month, now.day + 1, now.hour + 1);
  }

  @override
  void dispose() {
    _title.dispose();
    _place.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<DateTime?> _pick(DateTime initial) async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 5),
    );
    if (date == null || !mounted) return null;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (time == null) return null;
    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }

  Future<void> _pickStart() async {
    final picked = await _pick(_startsAt);
    if (picked == null) return;
    setState(() {
      // La fin suit le début, à durée égale : déplacer le début ne doit pas
      // laisser une fin devenue antérieure.
      final end = _endsAt;
      if (end != null) _endsAt = picked.add(end.difference(_startsAt));
      _startsAt = picked;
      _error = null;
    });
  }

  Future<void> _pickEnd() async {
    final picked = await _pick(
      _endsAt ?? _startsAt.add(const Duration(hours: 2)),
    );
    if (picked == null) return;
    setState(() {
      _endsAt = picked;
      _error = null;
    });
  }

  void _submit() {
    final l = L.of(context);
    final title = _title.text.trim();
    if (title.isEmpty) {
      setState(() => _error = l.eventTitleRequired);
      return;
    }
    final end = _endsAt;
    if (end != null && !end.isAfter(_startsAt)) {
      setState(() => _error = l.eventEndBeforeStart);
      return;
    }
    Navigator.of(context).pop(
      EventDefinition.create(
        title: title,
        startsAt: _startsAt,
        endsAt: end,
        online: _online,
        place: _online ? null : _place.text,
        description: _description.text,
      ),
    );
  }

  String _format(DateTime value) {
    final locale = L.of(context).localeName;
    return '${DateFormat.yMMMEd(locale).format(value)} · '
        '${DateFormat.Hm(locale).format(value)}';
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        title: Text(l.eventComposerTitle),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            TextField(
              key: const Key('event-title'),
              controller: _title,
              maxLength: EventDefinition.maxTitle,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.eventTitleLabel,
                hintText: l.eventTitleHint,
              ),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.schedule),
              title: Text(l.eventStartsLabel),
              subtitle: Text(_format(_startsAt)),
              onTap: _pickStart,
            ),
            if (_endsAt == null)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: _pickEnd,
                  icon: const Icon(Icons.add),
                  label: Text(l.eventAddEnd),
                ),
              )
            else
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.schedule_outlined),
                title: Text(l.eventEndsLabel),
                subtitle: Text(_format(_endsAt!)),
                onTap: _pickEnd,
                trailing: IconButton(
                  onPressed: () => setState(() => _endsAt = null),
                  icon: const Icon(Icons.close),
                  tooltip: l.eventRemoveEnd,
                ),
              ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: _online,
              onChanged: (value) => setState(() => _online = value),
              title: Text(l.eventOnline),
              secondary: const Icon(Icons.videocam_outlined),
            ),
            if (!_online)
              TextField(
                controller: _place,
                maxLength: EventDefinition.maxPlace,
                decoration: InputDecoration(
                  labelText: l.eventPlaceLabel,
                  hintText: l.eventPlaceHint,
                  prefixIcon: const Icon(Icons.place_outlined),
                ),
              ),
            TextField(
              controller: _description,
              maxLength: EventDefinition.maxDescription,
              minLines: 2,
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(labelText: l.eventDescriptionLabel),
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  _error!,
                  style: const TextStyle(color: AppColors.semanticError),
                ),
              ),
            const SizedBox(height: 16),
            FilledButton(
              key: const Key('event-send'),
              onPressed: _submit,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.accentPrimary,
              ),
              child: Text(l.eventSend),
            ),
          ],
        ),
      ),
    );
  }
}
