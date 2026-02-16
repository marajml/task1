import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled4/feature/themechange/themeprovider.dart';
class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final themedata=Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        actions: [
          Switch(
            value: themedata.isDark,
            onChanged: (value) {
              themedata.toggleTheme();
            },
          )
        ],
      ),
      body: Column(
        children: [
          Text( "Theme Change Using Provider",
            style: TextStyle(fontSize: 20),)



        ],
      ),

    );
  }
}
