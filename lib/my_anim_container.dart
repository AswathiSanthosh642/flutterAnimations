import 'package:flutter/material.dart';

class MyAnimContainer extends StatefulWidget {
  const MyAnimContainer({super.key});

  @override
  State<MyAnimContainer> createState() => _MyAnimContainerState();
}

class _MyAnimContainerState extends State<MyAnimContainer> {
  bool is_expanded=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: InkWell(
        splashColor: Colors.white,
        onTap: (){
          setState(() {
            is_expanded=!is_expanded;
          });
        },
        child: AnimatedContainer(
            duration: Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            height: is_expanded?200:100,
            width: is_expanded?200:100,
            decoration: BoxDecoration(
              color: is_expanded?Colors.red:Colors.blue,
              shape: is_expanded?BoxShape.circle:BoxShape.rectangle,
            ),),
      ),
    );
  }
}
