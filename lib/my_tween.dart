import 'dart:async';

import 'package:flutter/material.dart';

class MyTween extends StatefulWidget {
  const MyTween({super.key});

  @override
  State<MyTween> createState() => _MyTweenState();
}

class _MyTweenState extends State<MyTween> with SingleTickerProviderStateMixin{
  
  late AnimationController _animationController;
  late Animation<double> _sizeAnimation;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _animationController=AnimationController(vsync: this,duration: Duration(seconds: 6));
    _sizeAnimation=Tween<double>(begin: 100,end: 400).animate(_animationController);
    // _animationController.forward();
    _animationController.forward().then((s){_animationController.reverse();});
    // _animationController.repeat();
    // Timer.periodic(Duration(seconds: 6),(T) {
    //   _animationController.forward();
    // }
    // );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(animation: _sizeAnimation,
          builder: (BuildContext context,Widget?child){
            return Container(
              height: _sizeAnimation.value,
              width: _sizeAnimation.value,
              color: Colors.red,
            );
          }),
    );
  }
}

// tween is an amination from a begin vale to an end value
// tween double --> size,opacity
// Color tween --> color
//intTween  numbers
// RecTween -->position
//alignment Tween   alignment
//textStyleTween  text
