import 'package:material_ui/material_ui.dart';

class PatientsScreenAdd extends StatefulWidget {
  const new({super.key});

  @override
  State<PatientsScreenAdd> createState() => _PatientsScreenAddState();
}

class _PatientsScreenAddState extends State<PatientsScreenAdd> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ajouter Patient")),
      body: Column(children: [Text("Ajouter Patient")]),
    );
  }
}
