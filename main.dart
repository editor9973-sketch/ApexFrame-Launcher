import 'package:flutter/material.dart';

void main() => runApp(const ApexFrameLauncher());

class ApexFrameLauncher extends StatelessWidget {
  const ApexFrameLauncher({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'ApexFrame Launcher',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF79B85C),
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: const Color(0xFF111511),
      useMaterial3: true,
    ),
    home: const LauncherHome(),
  );
}

class LauncherHome extends StatefulWidget {
  const LauncherHome({super.key});
  @override
  State<LauncherHome> createState() => _LauncherHomeState();
}

class _LauncherHomeState extends State<LauncherHome> {
  final versions = const [
    '1.2.5', '1.3.2', '1.4.7', '1.5.2', '1.6.4',
    '1.7.10', '1.8.9', '1.9.4', '1.10.2',
    '1.12.2', '1.16.5', '1.18.2', '1.20.1', '1.21.1'
  ];
  String version = '1.10.2';
  double memory = 2;
  bool advanced = false;
  String status = 'Готов к настройке';

  void prepareLaunch() {
    setState(() => status = 'Профиль подготовлен • модуль запуска ещё разрабатывается');
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Первая сборка лаунчера'),
        content: const Text(
          'Сейчас готовы интерфейс, выбор версии и настройки профиля. '
          'Загрузка игровых файлов, Microsoft-аутентификация, установка Java '
          'и реальный запуск Minecraft будут добавлены отдельными этапами.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Понятно')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Row(children: [
        Icon(Icons.hexagon_outlined, color: Color(0xFF91C875)),
        SizedBox(width: 10),
        Text('APEXFRAME', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.3)),
        SizedBox(width: 7),
        Text('LAUNCHER', style: TextStyle(fontWeight: FontWeight.w300, letterSpacing: 1)),
      ]),
      actions: [
        IconButton(
          tooltip: 'Дополнительные настройки',
          onPressed: () => setState(() => advanced = !advanced),
          icon: const Icon(Icons.settings_outlined),
        ),
        const SizedBox(width: 8),
      ],
    ),
    body: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: Colors.white12),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF2A3B2A), Color(0xFF192219), Color(0xFF171B17)],
                ),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('MINECRAFT JAVA EDITION',
                  style: TextStyle(color: Color(0xFFB8D9A8), letterSpacing: 1.4, fontSize: 11, fontWeight: FontWeight.bold)),
                const SizedBox(height: 14),
                const Text('Твоя игра.\nТвои правила.',
                  style: TextStyle(fontSize: 32, height: 1.1, fontWeight: FontWeight.w800)),
                const SizedBox(height: 14),
                Text('Выбери версию и подготовь профиль запуска.',
                  style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 22),
                Row(children: [
                  const Icon(Icons.circle, size: 8, color: Color(0xFF91C875)),
                  const SizedBox(width: 8),
                  Expanded(child: Text(status, style: const TextStyle(fontSize: 12, color: Colors.white70))),
                ]),
              ]),
            ),
            const SizedBox(height: 22),
            _heading('ВЕРСИЯ ИГРЫ'),
            const SizedBox(height: 10),
            Card(child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: version,
                  isExpanded: true,
                  items: versions.map((v) => DropdownMenuItem(value: v, child: Text('Minecraft $v'))).toList(),
                  onChanged: (v) => setState(() => version = v!),
                ),
              ),
            )),
            const SizedBox(height: 20),
            _heading('ПРОФИЛЬ ЗАПУСКА'),
            const SizedBox(height: 10),
            Card(child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Row(children: [
                  Icon(Icons.memory_outlined, color: Color(0xFF91C875)),
                  SizedBox(width: 10),
                  Text('Выделенная память', style: TextStyle(fontWeight: FontWeight.w600)),
                ]),
                const SizedBox(height: 8),
                Text('${memory.toStringAsFixed(1)} ГБ',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Slider(
                  value: memory, min: 1, max: 6, divisions: 10,
                  label: '${memory.toStringAsFixed(1)} ГБ',
                  onChanged: (v) => setState(() => memory = v),
                ),
                const Text('Параметр профиля; допустимое значение будет проверяться по памяти устройства.',
                  style: TextStyle(fontSize: 11, color: Colors.white60)),
              ]),
            )),
            if (advanced) ...[
              const SizedBox(height: 20),
              _heading('ДОПОЛНИТЕЛЬНЫЕ НАСТРОЙКИ'),
              const SizedBox(height: 10),
              const Card(child: Column(children: [
                ListTile(leading: Icon(Icons.speed), title: Text('Графический движок'), subtitle: Text('Автоматический выбор — в разработке')),
                Divider(height: 1),
                ListTile(leading: Icon(Icons.code), title: Text('Java Runtime'), subtitle: Text('Проверка и установка — в разработке')),
                Divider(height: 1),
                ListTile(leading: Icon(Icons.folder_outlined), title: Text('Папка игры'), subtitle: Text('Управление файлами — в разработке')),
              ])),
            ],
            const SizedBox(height: 24),
            SizedBox(height: 56, child: FilledButton.icon(
              onPressed: prepareLaunch,
              icon: const Icon(Icons.play_arrow_rounded, size: 25),
              label: const Text('ПОДГОТОВИТЬ ЗАПУСК',
                style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)),
            )),
            const SizedBox(height: 16),
            Center(child: Text('APEXFRAME LAUNCHER • EARLY DEVELOPMENT BUILD',
              style: TextStyle(fontSize: 10, letterSpacing: 1, color: Colors.white38))),
          ],
        ),
      ),
    ),
  );

  Widget _heading(String text) => Text(text,
    style: const TextStyle(fontSize: 11, letterSpacing: 1.4, fontWeight: FontWeight.bold, color: Colors.white60));
}
