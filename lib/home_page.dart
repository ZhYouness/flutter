import 'package:flutter/material.dart';
import 'routes.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  String rslt = ''; // result received from the Calculs page

  // Open Calculs and wait for the value it sends back with Navigator.pop
  Future<void> _openCalculs() async {
    // No <String> type here: routes from the `routes:` map are
    // MaterialPageRoute<dynamic>, so a typed pushNamed would crash.
    final result = await Navigator.pushNamed(context, AppRoutes.calculs);
    if (!mounted || result is! String || result.isEmpty) return;
    setState(() => rslt = result);
  }

  void _increment() => setState(() => _counter++);
  void _decrement() => setState(() => _counter--);
  void _reset() => setState(() => _counter = 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // Scrollable so the content never overflows on small screens
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Bonjour',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              Text('$_counter', style: const TextStyle(fontSize: 48)),
              const SizedBox(height: 24),
              // Wrap instead of Row so the buttons go to a new line on narrow phones
              Wrap(
                alignment: WrapAlignment.center,
                runSpacing: 8,
                children: [
                  ElevatedButton.icon(
                    onPressed: _decrement,
                    icon: const Icon(Icons.remove),
                    label: const Text('Decrease'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    onPressed: _reset,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reset'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    onPressed: _increment,
                    icon: const Icon(Icons.add),
                    label: const Text('Increase'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                rslt.isEmpty ? 'No result yet' : 'Calculs result: $rslt',
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 40),
              const Text(
                'Pages',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  _PageCard(
                    icon: Icons.calculate,
                    title: 'Calculs',
                    subtitle: 'Calculator',
                    onTap: _openCalculs,
                  ),
                  _PageCard(
                    icon: Icons.perm_media,
                    title: 'Media',
                    subtitle: 'Image, video, audio',
                    onTap: () => Navigator.pushNamed(context, AppRoutes.media),
                  ),
                  _PageCard(
                    icon: Icons.widgets,
                    title: 'UI',
                    subtitle: 'Widget catalog',
                    onTap: () => Navigator.pushNamed(context, AppRoutes.ui),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [Icon(Icons.home), Text('Home')],
        ),
      ),
    );
  }
}

/// A clickable card on the home page that opens one of the app's routes.
class _PageCard extends StatelessWidget {
  const _PageCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      width: 150,
      child: Card(
        elevation: 3,
        clipBehavior:
            Clip.antiAlias, // keeps the tap ripple inside the rounded corners
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
            child: Column(
              children: [
                Icon(icon, size: 40, color: colors.primary),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
