import 'package:docteurhouda/features/appointments/presentation/appiontments_screen.dart';
import 'package:docteurhouda/features/consultations/presentation/consultation_screen.dart';
import 'package:docteurhouda/features/dashboard/Dashboard.dart';
import 'package:docteurhouda/features/patients/presentation/patients_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:m3e_floating_toolbar/common/m3e_common.dart';
import 'package:m3e_floating_toolbar/floating_toolbar/m3e_floating_toolbar.dart';
import 'package:m3e_floating_toolbar/floating_toolbar/m3e_floating_toolbar_theme.dart';
import 'package:m3e_floating_toolbar/floating_toolbar/style/m3e_floating_toolbar_decoration.dart';

class Menu extends StatefulWidget {
  const Menu({super.key});

  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return
    // 1. The Main Floating Toolbar
    M3EHorizontalFloatingToolbar(
      expanded: true,

      decoration: M3EFloatingToolbarDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 8),
        colors: M3EFloatingToolbarDefaults.standardColors(context),
        motion: M3EMotion.expressiveSpatialFast,
      ),
      // leadingContent: IconButton(
      //   icon: const Icon(Icons.attachment_rounded),
      //   onPressed: () {},
      // ),
      content: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Dashboard()),
              );
            },
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.bar_chart_rounded),
                Text('Dashboard', style: TextStyle(fontSize: 12)),
              ],
            ),
          ),

          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppiontmentsScreen(),
                ),
              );
            },
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.calendar_today_rounded),
                Text('RDV', style: TextStyle(fontSize: 12)),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const ConsultationScreen(),
                ),
              );
            },
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.medical_services_rounded),
                Text('Consultation', style: TextStyle(fontSize: 12)),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const PatientsScreen()),
              );
            },
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.people_rounded),
                Text('Patients', style: TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
      //trailingContent: IconButton(
      //  icon: const Icon(Icons.send_rounded),
      //  onPressed: () {},
      //),
    );
  }
}
