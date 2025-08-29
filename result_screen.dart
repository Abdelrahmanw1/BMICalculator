import 'package:flutter/material.dart';

import 'home_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("BMI Calculator"),
        ),
        body: Padding(
    padding: const EdgeInsets.symmetric(horizontal:26 ,vertical: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Your Result", style: TextStyle(
           color: Colors.white,
               fontWeight: FontWeight.bold,
          fontSize: 40

        ),),

        SizedBox(height: 30),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal:26 ,vertical: 20),
            child: Container(
              alignment: Alignment.center,
              width: 319,
            height: 503,
            decoration: BoxDecoration(
              color: Color(0xff333244)
            ),
              child: Column(

                children: [
                  SizedBox(height: 58),
                  Text("Normal", style: TextStyle(
                    color: Colors.green,
                    fontSize: 20,
                    fontWeight: FontWeight.bold
                  ),),
                  SizedBox(height: 30),
                  Text("19.2",style: TextStyle(
                      color: Colors.white,
                      fontSize: 64,
                      fontWeight: FontWeight.bold
                  ),),
                  SizedBox(height: 60),
                  Text("You Have a Normal Body Weight, Good Job.", style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.normal

                  ),
                    textAlign: TextAlign.center,
                  )
                ],
              ),
            ),
          ),
        )
      ],
    ),
    ),
      bottomNavigationBar: SafeArea(
        child: Material(
          color: Color(0xffE83D67),
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            },
            child: Container(
              height: 100,
              alignment: Alignment.center,
              child: Text(
                "Re - Calculate",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  fontSize: 32,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}