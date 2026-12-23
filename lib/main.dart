import 'dart:async';
import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import 'app_strings.dart';
import 'ad_service.dart';
import 'premium_service.dart';

// ───────────────── Yayın ayarları (YAYINLAMADAN ÖNCE DEĞİŞTİR) ─────────────────

/// Gizlilik politikası sayfanızın herkese açık adresi (Play Console'a da aynısını girin).
const kPrivacyPolicyUrl = 'https://dilanur1.github.io/medicine_tracking/privacy-policy.html';

// ───────────────────────── Helpers ─────────────────────────

String _two(int n) => n.toString().padLeft(2, '0');

String dateKey(DateTime d) => '${d.year}-${_two(d.month)}-${_two(d.day)}';

String timeLabel(int minutes) => '${_two(minutes ~/ 60)}:${_two(minutes % 60)}';

DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

int daysBetween(DateTime a, DateTime b) =>
    DateTime.utc(b.year, b.month, b.day)
        .difference(DateTime.utc(a.year, a.month, a.day))
        .inDays;

// ───────────────────────── Model ─────────────────────────

/// Eski kayıtlardaki "tedavi süresi (ay)" değerini bitiş tarihine çevirir.
String? _legacyEndDate(Map<String, dynamic> j) {
  final months = j['treatmentMonths'];
  if (months is! int || months <= 0) return null;
  final start = DateTime.parse(j['startDate']);
  return dateKey(DateTime(start.year, start.month + months, start.day));
}

class Medicine {
  final int id;
  String name;
  String dose;
  List<int> times; 
  bool enabled;
  final String startDate; 
  int? stockCount; // Eski sürümlerden gelen veri; şu an kullanılmıyor.
  String? endDate; // yyyy-MM-dd, null = süresiz
  int meal; // 0: aç veya tok, 1: aç, 2: tok
  int intervalDays;
  int? repeatEveryHours;
  int? firstDoseMinutes;

  Medicine({
    required this.id,
    required this.name,
    required this.dose,
    required this.times,
    required this.startDate,
    this.enabled = true,
    this.stockCount,
    this.endDate,
    this.intervalDays = 1,
    this.meal = 0,
    this.repeatEveryHours,
    this.firstDoseMinutes,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'dose': dose,
        'times': times,
        'enabled': enabled,
        'startDate': startDate,
        'stockCount': stockCount,
        'endDate': endDate,
        'intervalDays': intervalDays,
        'meal': meal,
        'repeatEveryHours': repeatEveryHours,
        'firstDoseMinutes': firstDoseMinutes,
      };

  DateTime? get endDay => endDate == null ? null : DateTime.parse(endDate!);

  /// Bu ilaç [day] gününde alınmalı mı? (başlangıç tarihinden itibaren N günde bir)
  bool isDueOn(DateTime day) {
    final diff = daysBetween(DateTime.parse(startDate), day);
    if (diff < 0) return false;
    final end = endDay;
    if (end != null && daysBetween(end, day) > 0) return false;
    return intervalDays <= 1 || diff % intervalDays == 0;
  }

  /// [from] gününden (dahil) itibaren ilk [count] doz gününü döndürür.
  List<DateTime> nextDueDays(DateTime from, int count) {
    final step = intervalDays < 1 ? 1 : intervalDays;
    final start = dateOnly(DateTime.parse(startDate));
    final diff = daysBetween(start, from);
    final offset = diff <= 0 ? 0 : ((diff + step - 1) ~/ step) * step;
    return [
      for (var k = 0; k < count; k++)
        DateTime(start.year, start.month, start.day + offset + k * step),
    ];
  }

  factory Medicine.fromJson(Map<String, dynamic> j) => Medicine(
        id: j['id'],
        name: j['name'],
        dose: j['dose'],
        times: List<int>.from(j['times']),
        enabled: j['enabled'] ?? true,
        startDate: j['startDate'],
        stockCount: j['stockCount'],
        endDate: j['endDate'] ?? _legacyEndDate(j),
        intervalDays: j['intervalDays'] ?? 1,
        meal: j['meal'] ?? 0,
        repeatEveryHours: j['repeatEveryHours'],
        firstDoseMinutes: j['firstDoseMinutes'],
      );
}

class Dose {
  final Medicine med;
  final int minutes;
  Dose(this.med, this.minutes);
}

// ───────────────────── Interval (days) picker ─────────────────────

class IntervalDaysPicker extends StatefulWidget {
  final int value;
  final ValueChanged<int> onChanged;


  const IntervalDaysPicker({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  State<IntervalDaysPicker> createState() => _IntervalDaysPickerState();
}

class _IntervalDaysPickerState extends State<IntervalDaysPicker> {
  late bool _custom = widget.value > 1;
  late final TextEditingController _controller = TextEditingController(
    text: widget.value > 1 ? widget.value.toString() : '2',
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int get _parsed =>
      (int.tryParse(_controller.text) ?? 1).clamp(1, 365).toInt();

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final custom = _custom;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<bool>(
          value: custom,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: s.intervalDaysLabel,
            
          ),
          items: [
            DropdownMenuItem(
                value: false,
                child: Text(s.everyDay, overflow: TextOverflow.ellipsis)),
            DropdownMenuItem(
                value: true,
                child: Text(s.customInterval, overflow: TextOverflow.ellipsis)),
          ],
          onChanged: (val) {
            FocusManager.instance.primaryFocus?.unfocus();
            setState(() => _custom = val ?? false);
            widget.onChanged(_custom ? _parsed : 1);
          },
        ),
        if (custom) ...[
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: s.intervalDaysShort,
              
            ),
            onChanged: (_) => widget.onChanged(_parsed),
          ),
        ],
      ],
    );
  }
}

class ReminderTimesField extends StatefulWidget {
  final List<int> initialTimes;
  final int? initialIntervalHours;
  final int? initialFirstDoseMinutes;

  /// Saat aralığı modu değiştiğinde parent'a haber verir.
  final ValueChanged<bool>? onIntervalModeChanged;

  const ReminderTimesField({
    super.key,
    this.initialTimes = const [],
    this.initialIntervalHours,
    this.initialFirstDoseMinutes,
    this.onIntervalModeChanged,
  });

  @override
  State<ReminderTimesField> createState() => ReminderTimesFieldState();
}

class ReminderTimesFieldState extends State<ReminderTimesField> {
  static const _maxTimes = 24;

