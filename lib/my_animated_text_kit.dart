import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

class MyAnimatedTextKit extends StatefulWidget {
  const MyAnimatedTextKit({super.key});

  @override
  State<MyAnimatedTextKit> createState() => _MyAnimatedTextKitState();
}

class _MyAnimatedTextKitState extends State<MyAnimatedTextKit> {
  AnimatedTextController myAnimatedTextController=AnimatedTextController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AnimatedTextKit(
              animatedTexts: [
                TypewriterAnimatedText(
                  'Hello world!',
                  textStyle: const TextStyle(
                    fontSize: 32.0,
                    fontWeight: FontWeight.bold,
                  ),
                  speed: const Duration(milliseconds: 200),
                ),
              ],

              // totalRepeatCount: 1,
              pause: const Duration(milliseconds: 1000),
              displayFullTextOnTap: true,
              stopPauseOnTap: true, // can also give false
              controller: myAnimatedTextController,
          ),

          AnimatedTextKit(
            animatedTexts: [
              FadeAnimatedText(
                'Fade First',
                textStyle: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold),
              ),
              ScaleAnimatedText(
                'Then Scale',
                textStyle: TextStyle(fontSize: 70.0, fontFamily: 'Canterbury'),
              ),
            ],
          ),
          // Row(
          //   mainAxisSize: MainAxisSize.min,
          //   children: <Widget>[
          //     const SizedBox(width: 20.0, height: 100.0),
          //     const Text(
          //       'Be',
          //       style: TextStyle(fontSize: 43.0),
          //     ),
          //     const SizedBox(width: 20.0, height: 100.0),
          //     DefaultTextStyle(
          //       style: const TextStyle(
          //         fontSize: 40.0,
          //         fontFamily: 'Horizon',
          //       ),
          //       child: AnimatedTextKit(
          //         animatedTexts: [
          //           RotateAnimatedText('AWESOME'),
          //           RotateAnimatedText('OPTIMISTIC'),
          //           RotateAnimatedText('DIFFERENT'),
          //         ],
          //         onTap: () {
          //           print("Tap Event");
          //         },
          //       ),
          //     ),
          //   ],
          // ),
          DefaultTextStyle(
            style: const TextStyle(
              fontSize: 20.0,
            ),
            child: AnimatedTextKit(
              animatedTexts: [
                WavyAnimatedText('Hello World'),
                WavyAnimatedText('Look at the waves'),
              ],
              isRepeatingAnimation: true,
              onTap: () {
                print("Tap Event");
              },
            ),
          )

        ],
      ),

    );
  }
}
