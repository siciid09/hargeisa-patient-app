import 'dart:math';

import 'package:flutter/material.dart';
import 'package:hargeisa_app/lib/core/localization/app_localization.dart';
import 'package:hargeisa_app/lib/core/network/api_client.dart';
import 'package:hargeisa_app/lib/core/network/api_exception.dart';
import 'package:url_launcher/url_launcher.dart';

const _green = Color(0xFF009E49);
const _muted = Color(0xFF687780);

/// The hospital phone for the call button (owner decision 6: everyone has a
/// call button). Set when the app is built: --dart-define=HOSPITAL_PHONE=+252...
/// PLACEHOLDER until the hospital gives its number (owner, 2026-12-06): the
/// dialer only opens with the number filled in; nothing is called by itself.
const String placeholderHospitalPhone = '+252000000000';
const String hospitalPhone = String.fromEnvironment('HOSPITAL_PHONE', defaultValue: placeholderHospitalPhone);
bool get hospitalPhoneIsPlaceholder => hospitalPhone == placeholderHospitalPhone;

/// Opens the phone's dialer with the hospital number.
Future<void> callHospital(BuildContext context) async {
  final messenger = ScaffoldMessenger.of(context);
  bool ok = false;
  try {
    ok = await launchUrl(Uri(scheme: 'tel', path: hospitalPhone));
  } catch (_) {
    ok = false;
  }
  if (!ok) messenger.showSnackBar(SnackBar(content: Text(hospitalPhone)));
}

/// Owner decision 6: a linked patient can ask for an ambulance in the app
/// (POST /patients/me/ambulance-requests) and follow their requests.
/// The request goes to Ambulance / Transport, Requests, in the HMS.
class AmbulanceRequestPage extends StatefulWidget {
  const AmbulanceRequestPage({super.key, required this.apiClient});
  final ApiClient apiClient;

  @override
  State<AmbulanceRequestPage> createState() => _AmbulanceRequestPageState();
}

class _AmbulanceRequestPageState extends State<AmbulanceRequestPage> {
  final _form = GlobalKey<FormState>();
  final _reason = TextEditingController();
  final _pickup = TextEditingController();
  final _phone = TextEditingController();
  final _notes = TextEditingController();
  String _priority = 'emergency';

  /// One key per request: pressing Send twice (or a retry after a lost
  /// answer) never makes a second ambulance request.
  String _key = _newKey();

  List<Map<String, dynamic>> _requests = [];
  bool _loading = true;
  bool _sending = false;
  bool _notLinked = false;
  String? _error;

