import 'package:flutter/material.dart';
import 'data/umuvyeyi_data.dart';

void main() {
  runApp(const UmuvyeyiMwizaApp());
}

class UmuvyeyiMwizaApp extends StatefulWidget {
  const UmuvyeyiMwizaApp({super.key});

  @override
  State<UmuvyeyiMwizaApp> createState() => _UmuvyeyiMwizaAppState();
}

class _UmuvyeyiMwizaAppState extends State<UmuvyeyiMwizaApp> {
  bool _isKirundi = false;
  bool _setupDone = false;
  String _parentRole = 'Parent';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UMUVYEYI MWIZA BURUNDI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00695C),
          primary: const Color(0xFF00695C),
          secondary: const Color(0xFFEF6C00),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F8F7),
      ),
      home: !_setupDone
          ? UmuvyeyiWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onStart: (role) {
                setState(() {
                  _parentRole = role;
                  _setupDone = true;
                });
              },
            )
          : UmuvyeyiMainShell(
              isKirundi: _isKirundi,
              parentRole: _parentRole,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onResetRole: () => setState(() => _setupDone = false),
            ),
    );
  }
}

class UmuvyeyiWelcomeScreen extends StatefulWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<String> onStart;

  const UmuvyeyiWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onStart,
  });

  @override
  State<UmuvyeyiWelcomeScreen> createState() => _UmuvyeyiWelcomeScreenState();
}

class _UmuvyeyiWelcomeScreenState extends State<UmuvyeyiWelcomeScreen> {
  String _selectedRole = 'Mère';

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final roles = [
      {'id': 'Père', 'fr': '👨 Je suis père', 'rn': '👨 Ndi data / se w’umwana'},
      {'id': 'Mère', 'fr': '👩 Je suis mère', 'rn': '👩 Ndi mama / nyina w’umwana'},
      {'id': 'Tuteur', 'fr': '🧑 Je suis tuteur ou tutrice', 'rn': '🧑 Ndi umurezi'},
      {'id': 'Autre', 'fr': '🏡 Autre responsable familial', 'rn': '🏡 Uwundi ajejwe umuryango'},
    ];

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF004D40), Color(0xFF00897B)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.family_restroom, color: Colors.white, size: 32),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'UMUVYEYI MWIZA',
                          style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? '« Kurera n’urukundo, gukingira n’ibanga. »'
                        : '« Éduquer avec amour, protéger avec responsabilité. »',
                    style: const TextStyle(color: Colors.amberAccent, fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    rn
                        ? 'Umwana wese akwiye gukura ahantu yumva akunzwe, yumvirwa kandi akingiwe.'
                        : 'Chaque enfant mérite de grandir dans un environnement où il se sent aimé, écouté, respecté et protégé.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              rn ? '1. Hitamwo ururimi' : '1. Choisir ma langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => widget.onLanguageChanged(s.first),
            ),
            const SizedBox(height: 18),
            Text(
              rn ? '2. Uri nde mu muryango ?' : '2. Mon profil parent',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            ...roles.map((r) {
              final selected = _selectedRole == r['id'];
              return Card(
                color: selected ? const Color(0xFFE0F2F1) : Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: selected ? const BorderSide(color: Color(0xFF00695C), width: 1.5) : BorderSide.none,
                ),
                child: ListTile(
                  title: Text(rn ? r['rn']! : r['fr']!, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  trailing: selected ? const Icon(Icons.check_circle, color: Color(0xFF00695C)) : null,
                  onTap: () => setState(() => _selectedRole = r['id']!),
                ),
              );
            }),
            const SizedBox(height: 20),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00695C),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.arrow_forward),
                label: Text(
                  rn ? 'Tangura' : 'Commencer',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: () => widget.onStart(_selectedRole),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UmuvyeyiMainShell extends StatefulWidget {
  final bool isKirundi;
  final String parentRole;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onResetRole;

  const UmuvyeyiMainShell({
    super.key,
    required this.isKirundi,
    required this.parentRole,
    required this.onLanguageChanged,
    required this.onResetRole,
  });

  @override
  State<UmuvyeyiMainShell> createState() => _UmuvyeyiMainShellState();
}

class _UmuvyeyiMainShellState extends State<UmuvyeyiMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      ParentSchoolScreen(isKirundi: rn),
      SituationsScreen(isKirundi: rn),
      ChildNeedsScreen(isKirundi: rn),
      CalmPauseScreen(isKirundi: rn),
      CommitmentsScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('UMUVYEYI MWIZA', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text(
              '${rn ? "Umuvyeyi" : "Profil"} : ${widget.parentRole}',
              style: const TextStyle(fontSize: 11, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: widget.onResetRole,
          ),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF00695C), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.school_outlined),
            selectedIcon: const Icon(Icons.school),
            label: rn ? 'Ishure' : 'École',
          ),
          NavigationDestination(
            icon: const Icon(Icons.question_answer_outlined),
            selectedIcon: const Icon(Icons.question_answer),
            label: rn ? 'Ibibazo' : 'Situations',
          ),
          NavigationDestination(
            icon: const Icon(Icons.child_care_outlined),
            selectedIcon: const Icon(Icons.child_care),
            label: rn ? 'Umwana' : 'Enfant',
          ),
          NavigationDestination(
            icon: const Icon(Icons.self_improvement_outlined),
            selectedIcon: const Icon(Icons.self_improvement),
            label: rn ? 'Akaruhuko' : 'Pause',
          ),
          NavigationDestination(
            icon: const Icon(Icons.handshake_outlined),
            selectedIcon: const Icon(Icons.handshake),
            label: rn ? 'Isezerano' : 'Engager',
          ),
        ],
      ),
    );
  }
}

