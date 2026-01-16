import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const CGPACalculatorApp());
}

class CGPACalculatorApp extends StatelessWidget {
  const CGPACalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GPA & CGPA Calculator',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00BFA6), // Teal
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4FBFA),
      ),
      home: const Home(),
    );
  }
}

/* ---------------- HOME WITH NAV ---------------- */

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: const [
          GPAScreen(),
          CGPAManualScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (value) => setState(() => currentIndex = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.school), label: 'GPA'),
          NavigationDestination(icon: Icon(Icons.calculate), label: 'CGPA'),
        ],
      ),
    );
  }
}

/* ---------------- COMMON UI ---------------- */

class AppBackground extends StatelessWidget {
  final Widget child;
  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF4FBFA),
            Color(0xFFE6F7FF),
          ],
        ),
      ),
      child: child,
    );
  }
}

class SummaryTopCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;

  const SummaryTopCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            blurRadius: 20,
            offset: Offset(0, 10),
            color: Color(0x14000000),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              color: primary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(icon, color: primary, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData icon;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54,
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(
          text,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 84,
              width: 84,
              decoration: BoxDecoration(
                color: primary.withOpacity(0.12),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(icon, size: 42, color: primary),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}

/* ---------------- LINKEDIN FOOTER ---------------- */

class LinkedInFooter extends StatelessWidget {
  const LinkedInFooter({super.key});

  static const String linkedInUrl =
      "https://www.linkedin.com/in/ambrish-jeyan-t/";

  Future<void> _openLinkedIn(BuildContext context) async {
    final uri = Uri.parse(linkedInUrl);

    if (!await canLaunchUrl(uri)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Cannot open the link")),
      );
      return;
    }

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => _openLinkedIn(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.link, size: 18, color: primary),
              const SizedBox(width: 6),
              const Text(
                "Follow on LinkedIn • Ambrish Jeyan T",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Colors.black54,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ---------------- GPA SCREEN ---------------- */

class GPAScreen extends StatefulWidget {
  const GPAScreen({super.key});

  @override
  State<GPAScreen> createState() => _GPAScreenState();
}

class _GPAScreenState extends State<GPAScreen> {
  final List<Subject> subjects = [];

  final Map<String, double> gradePoints = {
    "O": 10,
    "A+": 9,
    "A": 8,
    "B+": 7,
    "B": 6,
    "C": 5,
    "U": 0,
  };

  double? gpa;

  void calculateGPA() {
    double totalPoints = 0;
    int totalCredits = 0;

    for (var s in subjects) {
      double gp = gradePoints[s.grade] ?? 0;
      totalPoints += (s.credits * gp);
      totalCredits += s.credits;
    }

    if (totalCredits == 0) {
      setState(() => gpa = null);
      return;
    }

    setState(() {
      gpa = totalPoints / totalCredits;
    });
  }

  void addSubjectDialog() {
    final nameController = TextEditingController();
    final creditsController = TextEditingController();
    String selectedGrade = "O";

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add Subject"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Subject Name",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: creditsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Credits",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: selectedGrade,
                decoration: const InputDecoration(
                  labelText: "Grade",
                  border: OutlineInputBorder(),
                ),
                items: gradePoints.keys
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (val) => selectedGrade = val ?? "O",
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            FilledButton(
              onPressed: () {
                final name = nameController.text.trim();
                final credits = int.tryParse(creditsController.text.trim());

                if (name.isEmpty || credits == null || credits <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Enter valid details")),
                  );
                  return;
                }

                setState(() {
                  subjects.add(
                    Subject(name: name, credits: credits, grade: selectedGrade),
                  );
                  gpa = null;
                });

                Navigator.pop(context);
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  void deleteSubject(int index) {
    setState(() {
      subjects.removeAt(index);
      gpa = null;
    });
  }

  void clearAll() {
    setState(() {
      subjects.clear();
      gpa = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text("GPA Calculator"),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          actions: [
            IconButton(
              onPressed: subjects.isEmpty ? null : clearAll,
              icon: const Icon(Icons.delete_sweep),
              tooltip: "Clear All",
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: addSubjectDialog,
          child: const Icon(Icons.add),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SummaryTopCard(
                title: "Current GPA",
                value: gpa == null ? "--" : gpa!.toStringAsFixed(2),
                subtitle: "Add subjects and click Calculate",
                icon: Icons.school_rounded,
              ),
              const SizedBox(height: 14),
              Expanded(
                child: subjects.isEmpty
                    ? const EmptyState(
                        icon: Icons.menu_book_rounded,
                        title: "No subjects added",
                        subtitle: "Click + to add subject, credits and grade.",
                      )
                    : ListView.builder(
                        itemCount: subjects.length,
                        itemBuilder: (context, index) {
                          final s = subjects[index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: const [
                                BoxShadow(
                                  blurRadius: 16,
                                  offset: Offset(0, 6),
                                  color: Color(0x14000000),
                                )
                              ],
                            ),
                            child: ListTile(
                              title: Text(
                                s.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              subtitle: Text(
                                "Credits: ${s.credits}  •  Grade: ${s.grade}",
                              ),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () => deleteSubject(index),
                              ),
                            ),
                          );
                        },
                      ),
              ),
              PrimaryButton(
                text: "Calculate GPA",
                icon: Icons.calculate_rounded,
                onPressed: subjects.isEmpty ? null : calculateGPA,
              ),
              const LinkedInFooter(),
            ],
          ),
        ),
      ),
    );
  }
}

/* ---------------- CGPA SCREEN ---------------- */

class CGPAManualScreen extends StatefulWidget {
  const CGPAManualScreen({super.key});

  @override
  State<CGPAManualScreen> createState() => _CGPAManualScreenState();
}

class _CGPAManualScreenState extends State<CGPAManualScreen> {
  final List<SemesterSimple> semesters = [];
  double? cgpa;

  void addSemesterDialog() {
    final semController = TextEditingController();
    final gpaController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add Semester GPA"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: semController,
                decoration: const InputDecoration(
                  labelText: "Semester Name",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: gpaController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: "Semester GPA",
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            FilledButton(
              onPressed: () {
                final semName = semController.text.trim();
                final gpa = double.tryParse(gpaController.text.trim());

                if (semName.isEmpty || gpa == null || gpa < 0 || gpa > 10) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Enter valid values ")),
                  );
                  return;
                }

                setState(() {
                  semesters.add(SemesterSimple(name: semName, gpa: gpa));
                  cgpa = null;
                });

                Navigator.pop(context);
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  void calculateCGPA() {
    if (semesters.isEmpty) return;

    double total = 0;
    for (var s in semesters) {
      total += s.gpa;
    }

    setState(() {
      cgpa = total / semesters.length;
    });
  }

  void deleteSemester(int index) {
    setState(() {
      semesters.removeAt(index);
      cgpa = null;
    });
  }

  void clearAll() {
    setState(() {
      semesters.clear();
      cgpa = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text("CGPA Calculator"),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          actions: [
            IconButton(
              onPressed: semesters.isEmpty ? null : clearAll,
              icon: const Icon(Icons.delete_sweep),
              tooltip: "Clear All",
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: addSemesterDialog,
          child: const Icon(Icons.add),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SummaryTopCard(
                title: "Current CGPA",
                value: cgpa == null ? "--" : cgpa!.toStringAsFixed(2),
                subtitle: "Add semester GPA and calculate",
                icon: Icons.star_rounded,
              ),
              const SizedBox(height: 14),
              Expanded(
                child: semesters.isEmpty
                    ? const EmptyState(
                        icon: Icons.timeline_rounded,
                        title: "No semesters added",
                        subtitle: "Click + and add each semester GPA.",
                      )
                    : ListView.builder(
                        itemCount: semesters.length,
                        itemBuilder: (context, index) {
                          final s = semesters[index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: const [
                                BoxShadow(
                                  blurRadius: 16,
                                  offset: Offset(0, 6),
                                  color: Color(0x14000000),
                                )
                              ],
                            ),
                            child: ListTile(
                              title: Text(
                                s.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              subtitle: Text(
                                "GPA: ${s.gpa.toStringAsFixed(2)}",
                              ),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () => deleteSemester(index),
                              ),
                            ),
                          );
                        },
                      ),
              ),
              PrimaryButton(
                text: "Calculate CGPA",
                icon: Icons.calculate_rounded,
                onPressed: semesters.isEmpty ? null : calculateCGPA,
              ),
              const LinkedInFooter(),
            ],
          ),
        ),
      ),
    );
  }
}

/* ---------------- MODELS ---------------- */

class Subject {
  String name;
  int credits;
  String grade;

  Subject({required this.name, required this.credits, required this.grade});
}

class SemesterSimple {
  String name;
  double gpa;

  SemesterSimple({required this.name, required this.gpa});
}
