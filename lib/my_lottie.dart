import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class MyLottie extends StatelessWidget {
  const MyLottie({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lottie"),
      ),
      body: SingleChildScrollView(
          child: Column(
            children: [
              Lottie.asset("assets/json/Delivery_guy.json",width: double.maxFinite),
              Lottie.asset("assets/json/Payment_Success.json",width: double.maxFinite),
            ],
          ),
        ),

    );
  }
}
