import 'package:material_ui/material_ui.dart';

class MyText extends StatelessWidget {
  const MyText({super.key, required this.text, this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: style);
  }
}
