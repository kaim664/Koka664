
import 'package:material_ui/material_ui.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const orange = Color(0xFFFF8A00);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101010),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101010),
        title: const Text(
          'Настройки',
          style: TextStyle(
            color: orange,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'ОСНОВНЫЕ',
            style: TextStyle(color: orange),
          ),
          const SizedBox(height: 12),
          setting(Icons.language, 'Язык приложения'),
          setting(Icons.notifications, 'Уведомления'),
          setting(Icons.dark_mode, 'Оформление'),
          const Divider(color: Colors.white24),
          const SizedBox(height: 15),
          const Text(
            'БЕЗОПАСНОСТЬ',
            style: TextStyle(color: orange),
          ),
          const SizedBox(height: 12),
          setting(Icons.security, 'Настройки защиты'),
          setting(Icons.lock, 'Конфиденциальность'),
          const Divider(color: Colors.white24),
          const SizedBox(height: 15),
          const Text(
            'ИНФОРМАЦИЯ',
            style: TextStyle(color: orange),
          ),
          const SizedBox(height: 12),
          setting(Icons.help_outline, 'Помощь'),
          setting(Icons.description, 'Условия использования'),
          setting(Icons.info_outline, 'О KokaVPN'),
          const SizedBox(height: 30),
          const Center(
            child: Text(
              'KokaVPN v1.0.0',
              style: TextStyle(color: Colors.white38),
            ),
          ),
          const Center(
            child: Text(
              'Powered by KokaAi',
              style: TextStyle(color: orange),
            ),
          ),
        ],
      ),
    );
  }

  static Widget setting(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: orange),
      title: Text(
        title,
        style: const TextStyle(color: Colors.white),
      ),
      trailing: const Icon(
        Icons.chevron_right,
        color: Colors.white54,
      ),
      onTap: () {},
    );
  }
}