  late final List<int> _manual = List<int>.of(widget.initialTimes)..sort();
  late bool _useInterval = widget.initialIntervalHours != null;
  late TimeOfDay? _firstDose = widget.initialFirstDoseMinutes == null
      ? null
      : TimeOfDay(
          hour: widget.initialFirstDoseMinutes! ~/ 60,
          minute: widget.initialFirstDoseMinutes! % 60,
        );
  late int _intervalHours = widget.initialIntervalHours ?? 8;
  bool _error = false;

  bool get useInterval => _useInterval;
  int? get repeatEveryHours => _useInterval ? _intervalHours : null;
  int? get firstDoseMinutes => _useInterval && _firstDose != null
      ? _firstDose!.hour * 60 + _firstDose!.minute
      : null;

  /// Gece yarısını aşarsa başa sarar: 20:00 + 8 saat → 04:00, 12:00, 20:00
  List<int> _intervalTimes() {
    final first = _firstDose;
    if (first == null) return const [];
    final start = first.hour * 60 + first.minute;
    final count = 24 ~/ _intervalHours;
    return <int>{
      for (var i = 0; i < count; i++)
        (start + i * _intervalHours * 60) % (24 * 60),
    }.toList()
      ..sort();
  }

  /// Geçerliyse saat listesini döndürür. Geçersizse hatayı gösterir, null döner.
  List<int>? validate() {
    final times = _useInterval ? _intervalTimes() : List<int>.of(_manual);
    if (times.isEmpty) {
      setState(() => _error = true);
      return null;
    }
    return times;
  }

  String _label(int minutes) =>
      '${(minutes ~/ 60).toString().padLeft(2, '0')}:'
      '${(minutes % 60).toString().padLeft(2, '0')}';

  Future<void> _addManualTime() async {
    if (_manual.length >= _maxTimes) return;
    FocusManager.instance.primaryFocus?.unfocus();
    final t = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );
    if (t == null) return;
    final minutes = t.hour * 60 + t.minute;
    if (_manual.contains(minutes)) return;
    setState(() {
      _manual.add(minutes);
      _manual.sort();
      _error = false;
    });
  }

  Future<void> _pickFirstDose() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final t = await showTimePicker(
      context: context,
      initialTime: _firstDose ?? const TimeOfDay(hour: 8, minute: 0),
    );
    if (t != null) {
      setState(() {
        _firstDose = t;
        _error = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final small = Theme.of(context).textTheme.bodySmall;
    final errorColor = Theme.of(context).colorScheme.error;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${s.scheduleType} *',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: _error ? errorColor : null,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: Text(s.specificTimes),
              selected: !_useInterval,
              onSelected: (_) {
                FocusManager.instance.primaryFocus?.unfocus();
                setState(() { _useInterval = false; _error = false; });
                widget.onIntervalModeChanged?.call(false);
              },
            ),
            ChoiceChip(
              label: Text(s.hourlyInterval),
              selected: _useInterval,
              onSelected: (_) {
                FocusManager.instance.primaryFocus?.unfocus();
                setState(() { _useInterval = true; _error = false; });
                widget.onIntervalModeChanged?.call(true);
              },
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (!_useInterval) ...[
          Text(s.addReminderTime, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final t in _manual)
                InputChip(
                  label: Text(_label(t)),
                  onDeleted: () => setState(() { _manual.remove(t); _error = false; }),
                ),
              ActionChip(
                avatar: const Icon(Icons.add, size: 18),
                label: Text(s.addTime),
                onPressed: _addManualTime,
              ),
            ],
          ),
        ],

        if (_useInterval) ...[
          OutlinedButton.icon(
            icon: const Icon(Icons.access_time),
            label: Text(
              _firstDose == null
                  ? s.addFirstDose
                  : s.firstDose(_firstDose!.format(context)),
            ),
            onPressed: _pickFirstDose,
          ),
          Row(
            children: [
              Text(s.every),
              DropdownButton<int>(
                value: _intervalHours,
                items: [
                  for (var h = 1; h < 24; h++)
                    if (24 % h == 0)
                      DropdownMenuItem(value: h, child: Text('$h')),
                ],
                onChanged: (v) => setState(() => _intervalHours = v!),
              ),
              Text(s.hoursSuffix),
            ],
          ),
          if (_firstDose != null) ...[
            const SizedBox(height: 4),
            Text(
              s.reminders(_intervalTimes().map(_label).join(', ')),
              style: small,
            ),
          ],
          if (_manual.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(s.manualTimesUnused, style: small),
          ],
        ],

        // if (_error) ...[
        //   const SizedBox(height: 4),
        //   Text(
        //     _useInterval ? s.addFirstDoseError : s.addAtLeastOne,
        //     style: TextStyle(color: errorColor),
        //   ),
        // ],
      ],
    );
  }
}

/// Aç / tok / fark etmez seçimi.
class MealPicker extends StatelessWidget {
  final int value; // 0: aç veya tok, 1: aç, 2: tok
  final ValueChanged<int> onChanged;

