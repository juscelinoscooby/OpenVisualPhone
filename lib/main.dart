import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

void main() {
  runApp(const VisualPhoneApp());
}

class VisualPhoneApp extends StatelessWidget {
  const VisualPhoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '🚀 Open VisualPhone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        primaryColor: const Color(0xFF39FF14),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF39FF14),
          secondary: Color(0xFF0EA5E9),
          surface: Color(0xFF1E293B),
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            color: Color(0xFF39FF14),
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            fontSize: 28,
          ),
        ),
      ),
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final TextEditingController _ipController = TextEditingController();
  String _status = "Pronto para conectar";
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadLastIp();
  }

  Future<void> _loadLastIp() async {
    try {
      final file = File('recentes.txt');
      if (await file.exists()) {
        final lines = await file.readAsLines();
        if (lines.isNotEmpty && lines[0].trim().isNotEmpty) {
          setState(() {
            _ipController.text = lines[0].trim();
          });
        }
      }
    } catch (e) {
      debugPrint("Erro ao carregar IP: $e");
    }
  }

  Future<void> _saveIp(String ip) async {
    try {
      final file = File('recentes.txt');
      await file.writeAsString(ip);
    } catch (e) {
      debugPrint("Erro ao salvar IP: $e");
    }
  }

  Future<void> _runCommand(String command, List<String> args) async {
    setState(() {
      _status = "Executando: $command ${args.join(' ')}";
      _isLoading = true;
    });

    try {
      Process.run(command, args).then((result) {
        setState(() {
          _isLoading = false;
          if (result.exitCode == 0) {
            _status = "Sucesso!";
          } else {
            _status = "Erro: ${result.stderr}";
          }
        });
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _status = "Falha ao iniciar: $e";
      });
    }
  }

  void _runUsbElite() {
    _runCommand('scrcpy', [
      '--video-bit-rate=16M',
      '--max-size=1360',
      '--video-buffer=0',
      '--audio-buffer=0',
      '--keyboard=uhid',
      '--mouse=uhid',
      '--always-on-top',
      '--turn-screen-off'
    ]);
  }

  void _runWifiGamer() {
    final ip = _ipController.text.trim();
    if (ip.isEmpty) {
      _showError("IP é obrigatório!");
      return;
    }
    _saveIp(ip);
    _runCommand('adb', ['connect', '$ip:5555']).then((_) {
      _runCommand('scrcpy', [
        '--tcpip=$ip',
        '--video-bit-rate=4M',
        '--max-size=1024'
      ]);
    });
  }

  Future<void> _installApk() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['apk'],
    );

    if (result != null) {
      String? path = result.files.single.path;
      if (path != null) {
        _runCommand('adb', ['install', path]);
      }
    }
  }

  void _openFileManager() {
    _runCommand('adb', ['shell', 'am', 'start', '-a', 'android.intent.action.VIEW', '-d', 'content://com.android.externalstorage.documents/root/primary']);
  }

  void _runResetAdb() {
    _runCommand('adb', ['kill-server']).then((_) {
      _runCommand('adb', ['start-server']);
    });
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.redAccent),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Open VisualPhone', style: TextStyle(color: Color(0xFF39FF14), fontSize: 26, fontWeight: FontWeight.bold)),
                      Text('MODO GAMER', style: TextStyle(color: Colors.white54, fontSize: 12)),
                    ],
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset('assets/logo.png', height: 45, width: 45, fit: BoxFit.cover),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 3.2,
                  children: [
                    _MenuButton(
                      title: 'USB ELITE',
                      subtitle: 'Ultra-low lag',
                      icon: Icons.usb,
                      color: const Color(0xFF39FF14),
                      onPressed: _runUsbElite,
                    ),
                    _MenuButton(
                      title: 'WIFI GAMER',
                      subtitle: 'Conexão IP',
                      icon: Icons.wifi,
                      color: const Color(0xFF0EA5E9),
                      onPressed: _runWifiGamer,
                    ),
                    _MenuButton(
                      title: 'INSTALAR APK',
                      subtitle: 'Escolher arquivo',
                      icon: Icons.file_download,
                      color: Colors.amberAccent,
                      onPressed: _installApk,
                    ),
                    _MenuButton(
                      title: 'GESTOR ARQUIVOS',
                      subtitle: 'Acesso interno',
                      icon: Icons.folder_shared,
                      color: Colors.purpleAccent,
                      onPressed: _openFileManager,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white10),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.settings_ethernet, color: Colors.white54, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _ipController,
                            style: const TextStyle(fontSize: 14),
                            decoration: const InputDecoration(
                              labelText: 'IP do Dispositivo',
                              labelStyle: TextStyle(fontSize: 12),
                              isDense: true,
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Divider(color: Colors.white10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Status: $_status', style: const TextStyle(fontSize: 11, color: Colors.white54)),
                        Row(
                          children: [
                            if (_isLoading)
                              const Padding(
                                padding: EdgeInsets.only(right: 8.0),
                                child: SizedBox(width: 12, height: 12, child: CircularProgressIndicator(strokeWidth: 2)),
                              ),
                            TextButton.icon(
                              onPressed: _runResetAdb,
                              style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
                              icon: const Icon(Icons.refresh, size: 14),
                              label: const Text('Resetar ADB', style: TextStyle(fontSize: 11)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const _MenuButton({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withOpacity(0.3), width: 1),
          ),
          child: Row(
            children: [
              Icon(icon, color: color, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 1.0)),
                    Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 10), overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
