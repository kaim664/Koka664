
import 'package:material_ui/material_ui.dart';
import 'servers.dart';
import 'profile.dart';
import 'premium.dart';
import 'settings.dart';

void main() {
  runApp(const KokaVPN());
}

class KokaVPN extends StatelessWidget {
  const KokaVPN({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KokaVPN',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101010),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFF8A00),
        ),
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int selectedIndex = 0;

  final List<Widget> screens = const [
    HomeTab(),
    ServersScreen(),
    ProfileScreen(),
    PremiumScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF181818),
        indicatorColor: const Color(0xFF493018),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: Color(0xFFFF8A00)),
            label: 'Главная',
          ),
          NavigationDestination(
            icon: Icon(Icons.public),
            label: 'Серверы',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Профиль',
          ),
          NavigationDestination(
            icon: Icon(Icons.workspace_premium),
            label: 'Premium',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            label: 'Настройки',
          ),
        ],
      ),
    );
  }
}

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  bool connected = false;

  static const orange = Color(0xFFFF8A00);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101010),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101010),
        title: const Text(
          'KokaVPN',
          style: TextStyle(
            color: orange,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.shield,
              color: orange,
              size: 85,
            ),
            const SizedBox(height: 25),
            const Text(
              'Твоя приватность.',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'Твои правила.',
              style: TextStyle(
                color: orange,
                fontSize: 23,
              ),
            ),
            const SizedBox(height: 40),
            GestureDetector(
              onTap: () {
                setState(() {
                  connected = !connected;
                });
              },
              child: Container(
                width: 145,
                height: 145,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: orange,
                    width: 4,
                  ),
                  color: const Color(0xFF202020),
                ),
                child: Icon(
                  connected
                      ? Icons.check
                      : Icons.power_settings_new,
                  color: orange,
                  size: 65,
                ),
              ),
            ),
            const SizedBox(height: 25),
            Text(
              connected ? 'ДЕМО: ВКЛЮЧЕНО' : 'НЕ ПОДКЛЮЧЕНО',
              style: const TextStyle(
                color: orange,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Powered by KokaAi',
              style: TextStyle(color: Colors.white38),
            ),
          ],
        ),
      ),
    );
  }
}
