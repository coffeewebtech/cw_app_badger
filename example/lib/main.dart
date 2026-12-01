import 'package:material_ui/material_ui.dart';
import 'package:cw_app_badger/cw_app_badger.dart';

void main() {
  runApp(const MyApp());
}

/// Minimal example host for [CwAppBadger].
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool? _supported;
  int _count = 0;
  String? _error;

  @override
  void initState() {
    super.initState();
    _refreshSupport();
  }

  Future<void> _refreshSupport() async {
    try {
      final supported = await CwAppBadger.isAppBadgeSupported();
      if (!mounted) return;
      setState(() {
        _supported = supported;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    }
  }

  Future<void> _setBadge(int count) async {
    try {
      await CwAppBadger.updateBadgeCount(count);
      if (!mounted) return;
      setState(() {
        _count = count;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    }
  }

  Future<void> _clearBadge() async {
    try {
      await CwAppBadger.removeBadge();
      if (!mounted) return;
      setState(() {
        _count = 0;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('cw_app_badger example')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Supported: ${_supported ?? '…'}'),
              Text('Badge count: $_count'),
              if (_error != null) Text('Error: $_error'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => _setBadge(_count + 1),
                child: const Text('Increment badge'),
              ),
              ElevatedButton(
                onPressed: _clearBadge,
                child: const Text('Clear badge'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
