import 'package:material_ui/material_ui.dart';


class HomePage extends StatelessWidget {
 
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
     final int days = 30;
     final String name = "Codepur";
    
    return  Scaffold(
      appBar: AppBar(
        title:  Text("Catalog App"),
       
      ),
      body:Center(
          child: Container(
            child:Text("Welcome to $days Days of flutter by $name"),
            ),
            ),
            drawer:Drawer(),
    );
      
  }
}