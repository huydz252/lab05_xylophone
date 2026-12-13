import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

void main() => runApp(const XylophoneApp());

class XylophoneApp extends StatelessWidget {
  const XylophoneApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Xylophone',
    theme: ThemeData.dark(),
    home: const XylophonePage(),
  );
}

class XylophonePage extends StatefulWidget {
  const XylophonePage({super.key});
  @override
  State<XylophonePage> createState() => _XylophonePageState();
}

class _XylophonePageState extends State<XylophonePage> {
  final List<AudioPool> _pools = [];
  bool _ready = false;
  String? _error;
  static const _colors = [
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.teal,
    Colors.blue,
    Colors.purple,
  ];
  static const _notes = [
    'Đô • C',
    'Rê • D',
    'Mi • E',
    'Fa • F',
    'Sol • G',
    'La • A',
    'Si • B',
  ];
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      for (var n = 1; n <= 7; n++) {
        final pool = await AudioPool.createFromAsset(
          path: 'note$n.wav',
          maxPlayers: 4,
        );
        if (!mounted) {
          await pool.dispose();
          return;
        }
        _pools.add(pool);
      }
      if (mounted) setState(() => _ready = true);
    } catch (_) {
      if (mounted) {
        setState(
          () => _error = 'Không thể nạp âm thanh. Hãy khởi động lại ứng dụng.',
        );
      }
    }
  }

  Future<void> _play(int note) async {
    try {
      await _pools[note - 1].start();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Không thể phát âm thanh.')),
        );
      }
    }
  }

  @override
  void dispose() {
    for (final pool in _pools) {
      pool.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Xylophone'), centerTitle: true),
    body: SafeArea(
      child: _error != null
          ? Center(child: Text(_error!))
          : !_ready
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < 7; i++)
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8 + i * 4,
                            vertical: 3,
                          ),
                          child: TextButton(
                            style: TextButton.styleFrom(
                              backgroundColor: _colors[i],
                              foregroundColor: i == 2
                                  ? Colors.black
                                  : Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                            onPressed: () => _play(i + 1),
                            child: Text(
                              _notes[i],
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
    ),
  );
}