  const MealPicker({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final options = {1: s.mealEmpty, 2: s.mealFull, 0: s.mealAny};
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            children: [
              for (final e in options.entries)
                ChoiceChip(
                  label: Text(e.value),
                  selected: value == e.key,
                  onSelected: (_) => onChanged(e.key),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// İsteğe bağlı tedavi bitiş tarihi seçici.
class TreatmentEndPicker extends StatelessWidget {
  final String? value; // yyyy-MM-dd
  final ValueChanged<String?> onChanged;

  const TreatmentEndPicker(
      {super.key, required this.value, required this.onChanged});

  Future<void> _pick(BuildContext context) async {
    final today = dateOnly(DateTime.now());
    final current = value == null ? null : DateTime.parse(value!);
    final picked = await showDatePicker(
      context: context,
      initialDate: (current != null && !current.isBefore(today))
          ? current
          : today.add(const Duration(days: 7)),
      firstDate: today,
      lastDate: DateTime(today.year + 5, today.month, today.day),
    );
    if (picked != null) onChanged(dateKey(picked));
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final text = value == null
        ? s.endNone
        : MaterialLocalizations.of(context)
            .formatMediumDate(DateTime.parse(value!));
    return InkWell(
      onTap: () => _pick(context),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: s.endLabel,
          suffixIcon: value == null
              ? const Icon(Icons.calendar_today)
              : IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () => onChanged(null),
                ),
        ),
        child: Text(text),
      ),
    );
  }
}


class MedicineDialogResult {
  final Medicine? medicine;
  final bool deleted;

  const MedicineDialogResult.saved(Medicine value)
      : medicine = value,
        deleted = false;
  const MedicineDialogResult.delete()
      : medicine = null,
        deleted = true;
}

class MedicineDialog extends StatefulWidget {
  final Medicine? existingMedicine;
  final int? newId;

  const MedicineDialog({super.key, this.existingMedicine, this.newId});

  @override
  State<MedicineDialog> createState() => _MedicineDialogState();
}

class _MedicineDialogState extends State<MedicineDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _doseController;
  final _timesKey = GlobalKey<ReminderTimesFieldState>();

  late int _intervalDays;
  String? _endDate;
  late int _meal;
  bool _useInterval = false;
  bool _nameError = false;
  late bool _moreOptionsExpanded;
  String? _footerError;

  @override
  void initState() {
    super.initState();
    final m = widget.existingMedicine;
    _nameController = TextEditingController(text: m?.name ?? '');
    _doseController = TextEditingController(text: m?.dose ?? '');
    _endDate = m?.endDate;
    _meal = m?.meal ?? 0;
    _intervalDays = m?.intervalDays ?? 1;
    _useInterval = m?.repeatEveryHours != null;
    _moreOptionsExpanded = m != null &&
        (m.dose.isNotEmpty || m.endDate != null);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _doseController.dispose();
    super.dispose();
  }

  void _save() {
    FocusManager.instance.primaryFocus?.unfocus();
    final s = AppStrings.of(context);

    final nameBad = _nameController.text.trim().isEmpty;
    final times = _timesKey.currentState?.validate();

    if (nameBad || times == null) {
      final useInterval = _timesKey.currentState?.useInterval ?? false;
      setState(() {
        _nameError = nameBad;
        _footerError = [
          if (nameBad) s.enterName,
          if (times == null) useInterval ? s.addFirstDoseError : s.addAtLeastOne,
        ].join('\n');
      });
      return;
    }

    final existing = widget.existingMedicine;
    final updated = Medicine(
      id: existing?.id ?? widget.newId ?? DateTime.now().millisecondsSinceEpoch,
      name: _nameController.text.trim(),
      dose: _doseController.text.trim(),
      times: times,
      startDate: existing?.startDate ?? dateKey(dateOnly(DateTime.now())),
      // Eski stok bilgisi şimdilik kullanılmıyor; geriye uyumluluk için korunur.
      stockCount: existing?.stockCount,
      endDate: _endDate,
      meal: _meal,
      intervalDays: _useInterval ? 1 : _intervalDays,
      repeatEveryHours: _timesKey.currentState?.repeatEveryHours,
      firstDoseMinutes: _timesKey.currentState?.firstDoseMinutes,
      enabled: true,
    );
    Navigator.pop(context, MedicineDialogResult.saved(updated));
  }

  @override
Widget build(BuildContext context) {
  final errorColor = Theme.of(context).colorScheme.error;
  final s = AppStrings.of(context);
  final isEditing = widget.existingMedicine != null;

  return AlertDialog(
    title: Text(isEditing ? s.editMedicine : s.newMedicine),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flexible(
          child: Listener(
            // Kullanıcı düzeltmeye başlayınca (herhangi bir dokunuşta) mesaj kalkar.
            onPointerDown: (_) {
              if (_footerError != null) setState(() => _footerError = null);
            },
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _nameController,
                    textCapitalization: TextCapitalization.sentences,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: '${s.medicineName} *',
                      // Yazı footer'da, burada sadece kırmızı çizgi
                      errorText: _nameError ? '' : null,
                    ),
                    onChanged: (_) {
                      if (_nameError) setState(() => _nameError = false);
                    },
                  ),
                  const SizedBox(height: 16),
                  ReminderTimesField(
                    key: _timesKey,
                    initialTimes: widget.existingMedicine?.times ?? const [],
                    initialIntervalHours: widget.existingMedicine?.repeatEveryHours,
                    initialFirstDoseMinutes: widget.existingMedicine?.firstDoseMinutes,
                    onIntervalModeChanged: (v) => setState(() => _useInterval = v),
                  ),
                  if (!_useInterval) ...[
                    const SizedBox(height: 16),
                    IntervalDaysPicker(
                      value: _intervalDays,
                      onChanged: (v) => _intervalDays = v,
                    ),
                  ],
                  const SizedBox(height: 12),
                  MealPicker(value: _meal, onChanged: (v) => setState(() => _meal = v)),
                  const SizedBox(height: 8),
                  Theme(
                    data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      tilePadding: EdgeInsets.zero,
                      initiallyExpanded: _moreOptionsExpanded,
                      title: Text(s.moreOptions, style: const TextStyle(fontWeight: FontWeight.w600)),
                      children: [
                        TextField(
                          controller: _doseController,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            labelText: s.doseHint,
                            hintText: s.doseExample,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TreatmentEndPicker(
                          value: _endDate,
                          onChanged: (v) => setState(() => _endDate = v),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (_footerError != null) ...[
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.error_outline, size: 18, color: errorColor),
              const SizedBox(width: 8),
              Expanded(
                child: Text(_footerError!, style: TextStyle(color: errorColor)),
              ),
            ],
          ),
        ],
      ],
    ),
    actions: [
      TextButton(onPressed: () => Navigator.pop(context), child: Text(s.cancel)),
      FilledButton(onPressed: _save, child: Text(isEditing ? s.update : s.save)),
    ],
  );
}
}

// ───────────────────── Notification service ─────────────────────

class NotificationService {
  NotificationService._();
  static final instance = NotificationService._();

  final _plugin = FlutterLocalNotificationsPlugin();

  static const actionTaken = 'action_taken';

  static void Function(String actionId, int medId, int minutes, int occurrence, String? scheduledDate)? onNotificationAction;
  static final List<(String, int, int, int, String?)> pendingActions = [];

  static void _dispatch(
    String actionId,
    int medId,
    int minutes,
    int occ,
    String? scheduledDate,
  ) {
    final cb = onNotificationAction;
    if (cb != null) {
      cb(actionId, medId, minutes, occ, scheduledDate);
    } else {
      pendingActions.add((actionId, medId, minutes, occ, scheduledDate));
    }
  }

  AppStrings get _strings =>
      AppStrings.forLocale(
          appLocaleNotifier.value ?? ui.PlatformDispatcher.instance.locale);

