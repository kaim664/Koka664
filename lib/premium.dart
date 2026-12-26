
import 'package:material_ui/material_ui.dart';

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});

  static const orange = Color(0xFFFF8A00);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101010),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101010),
        title: const Text(
          'KokaVPN Premium',
          style: TextStyle(
            color: orange,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Icon(
            Icons.workspace_premium,
            size: 95,
            color: orange,
          ),
          const SizedBox(height: 20),
          const Text(
            'Открой больше возможностей',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'KokaVPN Premium',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: orange,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 35),
          benefit(Icons.public, 'Больше стран и серверов'),
          benefit(Icons.speed, 'Повышенная пропускная способность'),
          benefit(Icons.devices, 'Поддержка нескольких устройств'),
          benefit(Icons.support_agent, 'Приоритетная поддержка'),
          const SizedBox(height: 35),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF252018),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: orange),
            ),
            child: const Column(
              children: [
                Text(
                  'PREMIUM',
                  style: TextStyle(
                    color: orange,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Скоро будет доступен',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Безопасное шифрование доступно и в бесплатном тарифе.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white54),
          ),
        ],
      ),
    );
  }

  static Widget benefit(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Icon(icon, color: orange, size: 27),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ),
          const Icon(
            Icons.check_circle,
            color: orange,
          ),
        ],
      ),
    );
  }
}
