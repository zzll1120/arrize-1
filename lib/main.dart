import 'package:flutter/material.dart';
import 'services/dashcam_service.dart';
import 'widgets/func_card.dart';
import 'pages/live_preview_page.dart';
import 'pages/history_page.dart';
import 'pages/download_page.dart';
import 'pages/settings_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "艾瑞泽行车记录仪 PRO",
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final DashcamService svc = DashcamService();
  String statusText = "等待连接奇瑞原车网络";
  bool connected = false;

  Future<void> onConnect() async {
    final ok = await svc.testConnect();
    setState(() {
      connected = ok;
      statusText = ok ? "✅ 已连接到记录仪" : "❌ 连接失败，请确认已连上车辆热点";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0f1a26),
      appBar: AppBar(title: const Text("行车记录仪 PRO"), backgroundColor: const Color(0xff0f1a26)),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xff182838), borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("设备连接", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      Text(connected ? "已连接" : "等待连接", style: TextStyle(color: connected ? Colors.green : Colors.orange)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(statusText, style: const TextStyle(color: Colors.white60)),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: const EdgeInsets.symmetric(vertical: 14)),
                      onPressed: onConnect,
                      child: const Text("连接行车记录仪", style: TextStyle(fontSize: 16)),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  FuncCard(icon: Icons.video_camera_front, title: "实时画面", subtitle: "实时预览", onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LivePreviewPage()))),
                  FuncCard(icon: Icons.play_circle_outline, title: "历史录像", subtitle: "录像回放", onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryPage()))),
                  FuncCard(icon: Icons.download, title: "下载管理", subtitle: "保存到手机", onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DownloadPage()))),
                  FuncCard(icon: Icons.settings, title: "设备设置", subtitle: "网络与存储", onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsPage()))),
                ],
              ),
            ),
            const Text("首版界面方案 · 尚未连接真实车辆", style: TextStyle(color: Colors.white38, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
