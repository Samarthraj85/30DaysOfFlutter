import 'package:material_ui/material_ui.dart';
// import 'pages/home_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      child:Center(
        child: Text("Login Page",
        style:TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color:Colors.blue
          ),
          ),
        ),
        );
  }
}