import 'package:flutter/material.dart';

class MyAnimatedAlign extends StatefulWidget {
  const MyAnimatedAlign({super.key});

  @override
  State<MyAnimatedAlign> createState() => _MyAnimatedAlignState();
}

class _MyAnimatedAlignState extends State<MyAnimatedAlign> {
  Alignment alignment=Alignment.topCenter;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 1),(){
      alignnow();
    });
  }
  alignnow(){
    setState(() {
      alignment==Alignment.topCenter?alignment=Alignment.center:
      alignment=Alignment.topCenter;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: AnimatedAlign(
          alignment: alignment,
          curve: Curves.easeInOut,
          duration: Duration(milliseconds: 1300),
          child: FlutterLogo(size: 100,)),
    );
  }
}
