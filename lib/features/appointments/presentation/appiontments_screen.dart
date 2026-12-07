import 'package:material_ui/material_ui.dart';

class AppiontmentsScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AppiontmentsScreen> createState() => _AppiontmentsScreenState();
}

class _AppiontmentsScreenState extends State<AppiontmentsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("appiontment")),
      body: Column(children: [Text('appiontments')]),
    );
  }
}
