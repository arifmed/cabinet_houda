import 'package:material_ui/material_ui.dart';

class ConsultationScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ConsultationScreen> createState() => _ConsultationScreenState();
}

class _ConsultationScreenState extends State<ConsultationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Consultation")),
      body: Column(children: [Text("Consultation")]),
    );
  }
}
