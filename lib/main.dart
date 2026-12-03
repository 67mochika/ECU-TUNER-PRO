import 'package:flutter/material.dart';

void main() => runApp(const EcuTunerProApp());

class EcuTunerProApp extends StatelessWidget {
  const EcuTunerProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ECU TUNER PRO',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF26B7F3),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0B1018),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;

  static const _pages = [
    DashboardPage(),
    MapPage(),
    FilesPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _pages[_index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.speed), label: 'หน้าหลัก'),
          NavigationDestination(icon: Icon(Icons.grid_on), label: 'แผนที่ ECU'),
          NavigationDestination(icon: Icon(Icons.folder_open), label: 'ไฟล์'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'ตั้งค่า'),
        ],
      ),
    );
  }
}

class PageHeader extends StatelessWidget {
  final String subtitle;
  const PageHeader({super.key, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('ECU TUNER PRO',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, letterSpacing: 1)),
        const SizedBox(height: 4),
        Text(subtitle, style: TextStyle(color: Colors.blueGrey.shade200)),
      ],
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const PageHeader(subtitle: 'MOTORCYCLE ECU MANAGEMENT'),
        const SizedBox(height: 20),
        Card(
          color: const Color(0xFF142235),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.two_wheeler, color: Color(0xFF26B7F3), size: 28),
                    SizedBox(width: 10),
                    Expanded(child: Text('Honda Wave 125i LED 2023',
                        style: TextStyle(fontWeight: FontWeight.bold))),
                  ],
                ),
                const SizedBox(height: 12),
                const Text('สถานะการเชื่อมต่อ',
                    style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.usb_off, color: Colors.orange),
                    const SizedBox(width: 8),
                    const Expanded(child: Text('ยังไม่ได้เชื่อมต่อ ECU')),
                    OutlinedButton(
                      onPressed: () => _showInfo(context,
                          'ระบบเชื่อมต่อสายจะเปิดใช้งานหลังยืนยันรุ่นอะแดปเตอร์และโปรโตคอล ECU'),
                      child: const Text('ตั้งค่าการเชื่อมต่อ'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('LIVE DATA', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        const Row(children: [
          Expanded(child: MetricCard(label: 'RPM', value: '—', unit: 'รอบ/นาที', icon: Icons.speed)),
          SizedBox(width: 10),
          Expanded(child: MetricCard(label: 'TPS', value: '—', unit: '%', icon: Icons.tune)),
        ]),
        const SizedBox(height: 10),
        const Row(children: [
          Expanded(child: MetricCard(label: 'อุณหภูมิ', value: '—', unit: '°C', icon: Icons.thermostat)),
          SizedBox(width: 10),
          Expanded(child: MetricCard(label: 'แบตเตอรี่', value: '—', unit: 'V', icon: Icons.battery_charging_full)),
        ]),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
              Text('ความปลอดภัย', style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text('ค่าทั้งหมดจะแสดงเป็น “—” จนกว่าจะเชื่อมต่อฮาร์ดแวร์จริง ไม่มีการสร้างค่าจำลองให้เข้าใจว่าเป็นข้อมูลจากรถ',
                  style: TextStyle(color: Colors.white70)),
            ]),
          ),
        ),
      ],
    );
  }
}

class MetricCard extends StatelessWidget {
  final String label, value, unit;
  final IconData icon;
  const MetricCard({super.key, required this.label, required this.value,
    required this.unit, required this.icon});

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(15),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: const Color(0xFF26B7F3)),
        const SizedBox(height: 12),
        Text(label, style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
        Text(unit, style: const TextStyle(color: Colors.white54, fontSize: 12)),
      ]),
    ),
  );
}

class MapPage extends StatelessWidget {
  const MapPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const PageHeader(subtitle: 'FUEL & IGNITION MAP EDITOR'),
    const SizedBox(height: 18),
    const Card(child: Padding(padding: EdgeInsets.all(18), child: Column(
      crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.table_chart, color: Color(0xFF26B7F3), size: 34),
        SizedBox(height: 12),
        Text('Fuel Map / Ignition Map', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        Text('ยังไม่มีไฟล์ BIN ที่ตรวจสอบรูปแบบแล้ว กรุณานำเข้าไฟล์ ECU เพื่อเริ่มวิเคราะห์',
          style: TextStyle(color: Colors.white70)),
      ],
    ))),
    const SizedBox(height: 12),
    FilledButton.icon(
      onPressed: () => _showInfo(context, 'ขั้นตอนถัดไปจะเพิ่มตัวเลือกนำเข้าไฟล์ BIN และตรวจสอบขนาด/ข้อมูลไฟล์ก่อนแสดงแผนที่'),
      icon: const Icon(Icons.upload_file), label: const Text('นำเข้าไฟล์ BIN (กำลังพัฒนา)'),
    ),
  ]);
}

class FilesPage extends StatelessWidget {
  const FilesPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const PageHeader(subtitle: 'ECU FILE MANAGER'),
    const SizedBox(height: 18),
    const ListTile(leading: Icon(Icons.inventory_2_outlined), title: Text('ไฟล์ต้นฉบับ'),
      subtitle: Text('ยังไม่มีไฟล์สำรอง')),
    const Divider(),
    const ListTile(leading: Icon(Icons.description_outlined), title: Text('ไฟล์ที่แก้ไข'),
      subtitle: Text('ยังไม่มีไฟล์')),
    const SizedBox(height: 12),
    OutlinedButton.icon(
      onPressed: () => _showInfo(context, 'จะเพิ่มระบบเลือกไฟล์ BIN และสำรองไฟล์ในขั้นตอนถัดไป'),
      icon: const Icon(Icons.folder_open), label: const Text('เลือกไฟล์ (กำลังพัฒนา)'),
    ),
  ]);
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const PageHeader(subtitle: 'APPLICATION SETTINGS'),
    const SizedBox(height: 18),
    const ListTile(leading: Icon(Icons.motorcycle), title: Text('รุ่นรถ'), subtitle: Text('Honda Wave 125i LED 2023')),
    const ListTile(leading: Icon(Icons.cable), title: Text('การเชื่อมต่อ'), subtitle: Text('Cable — ยังไม่กำหนดอะแดปเตอร์')),
    const ListTile(leading: Icon(Icons.info_outline), title: Text('เวอร์ชันแอป'), subtitle: Text('1.0.0 — Prototype')),
    const ListTile(leading: Icon(Icons.verified_user_outlined), title: Text('ความปลอดภัย'), subtitle: Text('ยังไม่อนุญาตให้อ่าน/เขียน ECU จริง')),
  ]);
}

void _showInfo(BuildContext context, String message) {
  showDialog<void>(context: context, builder: (context) => AlertDialog(
    title: const Text('ECU TUNER PRO'),
    content: Text(message),
    actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('ตกลง'))],
  ));
}
