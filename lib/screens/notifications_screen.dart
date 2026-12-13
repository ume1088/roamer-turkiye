import 'package:flutter/material.dart';

import '../services/notification_service.dart';
import '../services/storage_service.dart';
import '../theme.dart';

/// Turn notifications on/off, add reminders and send a test notification.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _enabled = false;
  bool _loading = true;
  List<Map<String, dynamic>> _reminders = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final enabled = await StorageService.getNotificationsEnabled();
    final reminders = await StorageService.getReminders();
    if (!mounted) return;
    setState(() {
      _enabled = enabled;
      _reminders = reminders;
      _loading = false;
    });
  }

  void _message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  /// Schedules every saved reminder that is still in the future.
  Future<void> _rescheduleAll() async {
    for (final r in _reminders) {
      final when = DateTime.parse(r['time'] as String);
      if (when.isAfter(DateTime.now())) {
        await NotificationService.schedule(
          id: r['id'] as int,
          title: r['title'] as String,
          when: when,
        );
      }
    }
  }

  Future<void> _toggle(bool value) async {
    if (value) {
      final granted = await NotificationService.requestPermission();
      if (!mounted) return;
      if (!granted) {
        _message('Permission denied. Allow notifications in phone settings.');
        return;
      }
      await _rescheduleAll();
    } else {
      await NotificationService.cancelAll();
    }
    await StorageService.setNotificationsEnabled(value);
    if (!mounted) return;
    setState(() => _enabled = value);
    _message(value ? 'Notifications enabled' : 'Notifications disabled');
  }

  Future<void> _sendTest() async {
    if (!_enabled) {
      _message('Turn on notifications first.');
      return;
    }
    await NotificationService.showTest();
  }

  /// Dialog to type a reminder and pick a date and time.
  Future<void> _addReminder() async {
    if (!_enabled) {
      _message('Turn on notifications first.');
      return;
    }

    final titleController = TextEditingController();
    DateTime? date;
    TimeOfDay? time;
    DateTime? chosen;
    String? error;

    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final loc = MaterialLocalizations.of(context);
            return AlertDialog(
              title: const Text('New reminder'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: 'Reminder (e.g. Pack passport)',
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.calendar_today),
                    label: Text(
                      date == null ? 'Pick date' : loc.formatMediumDate(date!),
                    ),
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(
                          const Duration(days: 365 * 3),
                        ),
                      );
                      if (picked != null) setDialogState(() => date = picked);
                    },
                  ),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.access_time),
                    label: Text(
                      time == null ? 'Pick time' : loc.formatTimeOfDay(time!),
                    ),
                    onPressed: () async {
                      final picked = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                      if (picked != null) setDialogState(() => time = picked);
                    },
                  ),
                  if (error != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        error!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext, false),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () {
                    if (titleController.text.trim().isEmpty ||
                        date == null ||
                        time == null) {
                      setDialogState(
                        () => error = 'Enter a reminder, date and time.',
                      );
                      return;
                    }
                    final when = DateTime(
                      date!.year,
                      date!.month,
                      date!.day,
                      time!.hour,
                      time!.minute,
                    );
                    if (!when.isAfter(DateTime.now())) {
                      setDialogState(
                        () => error = 'Please choose a time in the future.',
                      );
                      return;
                    }
                    chosen = when;
                    Navigator.pop(dialogContext, true);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );

    if (saved != true || chosen == null) return;

    final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    final title = titleController.text.trim();
    await NotificationService.schedule(id: id, title: title, when: chosen!);

    final updated = <Map<String, dynamic>>[
      ..._reminders,
      {'id': id, 'title': title, 'time': chosen!.toIso8601String()},
    ]..sort((a, b) => (a['time'] as String).compareTo(b['time'] as String));

    await StorageService.saveReminders(updated);
    if (!mounted) return;
    setState(() => _reminders = updated);
    _message('Reminder saved');
  }

  Future<void> _delete(Map<String, dynamic> reminder) async {
    await NotificationService.cancel(reminder['id'] as int);
    final updated =
        _reminders.where((r) => r['id'] != reminder['id']).toList();
    await StorageService.saveReminders(updated);
    if (!mounted) return;
    setState(() => _reminders = updated);
  }

  @override
  Widget build(BuildContext context) {
    final loc = MaterialLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: SwitchListTile(
                    title: const Text('Enable notifications'),
                    subtitle: const Text('Allow Roamer Türkiye to remind you'),
                    value: _enabled,
                    activeThumbColor: AppColors.burgundy,
                    onChanged: _toggle,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Reminders',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                if (_reminders.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Text(
                      'No reminders yet. Tap "Add reminder" to create one.',
                      style: TextStyle(color: AppColors.rose),
                    ),
                  ),
                ..._reminders.map((r) {
                  final when = DateTime.parse(r['time'] as String);
                  return Card(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      leading: const Icon(
                        Icons.alarm,
                        color: AppColors.burgundy,
                      ),
                      title: Text(r['title'] as String),
                      subtitle: Text(
                        '${loc.formatMediumDate(when)} · '
                        '${loc.formatTimeOfDay(TimeOfDay.fromDateTime(when))}',
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _delete(r),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: _addReminder,
                  icon: const Icon(Icons.add_alarm),
                  label: const Text('Add reminder'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: _sendTest,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    foregroundColor: AppColors.burgundy,
                    side: const BorderSide(color: AppColors.burgundy),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(26),
                    ),
                  ),
                  child: const Text('Test Notification'),
                ),
              ],
            ),
    );
  }
}
