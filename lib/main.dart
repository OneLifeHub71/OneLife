import 'package:material_ui/material_ui.dart';
void main() => runApp(const OneLifeApp());

class OneLifeApp extends StatefulWidget {
  const OneLifeApp({super.key});
  @override
  State<OneLifeApp> createState() => _OneLifeAppState();
}

class _OneLifeAppState extends State<OneLifeApp> {
  bool german = false;
  int selected = 0;
  final tasks = <LifeTask>[
    LifeTask('Pay electricity bill', false),
    LifeTask('Check school appointment', false),
    LifeTask('Review important letters', true),
  ];
  final budgetController = TextEditingController(text: '250');

  @override
  void dispose() {
    budgetController.dispose();
    super.dispose();
  }

  String tr(String en, String de) => german ? de : en;

  @override
  Widget build(BuildContext context) {
    final pages = [
      _home(),
      _letters(),
      _tasks(),
      _money(),
      _family(),
    ];
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'OneLife',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF247A60),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F9F8),
        cardTheme: CardThemeData(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('OneLife', style: TextStyle(fontWeight: FontWeight.w800)),
          actions: [
            TextButton(
              onPressed: () => setState(() => german = !german),
              child: Text(german ? 'DE' : 'EN'),
            ),
          ],
        ),
        body: SafeArea(child: pages[selected]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selected,
          onDestinationSelected: (value) => setState(() => selected = value),
          destinations: [
            NavigationDestination(icon: const Icon(Icons.home_outlined), label: tr('Home', 'Start')),
            NavigationDestination(icon: const Icon(Icons.description_outlined), label: tr('Letters', 'Briefe')),
            NavigationDestination(icon: const Icon(Icons.checklist), label: tr('Tasks', 'Aufgaben')),
            NavigationDestination(icon: const Icon(Icons.account_balance_wallet_outlined), label: tr('Money', 'Geld')),
            NavigationDestination(icon: const Icon(Icons.people_outline), label: tr('Family', 'Familie')),
          ],
        ),
      ),
    );
  }

  Widget _home() => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      Text(tr('Good morning!', 'Guten Morgen!'), style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
      const SizedBox(height: 5),
      Text(tr('Let’s make today a little easier.', 'Machen wir den Alltag ein bisschen einfacher.')),
      const SizedBox(height: 20),
      GridView.count(
        crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.35,
        children: [
          _feature(Icons.description_outlined, tr('My letters', 'Meine Briefe'), tr('Understand documents', 'Dokumente verstehen'), 1),
          _feature(Icons.event_available, tr('My tasks', 'Meine Aufgaben'), tr('Plans and reminders', 'Planung und Erinnerungen'), 2),
          _feature(Icons.wallet_outlined, tr('My money', 'Mein Geld'), tr('Budget overview', 'Budgetübersicht'), 3),
          _feature(Icons.family_restroom, tr('My family', 'Meine Familie'), tr('Family organisation', 'Familienorganisation'), 4),
        ],
      ),
      const SizedBox(height: 18),
      Card(child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(tr('Today’s checklist', 'Heutige Aufgaben'), style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...tasks.take(3).map((task) => CheckboxListTile(
            contentPadding: EdgeInsets.zero, dense: true, value: task.done, title: Text(task.title),
            onChanged: (v) => setState(() => task.done = v ?? false),
          )),
        ]),
      )),
      const SizedBox(height: 12),
      Card(color: const Color(0xFF18364A), child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('✦ OneLife Assistant', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17)),
          const SizedBox(height: 6),
          Text(tr('Help with letters, planning and everyday questions.', 'Hilfe bei Briefen, Planung und Alltagsfragen.'), style: const TextStyle(color: Colors.white70)),
          TextButton(onPressed: () => setState(() => selected = 1), child: Text(tr('Get started →', 'Los geht’s →'), style: const TextStyle(color: Colors.white))),
        ]),
      )),
    ],
  );

  Widget _feature(IconData icon, String title, String subtitle, int page) => InkWell(
    borderRadius: BorderRadius.circular(18),
    onTap: () => setState(() => selected = page),
    child: Card(child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(icon, color: Theme.of(context).colorScheme.primary, size: 28),
        const SizedBox(height: 9),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 3),
        Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
      ]),
    )),
  );

  Widget _letters() => ListView(padding: const EdgeInsets.all(18), children: [
    Text(tr('My letters', 'Meine Briefe'), style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
    const SizedBox(height: 8),
    Text(tr('Understand German paperwork in plain language.', 'Deutsche Schreiben in verständlicher Sprache verstehen.')),
    const SizedBox(height: 18),
    Card(child: Padding(padding: const EdgeInsets.all(20), child: Column(children: [
      const Icon(Icons.cloud_upload_outlined, size: 48),
      const SizedBox(height: 12),
      Text(tr('Document assistant is coming next', 'Der Dokumentenassistent kommt als Nächstes'), style: const TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Text(tr(
        'Secure cloud upload, explanation and translation will be added after the private backend and automatic deletion workflow are tested. This starter does not upload or store documents.',
        'Sicherer Cloud-Upload, Erklärung und Übersetzung folgen nach Tests des privaten Backends und der automatischen Löschung. Diese Starterversion lädt keine Dokumente hoch und speichert keine Dokumente.',
      ), textAlign: TextAlign.center),
      const SizedBox(height: 12),
      const Chip(label: Text('Not connected yet')),
    ]))),
    const SizedBox(height: 12),
    Text(tr('Planned features', 'Geplante Funktionen'), style: Theme.of(context).textTheme.titleMedium),
    ListTile(leading: const Icon(Icons.translate), title: Text(tr('Plain-language explanations', 'Erklärungen in einfacher Sprache'))),
    ListTile(leading: const Icon(Icons.event), title: Text(tr('Deadline detection', 'Erkennung von Fristen'))),
    ListTile(leading: const Icon(Icons.reply), title: Text(tr('Reply drafting', 'Antwortentwürfe'))),
  ]);

  Widget _tasks() => StatefulBuilder(builder: (context, localSetState) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      Text(tr('My tasks', 'Meine Aufgaben'), style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      ...tasks.asMap().entries.map((entry) => Card(child: CheckboxListTile(
        value: entry.value.done, title: Text(entry.value.title),
        onChanged: (v) => setState(() => entry.value.done = v ?? false),
      ))),
      const SizedBox(height: 12),
      FilledButton.icon(
        onPressed: () async {
          final controller = TextEditingController();
          final result = await showDialog<String>(context: context, builder: (context) => AlertDialog(
            title: Text(tr('Add a task', 'Aufgabe hinzufügen')),
            content: TextField(controller: controller, autofocus: true, decoration: InputDecoration(hintText: tr('Task name', 'Aufgabenname'))),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: Text(tr('Cancel', 'Abbrechen'))),
              FilledButton(onPressed: () => Navigator.pop(context, controller.text.trim()), child: Text(tr('Add', 'Hinzufügen'))),
            ],
          ));
          if (result != null && result.isNotEmpty) setState(() => tasks.add(LifeTask(result, false)));
        },
        icon: const Icon(Icons.add), label: Text(tr('Add a task', 'Aufgabe hinzufügen')),
      ),
    ],
  ));

  Widget _money() => ListView(padding: const EdgeInsets.all(18), children: [
    Text(tr('My money', 'Mein Geld'), style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
    const SizedBox(height: 8),
    Text(tr('A simple personal budget tracker.', 'Ein einfacher persönlicher Budgetplaner.')),
    const SizedBox(height: 18),
    Card(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(tr('Monthly spending limit (€)', 'Monatliches Ausgabenlimit (€)')),
      const SizedBox(height: 8),
      TextField(controller: budgetController, keyboardType: TextInputType.number, decoration: const InputDecoration(prefixText: '€ ', border: OutlineInputBorder())),
      const SizedBox(height: 8),
      Text(tr('Demo only — no bank account is connected.', 'Nur Demo — kein Bankkonto verbunden.'), style: Theme.of(context).textTheme.bodySmall),
    ]))),
    const SizedBox(height: 12),
    Text(tr('Coming later: bills, income, expenses and savings goals.', 'Demnächst: Rechnungen, Einnahmen, Ausgaben und Sparziele.')),
  ]);

  Widget _family() => ListView(padding: const EdgeInsets.all(18), children: [
    Text(tr('My family', 'Meine Familie'), style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
    const SizedBox(height: 8),
    Text(tr('Keep family responsibilities organised.', 'Familienaufgaben übersichtlich organisieren.')),
    const SizedBox(height: 12),
    Card(child: ListTile(leading: const Icon(Icons.school_outlined), title: Text(tr('School and education', 'Schule und Bildung')), subtitle: Text(tr('School dates, parent meetings and homework reminders.', 'Schultermine, Elterngespräche und Hausaufgabenerinnerungen.')))),
    Card(child: ListTile(leading: const Icon(Icons.calendar_month), title: Text(tr('Family calendar', 'Familienkalender')), subtitle: Text(tr('Birthdays, appointments and important dates.', 'Geburtstage, Termine und wichtige Daten.')))),
  ]);
}

class LifeTask {
  LifeTask(this.title, this.done);
  final String title;
  bool done;
}
