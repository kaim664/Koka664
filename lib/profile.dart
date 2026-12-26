
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const orange = Color(0xFFFF8A00);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101010),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101010),
        title: const Text(
          'Мой профиль',
          style: TextStyle(
            color: orange,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 48,
                backgroundColor: Color(0xFFFF8A00),
                child: Icon(
                  Icons.person,
                  color: Colors.black,
                  size: 55,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Пользователь KokaVPN',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Гостевой аккаунт',
                style: TextStyle(color: Colors.white54),
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF202020),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Column(
                  children: [
                    Text(
                      'ВАШ ТАРИФ',
                      style: TextStyle(color: Colors.white54),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'KokaVPN FREE',
                      style: TextStyle(
                        color: orange,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              const ListTile(
                leading: Icon(Icons.security, color: orange),
                title: Text(
                  'Безопасность',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              const ListTile(
                leading: Icon(Icons.devices, color: orange),
                title: Text(
                  'Мои устройства',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
