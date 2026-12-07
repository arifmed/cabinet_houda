import 'package:docteurhouda/features/dashboard/menu.dart';

import 'package:docteurhouda/features/patients/presentation/patients_screen_add.dart';

import 'package:m3e_core/m3e_core.dart';

import 'package:material_ui/material_ui.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  // --- ADDED: State variables for the Custom Navigation Bar ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        actions: [
          SizedBox(
            width: 50,
            height: 50,
            child: Stack(
              alignment: Alignment.center,
              children: [
                M3ELoadingIndicator(
                  shapes: const [Shapes.sunny],
                  constraints: const BoxConstraints.tightFor(
                    width: 50,
                    height: 50,
                  ),
                  value: 0.10,
                  semanticsLabel: 'Loading 9',
                  semanticsValue: 'Progress 19',
                ),
                IconButton(
                  onPressed: () {
                    // your action here
                  },
                  icon: const Icon(Icons.add),
                  iconSize: 20,
                  color: Colors.white,
                  tooltip: 'Ajouté un patient',
                ),
              ],
            ),
          ),

          SizedBox(
            width: 50,
            height: 50,
            child: Stack(
              alignment: Alignment.center,
              children: [
                M3ELoadingIndicator(
                  shapes: const [Shapes.pill],
                  constraints: const BoxConstraints.tightFor(
                    width: 50,
                    height: 50,
                  ),
                  value: 0.10,
                  semanticsLabel: 'Loading 9',
                  semanticsValue: 'Progress 19',
                ),
                IconButton(
                  onPressed: () {
                    // your action here
                  },
                  icon: const Icon(Icons.menu),
                  iconSize: 20,
                  color: Colors.white,
                  tooltip: 'Paramètre',
                ),
              ],
            ),
          ),
        ],
      ),
      // --- INTEGRATED FLOATING MENU ---
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          // 1. The Main Floating Toolbar
          Menu(),

          const SizedBox(width: 12),

          // 2. The Isolated "+" Action Button
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: const Color(0xFFE6D6FF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: IconButton(
              icon: const Icon(Icons.add, color: Color(0xFF5E4A83), size: 28),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => PatientsScreenAdd()),
                );
              },
            ),
          ),
        ],
      ),
      extendBody: true, // Lets content sit cleanly behind the floating bar

      body: Column(children: [Text("data")]),
    );
  }
}
