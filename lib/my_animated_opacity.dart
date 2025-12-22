import 'package:flutter/material.dart';

class MyAnimatedOpacity extends StatefulWidget {
  const MyAnimatedOpacity({super.key});

  @override
  State<MyAnimatedOpacity> createState() => _MyAnimatedOpacityState();
}

class _MyAnimatedOpacityState extends State<MyAnimatedOpacity> {
  double opacity=1;
  double padding=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          // Opacity(
          //   opacity: .7,//opacity value maximum is 1
          //   child: Container(
          //     color: Colors.red,
          //     height: 200,
          //     width: 200,
          //     // child: Text("data"),
          //     child: Image.network("https://media.tenor.com/h4PqcTyMsL4AAAAM/cover3.gif",
          //     fit: BoxFit.cover,),
          //
          //   ),
          // ),
          AnimatedOpacity(
            opacity:opacity,
            duration: Duration(milliseconds: 300),
            child: Column(
              children: [
                Container(
                  height: 100,
                  width: 100,
                  color: Colors.red,
                  child: Image.network("https://media.tenor.com/h4PqcTyMsL4AAAAM/cover3.gif",
                    fit: BoxFit.cover,),
                ),
                AnimatedPadding(
                  duration: Duration(milliseconds: 300),
                  padding: EdgeInsetsGeometry.all(padding),
                  child: Container(
                    height: 100,
                    width: 100,
                    color: Color(0xffe68ca5),
                  ),
                ),

              ],
            ),
          ),
          // ElevatedButton(onPressed: (){
          //   setState(() {
          //     opacity==1?opacity=0:opacity=1;
          //   });
          // },
          //   child: Text("change"),),
          ElevatedButton(onPressed: (){
            setState(() {
              padding==0?padding=20:padding=0;
            });
          },
            child: Text("change padding"),)
        ],
      ),
    );
  }
}