  Future<void> init() async {
    tzdata.initializeTimeZones();
    final localName =
        (await FlutterTimezone.getLocalTimezone()).identifier;
    tz.setLocalLocation(tz.getLocation(localName));

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    final s = _strings;
    final ios = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      notificationCategories: [
        DarwinNotificationCategory(
          'medicine_category',
          actions: [
            DarwinNotificationAction.plain(actionTaken, s.take),
          ],
        )
      ],
    );
    await _plugin.initialize(
      InitializationSettings(android: android, iOS: ios),
      onDidReceiveNotificationResponse: _onNotificationResponse,
      onDidReceiveBackgroundNotificationResponse: backgroundNotificationResponseHandler,
    );
    final launch = await _plugin.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp == true &&
        launch!.notificationResponse != null) {
      _onNotificationResponse(launch.notificationResponse!);
    }
  }

  static void _onNotificationResponse(NotificationResponse response) {
    final payload = response.payload;
    if (payload == null) return;
    
    final parts = payload.split('|');
    if (parts.length < 3) return;

    final medId = int.tryParse(parts[0]) ?? 0;
    final minutes = int.tryParse(parts[1]) ?? 0;
    final occurrence = int.tryParse(parts[2]) ?? 0;
    final scheduledDate = parts.length >= 4 && parts[3].isNotEmpty ? parts[3] : null;
    final actionId = response.actionId;

    if (actionId != null) {
      _dispatch(actionId, medId, minutes, occurrence, scheduledDate);
    }
  }

  // NotificationService sınıfına eklenecek metod:
  Future<void> showInstantTestNotification(Medicine m) async {
    final s = _strings;
    final details = _details(m.id, m.times.isNotEmpty ? m.times[0] : 0, 0);
    
    final body = [
      '${m.name}${m.dose.isNotEmpty ? ' – ${m.dose}' : ''}',
      if (m.meal != 0) s.mealLabel(m.meal),
    ].join(' • ');

    await _plugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      s.notifTitle,
      body,
      details,
      payload: '${m.id}|${m.times.isNotEmpty ? m.times[0] : 0}|0',
    );
  }

  Future<void> requestPermission() async {
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await android?.requestNotificationsPermission();
    await _plugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);
  }

  Future<void> requestExactAlarmOnce() async {
    try {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      if (android == null) return;
      if (await android.canScheduleExactNotifications() ?? true) return;
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool('exact_asked_v1') ?? false) return;
      await prefs.setBool('exact_asked_v1', true);
      await android.requestExactAlarmsPermission();
    } catch (_) {}
  }

  static const _idBlock = 10000;
  static const _intervalOccurrences = 10;
  static const _dailyWindowDays = 21;

  int _notifId(Medicine m, int occurrence, int timeIndex) =>
      m.id * _idBlock + occurrence * 100 + timeIndex;

  tz.TZDateTime _at(DateTime day, int minutes) => tz.TZDateTime(
      tz.local, day.year, day.month, day.day, minutes ~/ 60, minutes % 60);

  NotificationDetails _details(int medId, int minutes, int occurrence) {
    final s = _strings;
    final androidActions = <AndroidNotificationAction>[
      AndroidNotificationAction(
        actionTaken,
        s.take,
        showsUserInterface: false,
      )
    ];

    return NotificationDetails(
      android: AndroidNotificationDetails(
        'medicine_channel',
        s.channelName,
        channelDescription: s.channelDesc,
        importance: Importance.high,
        priority: Priority.high,
        actions: androidActions,
      ),
      iOS: const DarwinNotificationDetails(
        categoryIdentifier: 'medicine_category',
      ),
    );
  }

  Future<void> scheduleMedicine(Medicine m) async {
    final s = _strings;
    final body = [
      '${m.name}${m.dose.isNotEmpty ? ' – ${m.dose}' : ''}',
      if (m.meal != 0) s.mealLabel(m.meal),
    ].join(' • ');
    final now = tz.TZDateTime.now(tz.local);
    final today = DateTime(now.year, now.month, now.day);
    final end = m.endDay;

    await scheduleReminders(m);

    // Bitiş tarihi olan ilaçlarda süresiz günlük tekrar kullanma.
    // Uygulama her açıldığında/öne geldiğinde sonraki 10 doz günü yenilenir.
    final oneOffs = m.intervalDays > 1 || end != null;

    if (!oneOffs) {
      for (var i = 0; i < m.times.length; i++) {
        var when = _at(today, m.times[i]);
        if (when.isBefore(now)) when = when.add(const Duration(days: 1));
        await _schedule(
          id: _notifId(m, 0, i),
          title: s.notifTitle,
          body: body,
          when: when,
          details: _details(m.id, m.times[i], 0),
          payload: '${m.id}|${m.times[i]}|0',
          repeatDaily: true,
        );
      }
      return;
    }

    final window = m.intervalDays <= 1 ? _dailyWindowDays : _intervalOccurrences;
    final days = m.nextDueDays(today, window).where(m.isDueOn).toList();  
    for (var o = 0; o < days.length; o++) {
      for (var i = 0; i < m.times.length; i++) {
        final when = _at(days[o], m.times[i]);
        if (when.isBefore(now)) continue;
        await _schedule(
          id: _notifId(m, o, i),
          title: s.notifTitle,
          body: body,
          when: when,
          details: _details(m.id, m.times[i], o),
          payload: '${m.id}|${m.times[i]}|$o|${dateKey(days[o])}',
        );
      }
    }
  }

  Future<void> scheduleReminders(Medicine m) async {
    final s = _strings;
    final endId = m.id * _idBlock + 9001;
    await _plugin.cancel(endId);

    final now = tz.TZDateTime.now(tz.local);
    final today = DateTime(now.year, now.month, now.day);
    final end = m.endDay;
    if (end == null) return;

    var when = _at(DateTime(end.year, end.month, end.day - 1), 9 * 60);
    if (!when.isAfter(now)) {
      final tomorrowMorning = _at(DateTime(today.year, today.month, today.day + 1), 9 * 60);
      when = tomorrowMorning;
    }
    if (daysBetween(end, DateTime(when.year, when.month, when.day)) > 0) return;

    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        'medicine_channel',
        s.channelName,
        channelDescription: s.channelDesc,
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: const DarwinNotificationDetails(),
    );
    final daysUntilEnd = daysBetween(
      DateTime(when.year, when.month, when.day),
      end,
    );
    await _schedule(
      id: endId,
      title: s.endReminderTitle,
      body: daysUntilEnd <= 0 ? s.endsToday(m.name) : s.endsIn(m.name, daysUntilEnd),
      when: when,
      details: details,
      payload: '${m.id}|0|0',
    );
  }

  Future<void> cancelMedicine(Medicine m) async {
    final pending = await _plugin.pendingNotificationRequests();
    for (final p in pending) {
      if (p.id ~/ _idBlock == m.id) await _plugin.cancel(p.id);
    }
  }

  Future<void> cancelAll() => _plugin.cancelAll();

  Future<void> _schedule({
    required int id,
    required String title,
    required String body,
    required tz.TZDateTime when,
    required NotificationDetails details,
    required String payload,
    bool repeatDaily = false,
  }) async {
    Future<void> go(AndroidScheduleMode mode) => _plugin.zonedSchedule(
          id,
          title,
          body,
          when,
          details,
          payload: payload,
          androidScheduleMode: mode,
          matchDateTimeComponents: repeatDaily ? DateTimeComponents.time : null,
        );

    try {
      await go(AndroidScheduleMode.exactAllowWhileIdle);
    } catch (_) {
      await go(AndroidScheduleMode.inexactAllowWhileIdle);
    }
  }
}