class ParentSchoolScreen extends StatefulWidget {
  final bool isKirundi;
  const ParentSchoolScreen({super.key, required this.isKirundi});

  @override
  State<ParentSchoolScreen> createState() => _ParentSchoolScreenState();
}

class _ParentSchoolScreenState extends State<ParentSchoolScreen> {
  final Set<int> _done = {1};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final progress = _done.length / parentModules.length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE0F2F1),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rn ? 'Ishure ry’abavyeyi' : 'Mon école des parents',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF004D40)),
                ),
                const SizedBox(height: 6),
                Text('${(progress * 100).round()} % — ${_done.length} / ${parentModules.length}'),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(6),
                  color: const Color(0xFF00695C),
                  backgroundColor: Colors.white,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...parentModules.map((m) {
          final isDone = _done.contains(m.number);
          final pts = rn ? m.pointsRn : m.pointsFr;
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ExpansionTile(
              leading: CircleAvatar(
                backgroundColor: isDone ? const Color(0xFF00695C) : Colors.grey.shade300,
                child: isDone
                    ? const Icon(Icons.check, color: Colors.white, size: 18)
                    : Text('${m.number}', style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
              ),
              title: Text(rn ? m.titleRn : m.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5)),
              subtitle: Text(rn ? m.summaryRn : m.summaryFr, style: const TextStyle(fontSize: 12)),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...pts.map((p) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $p', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                          )),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDone ? Colors.grey.shade600 : const Color(0xFF00695C),
                          foregroundColor: Colors.white,
                        ),
                        icon: Icon(isDone ? Icons.replay : Icons.check_circle_outline),
                        label: Text(isDone ? (rn ? 'Vyarangiye ✓' : 'Terminé ✓') : (rn ? 'Heza iki cigwa' : 'Marquer comme lu')),
                        onPressed: () {
                          setState(() {
                            if (isDone) {
                              _done.remove(m.number);
                            } else {
                              _done.add(m.number);
                            }
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class SituationsScreen extends StatefulWidget {
  final bool isKirundi;
  const SituationsScreen({super.key, required this.isKirundi});

  @override
  State<SituationsScreen> createState() => _SituationsScreenState();
}

class _SituationsScreenState extends State<SituationsScreen> {
  int _idx = 0;
  int? _chosen;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final s = parentSituations[_idx];
    final opts = rn ? s.optionsRn : s.optionsFr;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          '${rn ? "Ikarorero" : "Situation"} ${_idx + 1} / ${parentSituations.length}',
          style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF00695C)),
        ),
        const SizedBox(height: 8),
        Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(rn ? s.scenarioRn : s.scenarioFr, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 12),
        ...List.generate(opts.length, (i) {
          Color? bg;
          if (_chosen != null) {
            if (i == s.bestIndex) bg = Colors.green.shade100;
            if (i == _chosen && i != s.bestIndex) bg = Colors.red.shade100;
          }
          return Card(
            color: bg,
            child: ListTile(
              title: Text(opts[i], style: const TextStyle(fontSize: 14)),
              onTap: () => setState(() => _chosen = i),
            ),
          );
        }),
        if (_chosen != null) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFE0F2F1), borderRadius: BorderRadius.circular(10)),
            child: Text(rn ? s.feedbackRn : s.feedbackFr, style: const TextStyle(fontSize: 13.5)),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00695C), foregroundColor: Colors.white),
            onPressed: () {
              setState(() {
                _chosen = null;
                _idx = (_idx + 1) % parentSituations.length;
              });
            },
            child: Text(rn ? 'Ikindi kibazo' : 'Situation suivante'),
          ),
        ],
      ],
    );
  }
}

