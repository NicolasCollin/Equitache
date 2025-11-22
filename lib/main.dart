import 'package:flutter/material.dart';

void main() {
  runApp(const EquitacheApp());
}

class EquitacheApp extends StatelessWidget {
  const EquitacheApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Equitâche',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFFB6C1)),
        scaffoldBackgroundColor: const Color(0xFFFFF7F2),
        useMaterial3: true,
        fontFamily: 'Helvetica',
      ),
      home: const MainScaffold(),
    );
  }
}

// ---------------------------------------------------
//   MODELES PARTAGES
// ---------------------------------------------------

enum TaskDifficulty { easy, medium, hard }

class TaskItem {
  TaskItem({
    required this.name,
    required this.frequency,
    required this.difficulty,
    this.assignedMember,
  });

  final String name;
  final String frequency;
  final TaskDifficulty difficulty;
  final Member? assignedMember;
}

class Member {
  Member({
    required this.name,
    required this.color,
    required this.skinTone,
    required this.hair,
    required this.eyes,
  });

  final String name;
  final Color color;
  final String skinTone;
  final String hair;
  final String eyes;
}

// ---------------------------------------------------
//   STRUCTURE AVEC ETAT CENTRALISÉ
// ---------------------------------------------------

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _currentIndex = 0;

  final List<TaskItem> _tasks = [];
  final List<Member> _members = [];

  void addTask(TaskItem t) {
    setState(() => _tasks.add(t));
  }

  void addMember(Member m) {
    setState(() => _members.add(m));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      AccueilScreen(members: _members, tasks: _tasks),
      PlanningScreen(tasks: _tasks, members: _members),
      TasksScreen(tasks: _tasks, onAddTask: addTask, members: _members),
      HouseholdScreen(members: _members, onAddMember: addMember),
      const SettingsScreen(),
    ];

    final titles = [
      'Accueil', 'Planning', 'Tâches', 'Foyer', 'Réglages'
    ];

    return Scaffold(
      appBar: AppBar(title: Text(titles[_currentIndex]), centerTitle: true),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Planning'),
          BottomNavigationBarItem(icon: Icon(Icons.checklist), label: 'Tâches'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Foyer'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Réglages'),
        ],
      ),
    );
  }
}