String doseDateForAction(int minutes, String? scheduledDate) {
  if (scheduledDate != null) return scheduledDate;
  final now = DateTime.now();
  final nowMinutes = now.hour * 60 + now.minute;
  final day = minutes > nowMinutes
      ? DateTime(now.year, now.month, now.day - 1)
      : DateTime(now.year, now.month, now.day);
  return dateKey(day);
}

@pragma('vm:entry-point')
Future<void> backgroundNotificationResponseHandler(
    NotificationResponse response) async {
  if (response.actionId != NotificationService.actionTaken) return;

  final parts = (response.payload ?? '').split('|');
  if (parts.length < 3) return;
  final medId = int.tryParse(parts[0]);
  final minutes = int.tryParse(parts[1]);
  if (medId == null || minutes == null) return;

  final scheduledDate =
    parts.length >= 4 && parts[3].isNotEmpty ? parts[3] : null;
  final key = '${doseDateForAction(minutes, scheduledDate)}|$medId|$minutes';
  final prefs = await SharedPreferences.getInstance();
  await prefs.reload();
  final taken = prefs.getStringList('taken_v2') ?? <String>[];
  if (!taken.contains(key)) {
    taken.add(key);
    await prefs.setStringList('taken_v2', taken);
  }
}

// ───────────────────────── App ─────────────────────────

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    final prefs = await SharedPreferences.getInstance();
    final savedLocale = prefs.getString('app_locale_v1');
    const supportedLanguageCodes = {
      'tr', 'en', 'de', 'es', 'fr', 'it', 'ru', 'zh', 'ja', 'ar'
    };
    if (savedLocale != null && supportedLanguageCodes.contains(savedLocale)) {
      appLocaleNotifier.value = Locale(savedLocale);
    }
  } catch (_) {}
  await NotificationService.instance.init();
  unawaited(PremiumService.instance.init());
  unawaited(AdService.instance.init());
  runApp(const MedicineApp());
}

ValueNotifier<Locale?> appLocaleNotifier = ValueNotifier<Locale?>(null);

class MedicineApp extends StatelessWidget {
  const MedicineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale?>(
      valueListenable: appLocaleNotifier,
      builder: (context, currentLocale, child) {
        return MaterialApp(
          onGenerateTitle: (context) => AppStrings.of(context).appTitle,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorSchemeSeed: Colors.teal,
            useMaterial3: true,
          ),
          locale: currentLocale,
          localeResolutionCallback: (deviceLocale, supportedLocales) {
            if (deviceLocale == null) return const Locale('en');
            for (final supported in supportedLocales) {
              if (supported.languageCode == deviceLocale.languageCode) {
                return supported;
              }
            }
            return const Locale('en');
          },
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('tr', 'TR'),
            Locale('en', 'US'),
            Locale('de', 'DE'),
            Locale('es', 'ES'),
            Locale('fr', 'FR'),
            Locale('it', 'IT'),
            Locale('ru', 'RU'),
            Locale('zh', 'CN'),
            Locale('ja', 'JP'),
            Locale('ar', 'SA'),
          ],
          home: const HomePage(),
        );
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {
  static const _medsKey = 'medicines_v2';
  static const _takenKey = 'taken_v2';
  static const _nextIdKey = 'next_id_v2';
  static const _dismissedAlertsKey = 'dismissed_alerts_v1';

  static const _center = 10000;
  static const _pageCount = _center * 2 + 1;

  final List<Medicine> _meds = [];
  final Set<String> _taken = {}; 
  final Set<String> _dismissedAlerts = {};
  int _nextId = 1;
  bool _loading = true;
  int _tab = 0;

  late DateTime _today = dateOnly(DateTime.now());
  late final PageController _pageController =
      PageController(initialPage: _center);
  int _pageIndex = _center;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    
    NotificationService.onNotificationAction =
        (actionId, medId, minutes, occurrence, scheduledDate) {
      _handleNotificationAction(actionId, medId, minutes, scheduledDate);
    };

    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _reloadTaken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    if (!mounted) return;
    setState(() {
      _taken
        ..clear()
        ..addAll(prefs.getStringList(_takenKey) ?? []);
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || _loading) return;
    _reloadTaken();
    final now = dateOnly(DateTime.now());
    if (now != _today) {
      setState(() => _today = now);
      if (_pageController.hasClients) _pageController.jumpToPage(_center);
    } else if (mounted) {
      setState(() {});
    }
    // Uygulama yeniden öne geldiğinde sınırlı ileri tarihli bildirimleri yenile.
    _rescheduleAll();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    _dismissedAlerts.addAll(prefs.getStringList(_dismissedAlertsKey) ?? []);
    final raw = prefs.getString(_medsKey);
    if (raw != null) {
      try {
        final decoded = jsonDecode(raw) as List;
        _meds.addAll(decoded.map((e) => Medicine.fromJson(e as Map<String, dynamic>)));
        // Hatırlatma anahtarı kaldırıldı: kayıtlı tüm ilaçlar etkin kabul edilir.
        for (final medicine in _meds) {
          medicine.enabled = true;
        }
      } catch (e, stackTrace) {
        debugPrint('MEDICINE DATA LOAD ERROR: $e');
        debugPrintStack(stackTrace: stackTrace);
      }
      _taken.addAll(prefs.getStringList(_takenKey) ?? []);
      final savedNextId = prefs.getInt(_nextIdKey) ?? 1;

      final maxExistingId = _meds.isEmpty
          ? 0
          : _meds.map((m) => m.id).reduce((a, b) => a > b ? a : b);

      _nextId = savedNextId > maxExistingId
          ? savedNextId
          : maxExistingId + 1;
    } else {
      await NotificationService.instance.cancelAll();
    }
    // Hatırlatma anahtarı kaldırıldığı için eski kayıtların etkin durumu da güncellenir.
    await _save();
    setState(() => _loading = false);
    final queued = List.of(NotificationService.pendingActions);
    NotificationService.pendingActions.clear();
    for (final a in queued) {
      _handleNotificationAction(a.$1, a.$2, a.$3, a.$5);
    }
    _rescheduleAll();
    await _maybeShowDisclaimer();
    NotificationService.instance.requestPermission();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _medsKey, jsonEncode(_meds.map((e) => e.toJson()).toList()));
    await prefs.setStringList(_takenKey, _taken.toList());
    await prefs.setInt(_nextIdKey, _nextId);
  }

