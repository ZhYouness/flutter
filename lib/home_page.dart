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
                ElevatedButton.icon(
                  onPressed: _openCalculs,
                  icon: const Icon(Icons.calculate),
                  label: const Text('Calculs'),
                ),
                ElevatedButton.icon(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.media),
                  icon: const Icon(Icons.perm_media),
                  label: const Text('Media'),
                ),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.ui),
                  icon: const Icon(Icons.widgets),
                  label: const Text('UI'),
                ),
              ],
            ),
          ],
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
