import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            tooltip: 'Log out',
            icon: const Icon(Icons.logout),
            onPressed: () =>
                Navigator.of(context).pushReplacementNamed('/login'),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              'Welcome home',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Here is your overview for today.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            _HomeCard(
              icon: Icons.notifications_outlined,
              title: 'Notifications',
              subtitle: 'You have no new notifications.',
            ),
            const SizedBox(height: 12),
            _HomeCard(
              icon: Icons.calendar_today_outlined,
              title: 'Today',
              subtitle: 'No events planned for today.',
            ),
            const SizedBox(height: 12),
            _HomeCard(
              icon: Icons.settings_outlined,
              title: 'Settings',
              subtitle: 'Change your profile and app settings.',
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeCard extends StatelessWidget {
  const _HomeCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
      ),
    );
  }
}