  Future<void> _rescheduleAll() async {
    await NotificationService.instance.cancelAll();

    for (final m in _meds) {
      try {
        await NotificationService.instance.scheduleMedicine(m);

        debugPrint(
          'NOTIFICATION SCHEDULED: ${m.name} | ID: ${m.id} | TIMES: ${m.times}',
        );
      } catch (e, stackTrace) {
        debugPrint(
          'NOTIFICATION ERROR: ${m.name} | ID: ${m.id} | ERROR: $e',
        );
        debugPrintStack(stackTrace: stackTrace);
      }
    }
  }

  // ───────── Uyarı / Gizlilik / Premium / Yardım diyalogları ─────────

  static const _disclaimerKey = 'disclaimer_ok_v1';

  Future<void> _maybeShowDisclaimer() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_disclaimerKey) ?? false) return;
    if (!mounted) return;
    await _showDisclaimer(firstRun: true);
    await prefs.setBool(_disclaimerKey, true);
  }

  Future<void> _showDisclaimer({bool firstRun = false}) {
    final s = AppStrings.of(context);
    return showDialog<void>(
      context: context,
      barrierDismissible: !firstRun,
      builder: (dialogContext) => PopScope(
        canPop: !firstRun,
        child: AlertDialog(
          icon: const Icon(Icons.health_and_safety_outlined),
          title: Text(s.disclaimerTitle),
          content: SingleChildScrollView(child: Text(s.disclaimerBody)),
          actions: [
            TextButton(
              onPressed: () => _openUrl(kPrivacyPolicyUrl),
              child: Text(s.privacyPolicy),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(s.disclaimerAccept),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showNotifHelp() {
    final s = AppStrings.of(context);
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.notifications_active_outlined),
        title: Text(s.notifHelpTitle),
        content: SingleChildScrollView(child: Text(s.notifHelpBody)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(s.closeBtn),
          ),
        ],
      ),
    );
  }

  Future<void> _openUrl(String url) async {
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {}
  }

  Future<void> _showPaywall() {
    final s = AppStrings.of(context);
    final premium = PremiumService.instance;
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.workspace_premium),
        title: Text(s.paywallTitle),
        content: ValueListenableBuilder<bool>(
          valueListenable: premium.isPremium,
          builder: (_, isPremium, __) {
            if (isPremium) return Text(s.premiumActiveText);
            return ValueListenableBuilder<String?>(
              valueListenable: premium.priceText,
              builder: (_, price, __) {
                final body =
                    '${s.paywallBody(PremiumService.freeMedicineLimit)}\n\n${s.removeAdsNote}';
                return Text(price == null ? '$body\n\n${s.storeUnavailable}' : body);
              },
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () => premium.restore(),
            child: Text(s.restorePurchases),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(s.closeBtn),
          ),
          ValueListenableBuilder<bool>(
            valueListenable: premium.isPremium,
            builder: (_, isPremium, __) {
              if (isPremium) return const SizedBox.shrink();
              return ValueListenableBuilder<String?>(
                valueListenable: premium.priceText,
                builder: (_, price, __) => FilledButton(
                  onPressed: price == null ? null : () => premium.buy(),
                  child: Text(s.buyFor(price ?? '…')),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  DateTime? _nextReminderFor(Medicine medicine) {
    final now = DateTime.now();
    final today = dateOnly(now);
    final maxDays = medicine.intervalDays > 1 ? medicine.intervalDays + 1 : 2;
    final sortedTimes = List<int>.of(medicine.times)..sort();
    for (var offset = 0; offset <= maxDays; offset++) {
      final day = DateTime(today.year, today.month, today.day + offset);
      if (!medicine.isDueOn(day)) continue;
      for (final minutes in sortedTimes) {
        final candidate = DateTime(day.year, day.month, day.day, minutes ~/ 60, minutes % 60);
        if (candidate.isAfter(now)) return candidate;
      }
    }
    return null;
  }

Future<void> _addMedicine() async {
  if (!PremiumService.instance.isPremium.value &&
      _meds.length >= PremiumService.freeMedicineLimit) {
    await _showPaywall();
    return;
  }
  final result = await showDialog<MedicineDialogResult>(
    context: context,
    builder: (_) => MedicineDialog(newId: _nextId),
  );
  final medicine = result?.medicine;
  if (medicine == null) return;

  _nextId++;
  setState(() => _meds.add(medicine));
  await _save();
  await _scheduleSafely(medicine);

  if (!mounted) return;
  _showReminderSummary(medicine);
  NotificationService.instance.requestExactAlarmOnce();
}

Future<void> _scheduleSafely(Medicine m) async {
  try {
    await NotificationService.instance.scheduleMedicine(m);
  } catch (e, stackTrace) {
    debugPrint('NOTIFICATION ERROR: ${m.name} | ID: ${m.id} | ERROR: $e');
    debugPrintStack(stackTrace: stackTrace);
  }
}

void _showReminderSummary(Medicine medicine) {
  final next = _nextReminderFor(medicine);
  final s = AppStrings.of(context);
  final today = dateOnly(DateTime.now());
  final reminderDay = next == null ? null : dateOnly(next);
  final message = next == null
      ? s.noUpcomingReminder
      : reminderDay == today
          ? s.firstReminderToday(timeLabel(next.hour * 60 + next.minute))
          : reminderDay == today.add(const Duration(days: 1))
              ? s.firstReminderTomorrow(timeLabel(next.hour * 60 + next.minute))
              : s.firstReminderOn(
                  MaterialLocalizations.of(context).formatMediumDate(next),
                  timeLabel(next.hour * 60 + next.minute),
                );
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}


  Future<void> _deleteMedicine(Medicine m) async {
    setState(() {
      _meds.remove(m);
      _taken.removeWhere((k) => k.split('|')[1] == m.id.toString());
    });
    await NotificationService.instance.cancelMedicine(m);
    await _save();
  }

  Future<void> _confirmDeleteMedicine(Medicine medicine) async {
    final s = AppStrings.of(context);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(s.deleteMedicine),
        content: Text(s.deleteConfirmation),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(s.cancel),
          ),
          FilledButton.tonal(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(s.deleteMedicine),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await _deleteMedicine(medicine);
    }
  }

  Future<void> _setTaken(String key, bool value) async {
    setState(() {
      if (value) {
        _taken.add(key);
      } else {
        _taken.remove(key);
      }
    });
    await _save();
  }

  void _handleNotificationAction(
      String actionId, int medId, int minutes, String? scheduledDate) async {
    if (_loading) {
      NotificationService.pendingActions.add(
        (actionId, medId, minutes, 0, scheduledDate),
      );
      return;
    }

    final medMatches = _meds.where((m) => m.id == medId);
    if (medMatches.isEmpty) return;

    final doseDate = scheduledDate ?? dateKey(dateOnly(DateTime.now()));
    final doseKeyStr = '$doseDate|$medId|$minutes';

    if (actionId == NotificationService.actionTaken) {
      if (!_taken.contains(doseKeyStr)) {
        await _setTaken(doseKeyStr, true);
      }

      if (!mounted) return;

      setState(() {
        _tab = 0;
        _today = dateOnly(DateTime.now());
        _pageIndex = _center;
      });

      if (_pageController.hasClients) {
        _pageController.jumpToPage(_center);
      }
    }
  }

  DateTime _dayForIndex(int i) =>
      DateTime(_today.year, _today.month, _today.day + (i - _center));

  void _goTo(int index) {
    if (index < 0 || index >= _pageCount || !_pageController.hasClients) return;
    if ((index - _pageIndex).abs() > 3) {
      _pageController.jumpToPage(index);
    } else {
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dayForIndex(_pageIndex),
      firstDate: _dayForIndex(0),
      lastDate: _dayForIndex(_pageCount - 1),
    );
    if (picked != null) _goTo(_center + daysBetween(_today, picked));
  }

  Future<void> _openEditDialog(BuildContext context, Medicine medicine) async {
    final result = await showDialog<MedicineDialogResult>(
      context: context,
      builder: (context) => MedicineDialog(existingMedicine: medicine),
    );
    if (result == null) return;
    if (result.deleted) {
      await _deleteMedicine(medicine);
      return;
    }
    final updated = result.medicine;
    if (updated == null) return;

    await NotificationService.instance.cancelMedicine(medicine);
    setState(() {
      final index = _meds.indexWhere((m) => m.id == updated.id);
      if (index != -1) _meds[index] = updated;
    });
    await _save();
    await _scheduleSafely(updated);

    if (!mounted) return;
    _showReminderSummary(updated);
  }

  List<Dose> _dosesFor(DateTime day) {
    final list = <Dose>[];
    for (final m in _meds) {
      if (!m.isDueOn(day)) continue;
      for (final t in m.times) {
        list.add(Dose(m, t));
      }
    }
    list.sort((a, b) => a.minutes.compareTo(b.minutes));
    return list;
  }

  String _doseKey(String day, Dose d) => '$day|${d.med.id}|${d.minutes}';

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(_tab == 0 ? s.dailyDoses : (_tab == 1 ? s.myMedicines : s.settings)),
        actions: [
          if (_tab == 0 && _pageIndex != _center)
            TextButton.icon(
              onPressed: () => _goTo(_center),
              icon: const Icon(Icons.today),
              label: Text(s.today),
            ),
        ],
      ),
      floatingActionButton: _tab == 2
          ? null
          : FloatingActionButton.extended(
              onPressed: _addMedicine,
              icon: const Icon(Icons.add),
              label: Text(s.addMedicine),
            ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AdBanner(),
            NavigationBar(
              selectedIndex: _tab,
              onDestinationSelected: (i) => setState(() => _tab = i),
              destinations: [
                NavigationDestination(icon: const Icon(Icons.today), label: s.navDaily),
                NavigationDestination(
                    icon: const Icon(Icons.medication), label: s.navMedicines),
                NavigationDestination(icon: const Icon(Icons.settings), label: s.settings),
              ],
            ),
          ],
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : IndexedStack(
              index: _tab,
              children: [_buildDailyTab(s), _buildMedicinesTab(s), _buildSettingsTab(s)],
            ),
    );
  }

  Widget _buildDailyTab(AppStrings s) {
    final diff = _pageIndex - _center;
    final relative = diff == 0
        ? s.today
        : diff == -1
            ? s.yesterday
            : diff == 1
                ? s.tomorrow
                : null;

    return Column(
      children: [
        _buildAlerts(),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: () => _goTo(_pageIndex - 1),
            ),
            Expanded(
              child: InkWell(
                onTap: _pickDate,
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    children: [
                      Text(
                        s.prettyDate(_dayForIndex(_pageIndex)),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      if (relative != null)
                        Text(
                          relative,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                    ],
                  ),
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: () => _goTo(_pageIndex + 1),
            ),
          ],
        ),
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            itemCount: _pageCount,
            onPageChanged: (i) => setState(() => _pageIndex = i),
            itemBuilder: (_, i) => _buildDay(s, _dayForIndex(i)),
          ),
        ),
      ],
    );
  }

  Widget _buildDay(AppStrings s, DateTime day) {
    final doses = _dosesFor(day);
    if (doses.isEmpty) {
      if (_meds.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.medication_outlined, size: 52),
                const SizedBox(height: 16),
                Text(s.noMedicine, textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: _addMedicine,
                  icon: const Icon(Icons.add),
                  label: Text(s.addFirstMedicine),
                ),
              ],
            ),
          ),
        );
      }
      return Center(child: Text(s.noDoses));
    }

    final key = dateKey(day);
    final isPast = day.isBefore(_today);
    final isFuture = day.isAfter(_today);
    final isToday = !isPast && !isFuture;
    final now = DateTime.now();
    final nowMinutes = now.hour * 60 + now.minute;
    final errorColor = Theme.of(context).colorScheme.error;

    final takenCount =
        doses.where((d) => _taken.contains(_doseKey(key, d))).length;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.takenOf(takenCount, doses.length)),
              const SizedBox(height: 6),
              LinearProgressIndicator(value: takenCount / doses.length),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(bottom: 90),
            itemCount: doses.length,
            itemBuilder: (_, i) {
              final d = doses[i];
              final k = _doseKey(key, d);
              final taken = _taken.contains(k);
              final overdue =
                  !taken && (isPast || (isToday && d.minutes < nowMinutes));

              final parts = <String>[
                if (d.med.dose.isNotEmpty) d.med.dose,
                if (d.med.meal != 0) s.mealLabel(d.med.meal),
                if (overdue) (isPast ? s.missed : s.notTakenYet),
                if (isFuture) s.notYetTime,
              ];

              return CheckboxListTile(
                value: taken,
                onChanged: isFuture ? null : (v) => _setTaken(k, v ?? false),
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(
                  '${timeLabel(d.minutes)}   ${d.med.name}',
                  style: TextStyle(
                    decoration: taken ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: parts.isEmpty
                    ? null
                    : Text(
                        parts.join(' • '),
                        style: overdue ? TextStyle(color: errorColor) : null,
                      ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMedicinesTab(AppStrings s) {
    if (_meds.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(s.noMedicine),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _addMedicine,
              icon: const Icon(Icons.add),
              label: Text(s.addFirstMedicine),
            ),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 100),
      itemCount: _meds.length,
      itemBuilder: (_, i) {
        final m = _meds[i];
        return ListTile(
        minVerticalPadding: 12,
        onTap: () => _openEditDialog(context, m),
        title: Text(
          m.name,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        subtitle: _medicineSubtitle(m),
        trailing: IconButton(
          tooltip: s.deleteMedicine,
          icon: Icon(
            Icons.delete_outline,
            color: Theme.of(context).colorScheme.error,
          ),
          onPressed: () => _confirmDeleteMedicine(m),
        ),
      );
      },
    );
  }

  Widget _medicineSubtitle(Medicine m) {
    final s = AppStrings.of(context);
    final loc = MaterialLocalizations.of(context);
    final errorColor = Theme.of(context).colorScheme.error;

    final end = m.endDay;
    final daysLeft = end == null ? null : daysBetween(_today, end);
    final ended = daysLeft != null && daysLeft < 0;

    final schedule = [
      if (m.intervalDays > 1) s.everyNDays(m.intervalDays),
      if (m.meal != 0) s.mealLabel(m.meal),
    ];
    final endText = end == null
        ? null
        : (ended ? s.endedLabel : s.endsOn(loc.formatMediumDate(end)));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (m.dose.isNotEmpty) Text(m.dose),
        Text(m.times.map(timeLabel).join(', ')),
        if (schedule.isNotEmpty) Text(schedule.join(' • ')),
        if (endText != null)
          Text(endText,
              style: (ended || (daysLeft ?? 99) <= 1)
                  ? TextStyle(color: errorColor)
                  : null),
      ],
    );
  }

Future<void> _dismissAlerts(List<String> keys) async {
  setState(() => _dismissedAlerts.addAll(keys));
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_dismissedAlertsKey, _dismissedAlerts.toList());
  } catch (_) {}
}

