
import 'package:material_ui/material_ui.dart';

class ServersScreen extends StatelessWidget {
  const ServersScreen({super.key});

  static const orange = Color(0xFFFF8A00);

  final List<Map<String, String>> servers = const [
    {'flag': '🇩🇪', 'country': 'Germany', 'city': 'Frankfurt'},
    {'flag': '🇳🇱', 'country': 'Netherlands', 'city': 'Amsterdam'},
    {'flag': '🇬🇧', 'country': 'United Kingdom', 'city': 'London'},
    {'flag': '🇺🇸', 'country': 'United States', 'city': 'New York'},
    {'flag': '🇫🇷', 'country': 'France', 'city': 'Paris'},
    {'flag': '🇯🇵', 'country': 'Japan', 'city': 'Tokyo'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101010),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101010),
        title: const Text(
          'VPN Servers',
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
            'Выбери локацию',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Доступные локации KokaVPN',
            style: TextStyle(color: Colors.white54),
          ),
          const SizedBox(height: 20),
          ...servers.map((server) {
            return Card(
              color: const Color(0xFF202020),
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: Text(
                  server['flag']!,
                  style: const TextStyle(fontSize: 30),
                ),
                title: Text(
                  server['country']!,
                  style: const TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  server['city']!,
                  style: const TextStyle(color: Colors.white54),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: orange,
                  size: 18,
                ),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Выбрана локация: ${server['city']} (демо)',
                      ),
                    ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}
