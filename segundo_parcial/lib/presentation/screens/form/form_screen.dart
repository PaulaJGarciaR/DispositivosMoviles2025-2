import 'package:flutter/material.dart';
import 'package:segundo_parcial/presentation/screens/form/answer/answer_screen.dart';
import 'package:segundo_parcial/presentation/screens/form/format/format_screen.dart';
import 'package:segundo_parcial/presentation/widget/layout/drawer_widget.dart';

void main() {
  runApp(const FormScreen());
}

class FormScreen extends StatefulWidget {
  static const String name = 'form_screen';
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  // Colores de la paleta
  static const Color pastelPurple = Color(0xFFC3ADFF);
  static const Color pastelPink = Color(0xFFFFC7BA);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 100,
          title: const Text("Form Screen"),
          backgroundColor: pastelPurple,
          elevation: 0,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(50.0),
            child: Container(
              color: Colors.white,
              child: TabBar(
                indicatorColor: pastelPurple,
                labelColor: pastelPurple,
                unselectedLabelColor: Colors.grey,
                tabs: const [
                  Tab(
                    icon: Icon(Icons.question_answer),
                    text: "Format",
                  ),
                  Tab(
                    icon: Icon(Icons.reviews_outlined),
                    text: "Answer",
                  ),
                ],
              ),
            ),
          ),
        ),
        drawer: DrawerWidget(),
        body: TabBarView(
          children: [
            FormatScreen(),
            AnswerScreen(),
          ],
        ),
      ),
    );
  }
}