  static String _newKey() {
    final r = Random.secure();
    return 'app-amb-${List.generate(16, (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0')).join()}';
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _reason.dispose();
    _pickup.dispose();
    _phone.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final response = await widget.apiClient.get<List<Map<String, dynamic>>>(
        '/patients/me/ambulance-requests',
        dataParser: (json) => json is List ? json.whereType<Map>().map((m) => Map<String, dynamic>.from(m)).toList() : <Map<String, dynamic>>[],
      );
      _requests = response.data ?? [];
      _notLinked = false;
      _error = null;
    } on ApiException catch (e) {
      _requests = [];
      _notLinked = e.isNotFound;
      _error = e.isNotFound ? null : e.message;
    } catch (_) {
      _error = 'network';
    }
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _send() async {
    final l10n = context.l10n;
    if (!(_form.currentState?.validate() ?? false)) return;
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      await widget.apiClient.post<dynamic>(
        '/patients/me/ambulance-requests',
        headers: {'Idempotency-Key': _key},
        body: {
          'reason': _reason.text.trim(),
          'pickupLocation': _pickup.text.trim(),
          if (_phone.text.trim().isNotEmpty) 'callerPhone': _phone.text.trim(),
          'priority': _priority,
          if (_notes.text.trim().isNotEmpty) 'notes': _notes.text.trim(),
        },
      );
      if (!mounted) return;
      _key = _newKey();
      _reason.clear();
      _notes.clear();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.t('ambulance.sent'))));
      await _load();
    } on ApiException catch (e) {
      setState(() => _error = e.message);
    } catch (_) {
      setState(() => _error = 'network');
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  String _date(dynamic iso) {
    final d = iso == null ? null : DateTime.tryParse('$iso')?.toLocal();
    if (d == null) return '';
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(d.day)}/${two(d.month)} ${two(d.hour)}:${two(d.minute)}';
  }

  /// What happened to the request, latest step first.
  String _progress(Map<String, dynamic> r) {
    final l10n = context.l10n;
    if (r['completedAt'] != null) return '${l10n.t('ambulance.completed')} ${_date(r['completedAt'])}';
    if (r['arrivedAtHospitalAt'] != null) return '${l10n.t('ambulance.atHospital')} ${_date(r['arrivedAtHospitalAt'])}';
    if (r['arrivedAtPickupAt'] != null) return '${l10n.t('ambulance.arrived')} ${_date(r['arrivedAtPickupAt'])}';
    if (r['dispatchedAt'] != null) {
      final plate = r['vehiclePlate'] == null ? '' : ' (${r['vehiclePlate']})';
      return '${l10n.t('ambulance.onTheWay')}$plate ${_date(r['dispatchedAt'])}';
    }
    if (r['status'] == 'cancelled') return l10n.t('ambulance.cancelled');
    return l10n.t('ambulance.waiting');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final children = <Widget>[
      Card(
        color: const Color(0xFFFFEBEE),
        child: ListTile(
          leading: const Icon(Icons.phone_in_talk_rounded, color: Color(0xFFC62828)),
          title: Text(l10n.t('ambulance.callFirst'), style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(hospitalPhone),
          trailing: FilledButton(
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFFC62828)),
            onPressed: () => callHospital(context),
            child: Text(l10n.t('appointments.callHospital')),
          ),
        ),
      ),
      const SizedBox(height: 12),
    ];

    if (_loading) {
      children.add(const Padding(padding: EdgeInsets.all(32), child: Center(child: CircularProgressIndicator())));
    } else if (_notLinked) {
      children.add(NotLinkedCard(onLink: () async {
        final linked = await Navigator.of(context).push<bool>(MaterialPageRoute(builder: (_) => LinkRecordPage(apiClient: widget.apiClient)));
        if (linked == true) _load();
      }));
    } else {
      children.add(Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.t('ambulance.formTitle'), style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            TextFormField(
              controller: _reason,
              maxLength: 1000,
              minLines: 2,
              maxLines: 4,
              decoration: InputDecoration(labelText: l10n.t('ambulance.reason'), hintText: l10n.t('ambulance.reasonHint'), border: const OutlineInputBorder()),
              validator: (v) => (v ?? '').trim().isEmpty ? l10n.t('ambulance.reasonRequired') : null,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _pickup,
              maxLength: 500,
              minLines: 2,
              maxLines: 3,
              decoration: InputDecoration(labelText: l10n.t('ambulance.pickup'), hintText: l10n.t('ambulance.pickupHint'), border: const OutlineInputBorder()),
              validator: (v) => (v ?? '').trim().isEmpty ? l10n.t('ambulance.pickupRequired') : null,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: l10n.t('ambulance.phone'), border: const OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            Text(l10n.t('ambulance.howUrgent')),
            const SizedBox(height: 6),
            SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'emergency', label: Text(l10n.t('ambulance.emergency'))),
                ButtonSegment(value: 'urgent', label: Text(l10n.t('ambulance.urgent'))),
                ButtonSegment(value: 'routine', label: Text(l10n.t('ambulance.routine'))),
              ],
              selected: {_priority},
              onSelectionChanged: (s) => setState(() => _priority = s.first),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notes,
              maxLength: 2000,
              maxLines: 3,
              decoration: InputDecoration(labelText: l10n.t('ambulance.notes'), border: const OutlineInputBorder()),
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(_error == 'network' ? l10n.t('errors.network') : _error!, style: TextStyle(color: Colors.red.shade800)),
            ],
            const SizedBox(height: 12),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: const Color(0xFFC62828), minimumSize: const Size.fromHeight(52)),
              onPressed: _sending ? null : _send,
              icon: const Icon(Icons.local_shipping_rounded),
              label: Text(_sending ? l10n.t('common.loading') : l10n.t('ambulance.send')),
            ),
          ],
        ),
      ));
      children.add(const SizedBox(height: 24));
      children.add(Text(l10n.t('ambulance.myRequests'), style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)));
      if (_requests.isEmpty) {
        children.add(Padding(padding: const EdgeInsets.symmetric(vertical: 16), child: Text(l10n.t('ambulance.noRequests'), style: const TextStyle(color: _muted))));
      }
      for (final r in _requests) {
        children.add(Card(
          child: ListTile(
            leading: const Icon(Icons.local_shipping_outlined, color: Color(0xFFC62828)),
            title: Text('${r['requestNumber'] ?? ''}  ${_date(r['requestedAt'])}', style: const TextStyle(fontWeight: FontWeight.w700)),
            subtitle: Text([_progress(r), if (r['pickupLocation'] != null) '${r['pickupLocation']}'].join('\n')),
          ),
        ));
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.t('ambulance.title'))),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(padding: const EdgeInsets.all(16), children: children),
      ),
    );
  }
}

