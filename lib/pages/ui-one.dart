import 'package:flutter/material.dart';

/// Flutter code sample for [AlignTransition].

void main() => runApp(const AlignTransitionExampleApp());

class AlignTransitionExampleApp extends StatelessWidget {
  const AlignTransitionExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: AlignTransitionExample());
  }
}

class AlignTransitionExample extends StatefulWidget {
  const AlignTransitionExample({super.key});

  @override
  State<AlignTransitionExample> createState() => _AlignTransitionExampleState();
}

/// [AnimationController]s can be created with `vsync: this` because of
/// [TickerProviderStateMixin].
class _AlignTransitionExampleState extends State<AlignTransitionExample>
    with TickerProviderStateMixin {
  // Using `late final` for lazy initialization. See
  // https://dart.dev/null-safety/understanding-null-safety#lazy-initialization.
  late final AnimationController _controller = AnimationController(
    duration: const Duration(seconds: 2),
    vsync: this,
  )..repeat(reverse: true);
  late final Animation<AlignmentGeometry> _animation = Tween<AlignmentGeometry>(
    begin: Alignment.bottomLeft,
    end: Alignment.center,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.decelerate));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.white,
      child: AlignTransition(
        alignment: _animation,
        child: const Padding(
          padding: .all(8.0),
          child: FlutterLogo(size: 150.0),
        ),
      ),
    );
  }
}

class UiOnePage extends StatefulWidget {
  const UiOnePage({super.key});

  @override
  State<UiOnePage> createState() => _UiOnePageState();
}

class _UiOnePageState extends State<UiOnePage> {
  int _index = 0;

  static const _titles = ['Basics', 'Inputs', 'Display'];
  static const _icons = [Icons.widgets, Icons.touch_app, Icons.animation];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Widget Catalog - ${_titles[_index]}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            tooltip: 'Back to Home',
            onPressed: () => Navigator.pop(context),
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => showAboutDialog(
              context: context,
              applicationName: 'Widget Catalog',
            ),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Text('Pages', style: TextStyle(fontSize: 24)),
            ),
            for (var i = 0; i < _titles.length; i++)
              ListTile(
                leading: Icon(_icons[i]),
                title: Text(_titles[i]),
                selected: i == _index,
                onTap: () {
                  setState(() => _index = i);
                  Navigator.pop(context);
                },
              ),
          ],
        ),
      ),
      body: IndexedStack(
        index: _index,
        children: const [BasicsPage(), InputsPage(), DisplayPage()],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('You are on ${_titles[_index]}')),
        ),
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          for (var i = 0; i < _titles.length; i++)
            NavigationDestination(icon: Icon(_icons[i]), label: _titles[i]),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section(this.title, this.child);

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            child,
          ],
        ),
      ),
    );
  }
}

class BasicsPage extends StatelessWidget {
  const BasicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const _Section(
          'AlignTransition',
          SizedBox(height: 200, child: AlignTransitionExample()),
        ),
        const _Section(
          'Text, Text.rich, SelectableText',
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hello Flutter', style: TextStyle(fontSize: 20)),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: 'Rich '),
                    TextSpan(
                      text: 'Text',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
              SelectableText('Selectable text'),
            ],
          ),
        ),
        const _Section(
          'Icon, FlutterLogo, CircleAvatar, Badge, Tooltip',
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(Icons.favorite, color: Colors.red, size: 32),
              FlutterLogo(size: 40),
              CircleAvatar(child: Text('YZ')),
              Badge(label: Text('3'), child: Icon(Icons.mail, size: 32)),
              Tooltip(
                message: 'I am a tooltip',
                child: Icon(Icons.help, size: 32),
              ),
            ],
          ),
        ),
        _Section(
          'Container, DecoratedBox, ClipOval, ClipRRect',
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.orange, Colors.pink],
                  ),
                ),
                child: SizedBox(width: 70, height: 70),
              ),
              ClipOval(
                child: Container(width: 70, height: 70, color: Colors.indigo),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(width: 70, height: 70, color: Colors.amber),
              ),
            ],
          ),
        ),
        _Section(
          'Row, Expanded, Flexible',
          Row(
            children: [
              Expanded(
                flex: 2,
                child: Container(height: 40, color: Colors.red),
              ),
              Flexible(child: Container(height: 40, color: Colors.green)),
              Expanded(child: Container(height: 40, color: Colors.blue)),
            ],
          ),
        ),
        _Section(
          'Stack, Positioned, Align',
          SizedBox(
            height: 120,
            child: Stack(
              children: [
                Container(color: Colors.grey.shade300),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(width: 60, height: 60, color: Colors.purple),
                ),
                Positioned(
                  bottom: 10,
                  right: 10,
                  child: Container(width: 60, height: 60, color: Colors.orange),
                ),
                const Align(child: Text('Stack')),
              ],
            ),
          ),
        ),
        _Section(
          'Wrap & Chip',
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final t in ['Flutter', 'Dart', 'Widgets', 'Material'])
                Chip(
                  avatar: const Icon(Icons.check, size: 16),
                  label: Text(t),
                ),
            ],
          ),
        ),
        _Section(
          'AspectRatio, FittedBox, Opacity, Transform',
          Row(
            children: [
              Expanded(
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Container(
                    color: Colors.cyan,
                    child: const FittedBox(child: Text('16:9')),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Opacity(opacity: 0.4, child: Icon(Icons.star, size: 48)),
              const SizedBox(width: 12),
              Transform.rotate(
                angle: 0.4,
                child: const Icon(Icons.navigation, size: 48),
              ),
            ],
          ),
        ),
        _Section(
          'ConstrainedBox & Placeholder',
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 80),
            child: const Placeholder(),
          ),
        ),
        const _Section(
          'ListTile & Divider',
          Column(
            children: [
              ListTile(
                leading: Icon(Icons.person),
                title: Text('ListTile'),
                subtitle: Text('With subtitle'),
                trailing: Icon(Icons.chevron_right),
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text('Another tile'),
              ),
            ],
          ),
        ),
        const _Section(
          'Center & Padding',
          Center(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('Centered with padding'),
            ),
          ),
        ),
      ],
    );
  }
}

