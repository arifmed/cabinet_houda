import 'package:material_ui/material_ui.dart';

class PatientsScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<PatientsScreen> createState() => _PatientsScreenState();
}

class _PatientsScreenState extends State<PatientsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Patients")),
      body: Column(children: [Text("Patients")]),
    );
  }
}
