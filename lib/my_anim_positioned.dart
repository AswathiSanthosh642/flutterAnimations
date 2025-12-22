import 'package:flutter/material.dart';

class MyAnimPositioned extends StatefulWidget {
  const MyAnimPositioned({super.key});

  @override
  State<MyAnimPositioned> createState() => _MyAnimPositionedState();
}

class _MyAnimPositionedState extends State<MyAnimPositioned> {
  // double left=0;
  // double top=0;
  double left=-100;
  double top=-100;
 Future<void> change() async{
    await Future.delayed(Duration(seconds: 3));
    setState(() {
      // left==0?left=200:left=0;
      // top==0?top=200:top=0;

      left==-100?left=200:left=-100;
      top==-100?top=200:top=-100;
    });
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    change();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Animated Positioned"),),
      body: Stack(
        children: [
          AnimatedPositioned(
            left: left,
            top: top,
            duration: Duration(seconds: 1),
            child: FlutterLogo(),)
        ],
      ),
    );
  }
}