// ---------------------------------------------------
//   ACCUEIL
// ---------------------------------------------------

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({super.key, required this.members, required this.tasks});

  final List<Member> members;
  final List<TaskItem> tasks;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Bienvenue sur Equitâche',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Organisez votre foyer en toute simplicité.',
              style: TextStyle(fontSize: 16)),
          const SizedBox(height: 24),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Aperçu du foyer',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                Text('${members.length} membre(s)'),
                Text('${tasks.length} tâche(s)'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------
//   PLANNING — affiche automatiquement tâches + membres
// ---------------------------------------------------

class PlanningScreen extends StatelessWidget {
  const PlanningScreen({super.key, required this.tasks, required this.members});

  final List<TaskItem> tasks;
  final List<Member> members;

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty || members.isEmpty) {
      return const Center(
        child: Text('Ajoutez au moins 1 tâche et 1 membre pour générer un planning.'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tasks.length,
      itemBuilder: (context, i) {
        final t = tasks[i];
        return Card(
          child: ListTile(
            title: Text(t.name),
            subtitle: Text('Récurrence : ${t.frequency}'),
            trailing: CircleAvatar(
              backgroundColor: members[i % members.length].color,
              child: Text(members[i % members.length].name[0].toUpperCase()),
            ),
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------
//   TACHES — AVEC SAUVEGARDE
// ---------------------------------------------------

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key, required this.tasks, required this.onAddTask, required this.members});

  final List<TaskItem> tasks;
  final Function(TaskItem) onAddTask;
  final List<Member> members;

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  Future<void> _openAddTaskDialog() async {
    final nameController = TextEditingController();
    final freqController = TextEditingController();
    TaskDifficulty difficulty = TaskDifficulty.medium;
    Member? selectedMember;

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateDialog) => AlertDialog(
          title: const Text('Ajouter une tâche'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(decoration: const InputDecoration(labelText: 'Nom'), controller: nameController),
                TextField(decoration: const InputDecoration(labelText: 'Récurrence'), controller: freqController),
                DropdownButtonFormField<TaskDifficulty>(
                  value: difficulty,
                  items: const [
                    DropdownMenuItem(value: TaskDifficulty.easy, child: Text('Facile')),
                    DropdownMenuItem(value: TaskDifficulty.medium, child: Text('Moyenne')),
                    DropdownMenuItem(value: TaskDifficulty.hard, child: Text('Difficile')),
                  ],
                  onChanged: (v) => setStateDialog(() => difficulty = v!),
                ),
                if (widget.members.isNotEmpty)
                  DropdownButtonFormField<Member>(
                    decoration: const InputDecoration(labelText: 'Assigner à'),
                    items: widget.members
                        .map((m) => DropdownMenuItem(value: m, child: Text(m.name)))
                        .toList(),
                    onChanged: (v) => setStateDialog(() => selectedMember = v),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.trim().isEmpty) return;
                widget.onAddTask(TaskItem(
                  name: nameController.text.trim(),
                  frequency: freqController.text.trim().isEmpty
                      ? 'Quotidien'
                      : freqController.text.trim(),
                  difficulty: difficulty,
                  assignedMember: selectedMember,
                ));
                Navigator.pop(context);
              },
              child: const Text('Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Tâches du foyer',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ElevatedButton.icon(
                onPressed: _openAddTaskDialog,
                icon: const Icon(Icons.add),
                label: const Text('Ajouter'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Créez vos tâches avec leur récurrence et leur difficulté.',
              style: TextStyle(fontSize: 14)),
          const SizedBox(height: 16),
          Expanded(
            child: widget.tasks.isEmpty
                ? const Center(
                    child: Text(
                      'Aucune tâche pour le moment.\nAjoutez votre première tâche avec le bouton "Ajouter".',
                      textAlign: TextAlign.center,
                    ),
                  )
                : ListView.builder(
                    itemCount: widget.tasks.length,
                    itemBuilder: (context, index) {
                      final t = widget.tasks[index];
                      String diffLabel;
                      Color diffColor;
                      switch (t.difficulty) {
                        case TaskDifficulty.easy:
                          diffLabel = 'Facile';
                          diffColor = Colors.green.shade100;
                          break;
                        case TaskDifficulty.medium:
                          diffLabel = 'Moyenne';
                          diffColor = Colors.orange.shade100;
                          break;
                        case TaskDifficulty.hard:
                          diffLabel = 'Difficile';
                          diffColor = Colors.red.shade100;
                          break;
                      }
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: Container(
                            width: 10,
                            height: double.infinity,
                            decoration: BoxDecoration(
                              color: diffColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          title: Text(
                            t.name,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text('${t.frequency} • $diffLabel'),
                          trailing: t.assignedMember != null
                              ? CircleAvatar(
                                  backgroundColor: t.assignedMember!.color,
                                  child: Text(t.assignedMember!.name[0].toUpperCase()),
                                )
                              : null,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------
//   FOYER — AVEC SAUVEGARDE
// ---------------------------------------------------

class HouseholdScreen extends StatefulWidget {
  const HouseholdScreen({super.key, required this.members, required this.onAddMember});

  final List<Member> members;
  final Function(Member) onAddMember;

  @override
  State<HouseholdScreen> createState() => _HouseholdScreenState();
}

class _HouseholdScreenState extends State<HouseholdScreen> {
  final List<Color> _availableColors = [
    Colors.pink.shade100,
    Colors.blue.shade100,
    Colors.green.shade100,
    Colors.orange.shade100,
    Colors.purple.shade100,
  ];

  Future<void> _openAddMemberDialog() async {
    final nameController = TextEditingController();
    String skinTone = 'Peau claire';
    String hair = 'Cheveux bruns';
    String eyes = 'Yeux marron';
    Color selectedColor = _availableColors.first;

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateDialog) => AlertDialog(
          title: const Text('Ajouter un membre du foyer'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Prénom'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: skinTone,
                  decoration: const InputDecoration(labelText: 'Teinte de peau'),
                  items: const [
                    DropdownMenuItem(value: 'Peau claire', child: Text('Peau claire')),
                    DropdownMenuItem(value: 'Peau moyenne', child: Text('Peau moyenne')),
                    DropdownMenuItem(value: 'Peau foncée', child: Text('Peau foncée')),
                  ],
                  onChanged: (v) => setStateDialog(() => skinTone = v!),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: hair,
                  decoration: const InputDecoration(labelText: 'Cheveux'),
                  items: const [
                    DropdownMenuItem(value: 'Cheveux bruns', child: Text('Cheveux bruns')),
                    DropdownMenuItem(value: 'Cheveux blonds', child: Text('Cheveux blonds')),
                    DropdownMenuItem(value: 'Cheveux roux', child: Text('Cheveux roux')),
                    DropdownMenuItem(value: 'Cheveux noirs', child: Text('Cheveux noirs')),
                  ],
                  onChanged: (v) => setStateDialog(() => hair = v!),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: eyes,
                  decoration: const InputDecoration(labelText: 'Yeux'),
                  items: const [
                    DropdownMenuItem(value: 'Yeux marron', child: Text('Yeux marron')),
                    DropdownMenuItem(value: 'Yeux bleus', child: Text('Yeux bleus')),
                    DropdownMenuItem(value: 'Yeux verts', child: Text('Yeux verts')),
                  ],
                  onChanged: (v) => setStateDialog(() => eyes = v!),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<Color>(
                  value: selectedColor,
                  decoration: const InputDecoration(labelText: 'Couleur associée (fond des tâches)'),
                  items: _availableColors
                      .map((c) => DropdownMenuItem(
                            value: c,
                            child: SizedBox(
                              height: 24,
                              width: 24,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: c,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                            ),
                          ))
                      .toList(),
                  onChanged: (v) => setStateDialog(() => selectedColor = v!),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.trim().isEmpty) return;
                widget.onAddMember(Member(
                  name: nameController.text.trim(),
                  color: selectedColor,
                  skinTone: skinTone,
                  hair: hair,
                  eyes: eyes,
                ));
                Navigator.pop(context);
              },
              child: const Text('Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Membres du foyer',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ElevatedButton.icon(
                onPressed: _openAddMemberDialog,
                icon: const Icon(Icons.add),
                label: const Text('Ajouter'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Créez les membres avec une couleur associée (utilisée plus tard sur leurs tâches).',
            style: TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: widget.members.isEmpty
                ? const Center(
                    child: Text(
                      'Aucun membre pour le moment.\nAjoutez un membre avec le bouton "Ajouter".',
                      textAlign: TextAlign.center,
                    ),
                  )
                : ListView.builder(
                    itemCount: widget.members.length,
                    itemBuilder: (context, index) {
                      final m = widget.members[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: m.color,
                            child: Text(m.name[0].toUpperCase()),
                          ),
                          title: Text(m.name),
                          subtitle: Text('${m.skinTone} • ${m.hair} • ${m.eyes}'),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------
//   RÉGLAGES
// ---------------------------------------------------

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Réglages — paramètres à implémenter (langue, thèmes, etc.)'),
    );
  }
}