Widget _buildAlerts() {
  final s = AppStrings.of(context);
  final keys = <String>[];
  final messages = <String>[];
  for (final m in _meds) {
    final end = m.endDay;
    if (end == null) continue;
    final daysLeft = daysBetween(_today, end);
    if (daysLeft < 0 || daysLeft > 1) continue;
    final key = '${m.id}|${m.endDate}';
    if (_dismissedAlerts.contains(key)) continue;
    keys.add(key);
    messages.add(
        daysLeft == 0 ? s.endsToday(m.name) : s.endsIn(m.name, daysLeft));
  }
  if (messages.isEmpty) return const SizedBox.shrink();

  final scheme = Theme.of(context).colorScheme;
  return Card(
    margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
    color: scheme.errorContainer,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 4, 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Icon(Icons.warning_amber_rounded,
                color: scheme.onErrorContainer),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                messages.join('\n'),
                style: TextStyle(color: scheme.onErrorContainer),
              ),
            ),
          ),
          IconButton(
            tooltip: s.closeBtn,
            icon: Icon(Icons.close, color: scheme.onErrorContainer),
            onPressed: () => _dismissAlerts(keys),
          ),
        ],
      ),
    ),
  );
}

  Widget _buildSettingsTab(AppStrings s) {
  const supported = ['tr', 'en', 'de', 'es', 'fr', 'it', 'ru', 'zh', 'ja', 'ar'];
  final systemLanguage = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
  final selectedLanguage = appLocaleNotifier.value?.languageCode ??
      (supported.contains(systemLanguage) ? systemLanguage : 'en');
  return ListView(
    children: [
      ListTile(
        leading: const Icon(Icons.language),
        title: Text(s.language),
        trailing: DropdownButton<String>(
          value: selectedLanguage,
          items: const [
            DropdownMenuItem(value: 'tr', child: Text('Türkçe')),
            DropdownMenuItem(value: 'en', child: Text('English')),
            DropdownMenuItem(value: 'de', child: Text('Deutsch')),
            DropdownMenuItem(value: 'es', child: Text('Español')),
            DropdownMenuItem(value: 'fr', child: Text('Français')),
            DropdownMenuItem(value: 'it', child: Text('Italiano')),
            DropdownMenuItem(value: 'ru', child: Text('Русский')),
            DropdownMenuItem(value: 'zh', child: Text('中文')),
            DropdownMenuItem(value: 'ja', child: Text('日本語')),
            DropdownMenuItem(value: 'ar', child: Text('العربية')),
          ],
          onChanged: (langCode) async {
            if (langCode == null) return;
            appLocaleNotifier.value = Locale(langCode);
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString('app_locale_v1', langCode);
          },
        ),
      ),
      ValueListenableBuilder<bool>(
        valueListenable: PremiumService.instance.isPremium,
        builder: (_, isPremium, __) => ListTile(
          leading: const Icon(Icons.workspace_premium),
          title: Text(s.premiumTitle),
          subtitle: Text(isPremium
              ? s.premiumActiveText
              : s.premiumInactiveSubtitle(PremiumService.freeMedicineLimit)),
          onTap: isPremium ? null : _showPaywall,
        ),
      ),
      ListTile(
        leading: const Icon(Icons.notifications_active_outlined),
        title: Text(s.notifHelpTitle),
        onTap: _showNotifHelp,
      ),
      ListTile(
        leading: const Icon(Icons.health_and_safety_outlined),
        title: Text(s.disclaimerTitle),
        onTap: () => _showDisclaimer(),
      ),
      ListTile(
        leading: const Icon(Icons.privacy_tip_outlined),
        title: Text(s.privacyPolicy),
        onTap: () => _openUrl(kPrivacyPolicyUrl),
      ),
      ValueListenableBuilder<bool>(
        valueListenable: AdService.instance.privacyOptionsRequired,
        builder: (_, required, __) => required
            ? ListTile(
                leading: const Icon(Icons.ads_click),
                title: Text(s.adPrivacyOptions),
                onTap: AdService.instance.showPrivacyOptions,
              )
            : const SizedBox.shrink(),
      ),
    ],
  );
}

}

