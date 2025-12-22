import 'package:anim_transition_16_12/second.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo,
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 8,),
            ElevatedButton(onPressed: (){
              Navigator.push(context,
                PageRouteBuilder(pageBuilder: (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) {
                  return Second();
                },
                  transitionDuration: Duration(milliseconds: 400),
                  reverseTransitionDuration: Duration(milliseconds: 400),
                  transitionsBuilder: (context,animation,secondaryanimation,child){
                    const begin=Offset(1.0, 0.0); // (1,0) right to left,(-1,0) left to rright ,(0,1)bottom to top,(0,-1)top to bottom
                    // const begin=Offset(-1.0, 0.0);
                    const end=Offset.zero;
                    const curve=Curves.easeInOut;
                    var tween=Tween(begin: begin,end: end).chain(CurveTween(curve: curve));
                    return SlideTransition(position: animation.drive(tween),child: child,);
                  },
                ),
              );
            },
                child: Text("Slide Transition")
            ),
            SizedBox(height: 8,),
            ElevatedButton(onPressed: (){
              Navigator.push(context,
                PageRouteBuilder(pageBuilder: (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) {
                  return Second();
                },
                  transitionDuration: Duration(milliseconds: 1400),
                  reverseTransitionDuration: Duration(milliseconds: 1400),
                  transitionsBuilder: (context,animation,secondaryanimation,child){
                    const begin=Offset(1.0, 0.0); // (1,0) right to left,(-1,0) left to rright ,(0,1)bottom to top,(0,-1)top to bottom
                    // const begin=Offset(-1.0, 0.0);
                    const end=Offset.zero;
                    const curve=Curves.easeInOut;
                    var tween=Tween(begin: begin,end: end).chain(CurveTween(curve: curve));
                    return FadeTransition(
                      opacity: animation,
                      child: child,);
                  },
                ),
              );
            },
                child: Text("Fade Transition")
            ),

            SizedBox(height: 8,),
            ElevatedButton(onPressed: (){
              Navigator.push(context,
                PageRouteBuilder(pageBuilder: (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) {
                  return Second();
                },
                  transitionDuration: Duration(milliseconds: 1400),
                  reverseTransitionDuration: Duration(milliseconds: 1400),
                  transitionsBuilder: (context,animation,secondaryanimation,child){
                    const begin=Offset(1.0, 0.0); // (1,0) right to left,(-1,0) left to rright ,(0,1)bottom to top,(0,-1)top to bottom
                    // const begin=Offset(-1.0, 0.0);
                    const end=Offset.zero;
                    const curve=Curves.easeInOut;
                    var tween=Tween(begin: begin,end: end).chain(CurveTween(curve: curve));
                    return ScaleTransition(
                        scale:animation,
                        child: child,);
                  },
                ),
              );
            },
                child: Text("Scale Transition")
            ),
            SizedBox(height: 8,),
            ElevatedButton(onPressed: (){
              Navigator.push(context,
                PageRouteBuilder(pageBuilder: (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) {
                  return Second();
                },
                  transitionDuration: Duration(milliseconds: 1400),
                  reverseTransitionDuration: Duration(milliseconds: 1400),
                  transitionsBuilder: (context,animation,secondaryanimation,child){
                    const begin=Offset(1.0, 0.0); // (1,0) right to left,(-1,0) left to rright ,(0,1)bottom to top,(0,-1)top to bottom
                    // const begin=Offset(-1.0, 0.0);
                    const end=Offset.zero;
                    const curve=Curves.easeInOut;
                    var tween=Tween(begin: begin,end: end).chain(CurveTween(curve: curve));
                    return RotationTransition(
                      turns:animation,
                      child: ScaleTransition(
                        scale: animation,
                        child: child,),);
                  },
                ),
              );
            },
                child: Text("Scale + Rotation Transition")
            ),

            SizedBox(height: 8,),
            ElevatedButton(onPressed: (){
              //page transition :select that showing "package"
              Navigator.push(context,PageTransition(
                // type: PageTransitionType.fade,
                type: PageTransitionType.leftToRight,
                duration: Duration(milliseconds: 1400),
                reverseDuration: Duration(milliseconds: 1400),
                child: Second(),
                childCurrent: Home(),//only when type:lefttoright
              ),
              );
            },
                child: Text("fade with package")
            ),

            InkWell(
              onTap: (){
                Navigator.push(context,
                  PageRouteBuilder(pageBuilder: (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) {
                    return Second();
                  },
                    transitionDuration: Duration(milliseconds: 2000),
                    reverseTransitionDuration: Duration(milliseconds: 2000),
                    transitionsBuilder: (context,animation,secondaryanimation,child){
                      const begin=Offset(1.0, 0.0); // (1,0) right to left,(-1,0) left to rright ,(0,1)bottom to top,(0,-1)top to bottom
                      // const begin=Offset(-1.0, 0.0);
                      const end=Offset.zero;
                      const curve=Curves.easeInOut;
                      var tween=Tween(begin: begin,end: end).chain(CurveTween(curve: curve));
                      return ScaleTransition(
                        scale:animation,
                        child: child,);
                    },
                  ),
                );
                },
              child: Hero(
                tag: "dogs",
                child: Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRoBuMvSuYezLE9rwI-zOJeIOmcIGfDPqOvFA&s",
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