class InputsPage extends StatefulWidget {
  const InputsPage({super.key});

  @override
  State<InputsPage> createState() => _InputsPageState();
}

class _InputsPageState extends State<InputsPage> {
  final _formKey = GlobalKey<FormState>();
  bool _check = false;
  bool _switch = true;
  double _slider = 0.5;
  RangeValues _range = const RangeValues(0.2, 0.8);
  int _radio = 1;
  String _fruit = 'Apple';
  int _segment = 0;
  int _choice = 0;
  final Set<String> _filters = {};
  final List<bool> _toggles = [true, false, false];
  DateTime? _date;

  void _snack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _showDialog() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('AlertDialog'),
        content: const Text('This is a dialog.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showSheet() {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => const SizedBox(
        height: 150,
        child: Center(child: Text('BottomSheet')),
      ),
    );
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (!mounted || date == null) return;
    setState(() => _date = date);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _Section(
          'Buttons',
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ElevatedButton(
                onPressed: () => _snack('ElevatedButton'),
                child: const Text('Elevated'),
              ),
              FilledButton(
                onPressed: () => _snack('FilledButton'),
                child: const Text('Filled'),
              ),
              OutlinedButton(
                onPressed: () => _snack('OutlinedButton'),
                child: const Text('Outlined'),
              ),
              TextButton(
                onPressed: () => _snack('TextButton'),
                child: const Text('Text'),
              ),
              IconButton(
                onPressed: () => _snack('IconButton'),
                icon: const Icon(Icons.thumb_up),
              ),
            ],
          ),
        ),
        _Section(
          'Checkbox, Switch, ListTiles',
          Column(
            children: [
              Row(
                children: [
                  Checkbox(
                    value: _check,
                    onChanged: (v) => setState(() => _check = v!),
                  ),
                  const Text('Checkbox'),
                  const Spacer(),
                  Switch(
                    value: _switch,
                    onChanged: (v) => setState(() => _switch = v),
                  ),
                ],
              ),
              CheckboxListTile(
                value: _check,
                onChanged: (v) => setState(() => _check = v!),
                title: const Text('CheckboxListTile'),
              ),
              SwitchListTile(
                value: _switch,
                onChanged: (v) => setState(() => _switch = v),
                title: const Text('SwitchListTile'),
              ),
            ],
          ),
        ),
        _Section(
          'RadioGroup & RadioListTile',
          RadioGroup<int>(
            groupValue: _radio,
            onChanged: (v) => setState(() => _radio = v!),
            child: const Column(
              children: [
                RadioListTile<int>(value: 1, title: Text('Option 1')),
                RadioListTile<int>(value: 2, title: Text('Option 2')),
              ],
            ),
          ),
        ),
        _Section(
          'Slider & RangeSlider',
          Column(
            children: [
              Slider(
                value: _slider,
                onChanged: (v) => setState(() => _slider = v),
              ),
              RangeSlider(
                values: _range,
                onChanged: (v) => setState(() => _range = v),
              ),
            ],
          ),
        ),
        _Section(
          'DropdownMenu & PopupMenuButton',
          Row(
            children: [
              DropdownMenu<String>(
                initialSelection: _fruit,
                onSelected: (v) => setState(() => _fruit = v!),
                dropdownMenuEntries: [
                  for (final f in ['Apple', 'Banana', 'Cherry'])
                    DropdownMenuEntry(value: f, label: f),
                ],
              ),
              const Spacer(),
              PopupMenuButton<String>(
                onSelected: _snack,
                itemBuilder: (context) => const [
                  PopupMenuItem(value: 'Edit', child: Text('Edit')),
                  PopupMenuItem(value: 'Delete', child: Text('Delete')),
                ],
              ),
            ],
          ),
        ),
        _Section(
          'SegmentedButton & ToggleButtons',
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 0, label: Text('Day')),
                  ButtonSegment(value: 1, label: Text('Week')),
                  ButtonSegment(value: 2, label: Text('Month')),
                ],
                selected: {_segment},
                onSelectionChanged: (s) => setState(() => _segment = s.first),
              ),
              const SizedBox(height: 12),
              ToggleButtons(
                isSelected: _toggles,
                onPressed: (i) => setState(() => _toggles[i] = !_toggles[i]),
                children: const [
                  Icon(Icons.format_bold),
                  Icon(Icons.format_italic),
                  Icon(Icons.format_underlined),
                ],
              ),
            ],
          ),
        ),
        _Section(
          'ChoiceChip & FilterChip',
          Wrap(
            spacing: 8,
            children: [
              for (var i = 0; i < 3; i++)
                ChoiceChip(
                  label: Text(['S', 'M', 'L'][i]),
                  selected: _choice == i,
                  onSelected: (_) => setState(() => _choice = i),
                ),
              for (final f in ['Red', 'Green'])
                FilterChip(
                  label: Text(f),
                  selected: _filters.contains(f),
                  onSelected: (selected) => setState(() {
                    selected ? _filters.add(f) : _filters.remove(f);
                  }),
                ),
            ],
          ),
        ),
        _Section(
          'Form & TextFormField',
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) _snack('Form valid');
                  },
                  child: const Text('Submit'),
                ),
              ],
            ),
          ),
        ),
        const _Section(
          'TextField',
          TextField(
            decoration: InputDecoration(
              labelText: 'Search',
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),
        _Section(
          'AlertDialog, BottomSheet, DatePicker',
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton(
                onPressed: _showDialog,
                child: const Text('Dialog'),
              ),
              OutlinedButton(
                onPressed: _showSheet,
                child: const Text('BottomSheet'),
              ),
              OutlinedButton(
                onPressed: _pickDate,
                child: Text(
                  _date == null
                      ? 'DatePicker'
                      : '${_date!.day}/${_date!.month}/${_date!.year}',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class DisplayPage extends StatefulWidget {
  const DisplayPage({super.key});

  @override
  State<DisplayPage> createState() => _DisplayPageState();
}

class _DisplayPageState extends State<DisplayPage> {
  static const _startItems = ['Swipe me 1', 'Swipe me 2', 'Swipe me 3'];

  bool _expanded = false;
  bool _visible = true;
  bool _night = false;
  int _count = 0;
  int _step = 0;
  List<String> _items = [..._startItems];
  Color _target = Colors.grey.shade300;

  Widget _box(Color color, double size) {
    return Container(width: size, height: size, color: color);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const _Section(
          'Progress indicators',
          Column(
            children: [
              LinearProgressIndicator(value: 0.6),
              SizedBox(height: 12),
              Row(
                children: [
                  CircularProgressIndicator(),
                  SizedBox(width: 16),
                  CircularProgressIndicator(value: 0.3),
                ],
              ),
            ],
          ),
        ),
        _Section(
          'GestureDetector & AnimatedContainer',
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: _expanded ? 200 : 100,
              height: 60,
              color: _expanded ? Colors.green : Colors.blue,
              alignment: Alignment.center,
              child: const Text(
                'Tap me',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
        _Section(
          'AnimatedOpacity & AnimatedSwitcher',
          Row(
            children: [
              AnimatedOpacity(
                opacity: _visible ? 1 : 0.1,
                duration: const Duration(milliseconds: 400),
                child: const FlutterLogo(size: 48),
              ),
              TextButton(
                onPressed: () => setState(() => _visible = !_visible),
                child: const Text('Fade'),
              ),
              const Spacer(),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(
                  '$_count',
                  key: ValueKey(_count),
                  style: const TextStyle(fontSize: 32),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () => setState(() => _count++),
              ),
            ],
          ),
        ),
        _Section(
          'InkWell & AnimatedCrossFade',
          InkWell(
            onTap: () => setState(() => _night = !_night),
            child: AnimatedCrossFade(
              firstChild: const Icon(
                Icons.wb_sunny,
                size: 64,
                color: Colors.orange,
              ),
              secondChild: const Icon(
                Icons.nightlight_round,
                size: 64,
                color: Colors.indigo,
              ),
              crossFadeState: _night
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 400),
            ),
          ),
        ),
        const _Section(
          'TabBar & TabBarView',
          DefaultTabController(
            length: 3,
            child: Column(
              children: [
                TabBar(
                  tabs: [
                    Tab(icon: Icon(Icons.home), text: 'Home'),
                    Tab(icon: Icon(Icons.star), text: 'Star'),
                    Tab(icon: Icon(Icons.person), text: 'Me'),
                  ],
                ),
                SizedBox(
                  height: 80,
                  child: TabBarView(
                    children: [
                      Center(child: Text('Home tab')),
                      Center(child: Text('Star tab')),
                      Center(child: Text('Me tab')),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        _Section(
          'PageView',
          SizedBox(
            height: 100,
            child: PageView(
              children: [
                for (final c in [Colors.red, Colors.green, Colors.blue])
                  Container(
                    color: c,
                    alignment: Alignment.center,
                    child: const Text(
                      'Swipe',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
              ],
            ),
          ),
        ),
        _Section(
          'GridView',
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
            children: [
              for (var i = 0; i < 8; i++)
                Container(
                  color: Colors.primaries[i],
                  alignment: Alignment.center,
                  child: Text('$i'),
                ),
            ],
          ),
        ),
        const _Section(
          'ExpansionTile',
          ExpansionTile(
            title: Text('Tap to expand'),
            children: [ListTile(title: Text('Hidden content'))],
          ),
        ),
        _Section(
          'DataTable',
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: const [
                DataColumn(label: Text('Name')),
                DataColumn(label: Text('Age')),
                DataColumn(label: Text('City')),
              ],
              rows: const [
                DataRow(
                  cells: [
                    DataCell(Text('Sara')),
                    DataCell(Text('25')),
                    DataCell(Text('Paris')),
                  ],
                ),
                DataRow(
                  cells: [
                    DataCell(Text('Omar')),
                    DataCell(Text('30')),
                    DataCell(Text('Rabat')),
                  ],
                ),
              ],
            ),
          ),
        ),
        _Section(
          'Table',
          Table(
            border: TableBorder.all(color: Colors.grey),
            children: [
              for (final row in [
                ['A1', 'B1', 'C1'],
                ['A2', 'B2', 'C2'],
              ])
                TableRow(
                  children: [
                    for (final cell in row)
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(cell),
                      ),
                  ],
                ),
            ],
          ),
        ),
        _Section(
          'Stepper',
          Stepper(
            physics: const NeverScrollableScrollPhysics(),
            currentStep: _step,
            onStepTapped: (i) => setState(() => _step = i),
            onStepContinue: () =>
                setState(() => _step = _step < 2 ? _step + 1 : 0),
            onStepCancel: () =>
                setState(() => _step = _step > 0 ? _step - 1 : 0),
            steps: const [
              Step(title: Text('Step 1'), content: Text('First step')),
              Step(title: Text('Step 2'), content: Text('Second step')),
              Step(title: Text('Step 3'), content: Text('Last step')),
            ],
          ),
        ),
        _Section(
          'Dismissible',
          Column(
            children: [
              for (final item in _items)
                Dismissible(
                  key: ValueKey(item),
                  background: Container(color: Colors.red),
                  onDismissed: (_) => setState(() => _items.remove(item)),
                  child: ListTile(title: Text(item)),
                ),
              if (_items.isEmpty)
                TextButton(
                  onPressed: () => setState(() => _items = [..._startItems]),
                  child: const Text('Reset'),
                ),
            ],
          ),
        ),
        _Section(
          'Draggable & DragTarget',
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              for (final c in [Colors.red, Colors.green])
                Draggable<Color>(
                  data: c,
                  feedback: _box(c, 50),
                  childWhenDragging: _box(Colors.grey, 50),
                  child: _box(c, 50),
                ),
              DragTarget<Color>(
                onAcceptWithDetails: (d) => setState(() => _target = d.data),
                builder: (context, candidates, rejected) => Container(
                  width: 80,
                  height: 80,
                  color: _target,
                  alignment: Alignment.center,
                  child: const Text('Drop'),
                ),
              ),
            ],
          ),
        ),
        const _Section(
          'CustomPaint',
          SizedBox(
            height: 80,
            width: double.infinity,
            child: CustomPaint(painter: _CirclesPainter()),
          ),
        ),
        _Section(
          'Banner',
          Banner(
            message: 'NEW',
            location: BannerLocation.topEnd,
            child: Container(
              height: 80,
              color: Colors.teal.shade100,
              alignment: Alignment.center,
              child: const Text('Banner'),
            ),
          ),
        ),
      ],
    );
  }
}

class _CirclesPainter extends CustomPainter {
  const _CirclesPainter();

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < 5; i++) {
      canvas.drawCircle(
        Offset(size.width * (i + 1) / 6, size.height / 2),
        10.0 + i * 4,
        Paint()..color = Colors.deepPurple.withValues(alpha: 0.3 + i * 0.15),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}