class ChildNeedsScreen extends StatelessWidget {
  final bool isKirundi;
  const ChildNeedsScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: childNeedTips.length,
      itemBuilder: (context, i) {
        final item = childNeedTips[i];
        final list = rn ? item.adviceRn : item.adviceFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            initiallyExpanded: i == 0,
            leading: const Icon(Icons.favorite, color: Color(0xFFEF6C00)),
            title: Text(rn ? item.titleRn : item.titleFr, style: const TextStyle(fontWeight: FontWeight.bold)),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: list.map((a) => Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text('• $a', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                      )).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class CalmPauseScreen extends StatefulWidget {
  final bool isKirundi;
  const CalmPauseScreen({super.key, required this.isKirundi});

  @override
  State<CalmPauseScreen> createState() => _CalmPauseScreenState();
}

class _CalmPauseScreenState extends State<CalmPauseScreen> {
  int _step = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final stepsFr = [
      'Arrêtez-vous un instant avant de parler ou de corriger.',
      'Inspirez lentement par le nez pendant 4 secondes.',
      'Bloquez doucement votre respiration pendant 4 secondes.',
      'Expirez lentement par la bouche pendant 6 secondes.',
      'Répétez 3 fois, puis parlez calmement à votre enfant.',
    ];
    final stepsRn = [
      'Banza uhagarare akanya gato imbere yo kuvuga.',
      'Injiza impwemu mu mazuru buhorobuhoro.',
      'Guma ufashe impwemu akanya gato.',
      'Sohora impwemu buhorobuhoro.',
      'Subiramwo gatatu, hanyuma uvugane n’umwana utekanye.',
    ];
    final steps = rn ? stepsRn : stepsFr;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.self_improvement, size: 72, color: Color(0xFF00695C)),
          const SizedBox(height: 12),
          Text(
            rn ? 'Akaruhuko imbere yo gukosora umwana' : 'Ma pause avant de corriger',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF004D40)),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            rn
                ? 'Intumbero yawe ni ukumwigisha, si ukumutera ubwoba.'
                : 'Votre objectif est de lui apprendre quelque chose, pas de lui faire peur.',
            style: const TextStyle(fontSize: 14, color: Colors.black54),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Card(
            color: const Color(0xFFE0F2F1),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                steps[_step],
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF004D40)),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00695C),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
            ),
            icon: const Icon(Icons.arrow_forward),
            label: Text(rn ? 'Intambwe ikurikira' : 'Étape suivante'),
            onPressed: () => setState(() => _step = (_step + 1) % steps.length),
          ),
        ],
      ),
    );
  }
}

class CommitmentsScreen extends StatefulWidget {
  final bool isKirundi;
  const CommitmentsScreen({super.key, required this.isKirundi});

  @override
  State<CommitmentsScreen> createState() => _CommitmentsScreenState();
}

class _CommitmentsScreenState extends State<CommitmentsScreen> {
  final Set<String> _checked = {'c2'};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'Ivyo niyemeje nk’umuvyeyi' : 'Mes engagements de la semaine',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF004D40)),
        ),
        const SizedBox(height: 8),
        ...weeklyCommitments.map((c) {
          final isOn = _checked.contains(c.id);
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: CheckboxListTile(
              value: isOn,
              activeColor: const Color(0xFF00695C),
              title: Text(rn ? c.textRn : c.textFr, style: const TextStyle(fontSize: 14)),
              onChanged: (v) {
                setState(() {
                  if (v == true) {
                    _checked.add(c.id);
                  } else {
                    _checked.remove(c.id);
                  }
                });
              },
            ),
          );
        }),
      ],
    );
  }
}