/// Owner decision 1 (2026-12-05): an existing app login links to its hospital
/// record with the one-time code from reception (POST /patients/me/link).
class LinkRecordPage extends StatefulWidget {
  const LinkRecordPage({super.key, required this.apiClient});
  final ApiClient apiClient;

  @override
  State<LinkRecordPage> createState() => _LinkRecordPageState();
}

class _LinkRecordPageState extends State<LinkRecordPage> {
  final _code = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    final normalized = _code.text.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
    if (normalized.isEmpty) {
      setState(() => _error = l10n.t('validation.codeRequired'));
      return;
    }
    if (normalized.length != 8) {
      setState(() => _error = l10n.t('validation.codeFormat'));
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.apiClient.post<dynamic>('/patients/me/link', body: {'code': _code.text.trim()});
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.t('link.linked'))));
      Navigator.of(context).pop(true);
    } on ApiException catch (e) {
      setState(() => _error = e.message);
    } catch (_) {
      setState(() => _error = l10n.t('errors.network'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.t('link.title'))),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(l10n.t('link.subtitle'), style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(l10n.t('link.help'), style: const TextStyle(color: _muted)),
          const SizedBox(height: 20),
          TextField(
            controller: _code,
            textCapitalization: TextCapitalization.characters,
            autocorrect: false,
            enableSuggestions: false,
            onSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              labelText: l10n.t('auth.receptionCode'),
              hintText: l10n.t('auth.receptionCodeHint'),
              errorText: _error,
              border: const OutlineInputBorder(),
              prefixIcon: const Icon(Icons.verified_user_outlined),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: _green, minimumSize: const Size.fromHeight(52)),
            onPressed: _busy ? null : _submit,
            child: Text(_busy ? l10n.t('common.loading') : l10n.t('link.button')),
          ),
          const SizedBox(height: 12),
          Text(l10n.t('auth.noCodeYet'), style: const TextStyle(color: _muted)),
        ],
      ),
    );
  }
}

/// A short card for screens that need a linked record.
class NotLinkedCard extends StatelessWidget {
  const NotLinkedCard({super.key, required this.onLink});
  final VoidCallback onLink;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      margin: const EdgeInsets.all(18),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.link_rounded, color: _green, size: 36),
            const SizedBox(height: 10),
            Text(l10n.t('link.notLinked'), style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(l10n.t('link.help'), style: const TextStyle(color: _muted)),
            const SizedBox(height: 14),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: _green),
              onPressed: onLink,
              icon: const Icon(Icons.verified_user_outlined),
              label: Text(l10n.t('link.title')),
            ),
          ],
        ),
      ),
    );
  }
}

