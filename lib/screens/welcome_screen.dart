import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart'; 

 class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
         body: SizedBox(
          height: double.infinity,
          width: double.infinity,
           child: Stack(
            children: [
              SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 35,
                    ),
                    Text("Welcome", style: TextStyle(fontSize: 33, fontWeight: FontWeight.bold, fontFamily: "myfont"),),
                    SizedBox(
                      height: 15,
                    ),
                    SvgPicture.asset('assets/icons/welcome.svg', width: 288,),
                    SizedBox(
                      height: 35,
                    ),
                    ElevatedButton(
                      onPressed: (){
                        Get.toNamed('/login');
                      },
                       child: Text(
                        "Login", style: TextStyle(fontSize: 20, color: Colors.white, fontFamily: "myfont"),
                       ),
                       style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all<Color>(const Color(0xFF9C27B0)),
                        padding: MaterialStateProperty.all(EdgeInsets.symmetric(horizontal: 79, vertical: 10)),
                        shape: MaterialStateProperty.all(RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(27))),
                          ),
                       ),
                       SizedBox(height: 20,),
                        ElevatedButton(
                      onPressed: (){
                        Get.toNamed('/signup');
                      },
                       child: Text(
                        "Sign Up",
                         style: TextStyle(fontSize: 17, color: Colors.grey[850], fontFamily: "myfont"),
                       ),
                        style: ButtonStyle(
                        backgroundColor:
                         MaterialStateProperty.all(Colors.purple[100]),
                         padding: MaterialStateProperty.all(
                          EdgeInsets.symmetric(horizontal: 77, vertical: 13)),
                          shape: MaterialStateProperty.all(RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(27))),
                          ),
                        ),
                  ],
                ),
              ),
              Positioned(
                left: 0,
                child: Image.asset( 'assets/images/main_top.png', width: 111,)  
              ),
              Positioned(
                bottom: 0,
                child: Image.asset( 'assets/images/main_bottom.png', width: 111,)
              ),
            ],
           ),
         ),
      ),
    );
  }
}