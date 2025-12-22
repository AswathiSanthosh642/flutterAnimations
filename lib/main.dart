// import 'package:anim_transition_16_12/home.dart';
// import 'package:anim_transition_16_12/my_anim_container.dart';
// import 'package:anim_transition_16_12/my_animated_align.dart';
// import 'package:anim_transition_16_12/my_animated_opacity.dart';
// import 'package:anim_transition_16_12/my_anim_positioned.dart';
// import 'package:anim_transition_16_12/my_animated_text_kit.dart';
// import 'package:anim_transition_16_12/my_animated_list.dart';
// import 'package:anim_transition_16_12/my_tween.dart';
import 'package:anim_transition_16_12/my_lottie.dart';
// import 'package:anim_transition_16_12/my_slivers.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: Home(),
      // home: MyAnimContainer(),
      // home: MyAnimatedOpacity(),
      // home: MyAnimatedAlign(),
      // home: MyAnimPositioned(),
      // home: MyAnimatedTextKit(),
      // home: MyTween(),
      // home: MyAnimatedList(),
      // home: MySlivers(),
      home: MyLottie(),
    );
  }
}