/// Owner decision 5: receipts first, bills later (GET /patients/me/receipts).
class ReceiptsPage extends StatefulWidget {
  const ReceiptsPage({super.key, required this.apiClient});
  final ApiClient apiClient;

  @override
  State<ReceiptsPage> createState() => _ReceiptsPageState();
}

class _ReceiptsPageState extends State<ReceiptsPage> {
  List<Map<String, dynamic>> _rows = [];
  bool _loading = true;
  bool _notLinked = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final response = await widget.apiClient.get<List<Map<String, dynamic>>>(
        '/patients/me/receipts',
        dataParser: (json) => json is List ? json.whereType<Map>().map((m) => Map<String, dynamic>.from(m)).toList() : <Map<String, dynamic>>[],
      );
      _rows = response.data ?? [];
      _notLinked = false;
    } on ApiException catch (e) {
      _rows = [];
      _notLinked = e.isNotFound;
      if (!e.isNotFound) _error = e.message;
    } catch (_) {
      _error = 'network';
    }
    if (mounted) setState(() => _loading = false);
  }

  String _date(String? iso) {
    final d = iso == null ? null : DateTime.tryParse(iso)?.toLocal();
    if (d == null) return '';
    String two(int v) => v.toString().padLeft(2, '0');
    return '${two(d.day)}/${two(d.month)}/${d.year} ${two(d.hour)}:${two(d.minute)}';
  }

  String _money(dynamic amount, dynamic currency) {
    final n = amount is num ? amount : num.tryParse('$amount') ?? 0;
    return '${currency ?? ''} ${n.toStringAsFixed(2)}'.trim();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    Widget body;
    if (_loading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (_notLinked) {
      body = ListView(children: [
        NotLinkedCard(onLink: () async {
          final linked = await Navigator.of(context).push<bool>(MaterialPageRoute(builder: (_) => LinkRecordPage(apiClient: widget.apiClient)));
          if (linked == true) _load();
        }),
      ]);
    } else if (_error != null) {
      body = ListView(padding: const EdgeInsets.all(24), children: [
        Text(_error == 'network' ? l10n.t('errors.network') : _error!),
        const SizedBox(height: 12),
        OutlinedButton(onPressed: _load, child: Text(l10n.t('common.tryAgain'))),
      ]);
    } else {
      body = ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.t('billing.billsLater'), style: const TextStyle(color: _muted)),
          const SizedBox(height: 12),
          if (_rows.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Center(child: Text(l10n.t('billing.noReceipts'))),
            ),
          for (final r in _rows)
            Card(
              child: ListTile(
                leading: Icon(r['cancelled'] == true ? Icons.block_rounded : Icons.receipt_long_rounded,
                    color: r['cancelled'] == true ? Colors.red.shade700 : _green),
                title: Text('${r['receiptNumber'] ?? l10n.t('billing.receipt')}  ·  ${_money(r['amount'], r['currency'])}',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      decoration: r['cancelled'] == true ? TextDecoration.lineThrough : null,
                    )),
                subtitle: Text([
                  _date('${r['paidAt']}'),
                  if (r['method'] != null) '${l10n.t('billing.method')}: ${r['method']}',
                  if (r['invoiceNumber'] != null) '${l10n.t('billing.invoice')}: ${r['invoiceNumber']}',
                  if (r['cancelled'] == true) l10n.t('billing.cancelledReceipt'),
                ].join('\n')),
              ),
            ),
        ],
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n.t('billing.receipts'))),
      body: RefreshIndicator(onRefresh: _load, child: body),
    );
  }
}
