import 'package:flutter/material.dart';

void main() {
  runApp(const WeckerApp());
}

class WeckerApp extends StatelessWidget {
  const WeckerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wecker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}

// --- Datenmodell ---

class Alarm {
  String label;
  TimeOfDay time;
  bool active;

  Alarm({required this.label, required this.time, this.active = true});
}

class AlarmGroup {
  String name;
  bool active;
  List<Alarm> alarms;

  AlarmGroup({required this.name, this.active = true, required this.alarms});
}

// --- Hauptscreen ---

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<AlarmGroup> groups = [
    AlarmGroup(
      name: 'Frühschicht',
      alarms: [
        Alarm(label: 'Aufstehen', time: const TimeOfDay(hour: 5, minute: 0)),
        Alarm(label: 'Nochmal', time: const TimeOfDay(hour: 5, minute: 15)),
      ],
    ),
    AlarmGroup(
      name: 'Spätschicht',
      alarms: [
        Alarm(label: 'Aufstehen', time: const TimeOfDay(hour: 9, minute: 0)),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wecker'),
      ),
      body: ListView.builder(
        itemCount: groups.length,
        itemBuilder: (context, index) {
          final group = groups[index];
          return GroupTile(
            group: group,
            onGroupToggle: (value) {
              setState(() {
                group.active = value;
              });
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}

// --- Gruppen-Widget ---

class GroupTile extends StatefulWidget {
  final AlarmGroup group;
  final ValueChanged<bool> onGroupToggle;

  const GroupTile({
    super.key,
    required this.group,
    required this.onGroupToggle,
  });

  @override
  State<GroupTile> createState() => _GroupTileState();
}

class _GroupTileState extends State<GroupTile> {
  bool expanded = true;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Column(
        children: [
          ListTile(
            leading: IconButton(
              icon: Icon(expanded ? Icons.expand_less : Icons.expand_more),
              onPressed: () {
                setState(() {
                  expanded = !expanded;
                });
              },
            ),
            title: Text(
              widget.group.name,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            trailing: Switch(
              value: widget.group.active,
              onChanged: widget.onGroupToggle,
            ),
          ),
          if (expanded)
            ...widget.group.alarms.map((alarm) => AlarmTile(alarm: alarm)),
        ],
      ),
    );
  }
}

// --- Alarm-Widget ---

class AlarmTile extends StatefulWidget {
  final Alarm alarm;

  const AlarmTile({super.key, required this.alarm});

  @override
  State<AlarmTile> createState() => _AlarmTileState();
}

class _AlarmTileState extends State<AlarmTile> {
  @override
  Widget build(BuildContext context) {
    final time = widget.alarm.time;
    final timeString =
        '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';

    return ListTile(
      contentPadding: const EdgeInsets.only(left: 32, right: 16),
      title: Text(
        timeString,
        style: const TextStyle(fontSize: 22),
      ),
      subtitle: Text(widget.alarm.label),
      trailing: Switch(
        value: widget.alarm.active,
        onChanged: (value) {
          setState(() {
            widget.alarm.active = value;
          });
        },
      ),
    );
  }
}