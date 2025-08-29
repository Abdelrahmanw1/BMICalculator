import 'package:first_project/result_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("BMI Calculator",)
      ),
      body: Padding(
          padding: const EdgeInsets.symmetric(horizontal:26 ,vertical: 20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded( child:  Container(
                  width: 155,
                  height: 180,

                  decoration: BoxDecoration(
                      color: Color(0xff24263B),
                      borderRadius: BorderRadius.circular(12)
                  ),
                  child: Column(
                    children: [
                      Icon(Icons.male, color: Colors.white, size: 120),
                      SizedBox(height: 5),
                      Text("Male", style: TextStyle(  color: Color(0xff8B8C9E),
                          fontSize: 20),)
                    ],
                  ),
                ),
                ),
                SizedBox(width: 10),

                Expanded(child: Container(
                  width: 155,
                  height: 180,

                  decoration: BoxDecoration(
                      color: Color(0xff333244),
                      borderRadius: BorderRadius.circular(12)
                  ),
                  child: Column(
                    children: [
                      Icon(Icons.female, color: Colors.white, size: 120),
                      SizedBox(height: 5),
                      Text("Female", style: TextStyle(  color: Color(0xff8B8C9E),
                          fontSize: 20),)
                    ],
                  ),
                ))
              ],
            ), //gender
            SizedBox(height: 25),
            Container(
              height: 190,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0xff333244),
                borderRadius: BorderRadius.circular(12)
              ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Height", style: TextStyle(fontSize: 20,),),
                Text.rich(
                  TextSpan(
                  children: [
                    TextSpan(
                      text: "150",
                      style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white)
                    ),
                    TextSpan(
                      text: "cm",
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.white)
                    )
                  ]
                  )
                ),
                Slider(
                  min: 0,
                  max: 200,
                  value: 150,
                  onChanged: (value){},
                  activeColor: Color(0xffE83D67),
                  thumbColor: Color(0xffE83D67),
                )
              ],
            ),
            ), //height
            SizedBox(height: 29),
            Row( // Age & weight
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  alignment: Alignment.center,
                  width: 155,
                  height: 180,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Color(0xff24263B)
                  ),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Weight", style: TextStyle(
                        color: Color(0xff8B8C9E),
                            fontWeight: FontWeight.w300,
                        fontSize: 20

                      ),),
                      Text("60", style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 40
                      ),),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                      Container(
                        width: 40,
                      height: 42,
                      decoration: BoxDecoration(
                      shape: BoxShape.circle,
                        color: Colors.grey,
                      ),
                      child: Icon(
                        Icons.remove,
                        color: Colors.white,
                        size: 30,
                      ),
            ),
                          SizedBox(width: 40),
                          Container(

                            width: 40,
                            height: 42,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey,
                            ),
                            child: Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 30,
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ), //Weight
                Container(
                  alignment: Alignment.center,
                  width: 155,
                  height: 180,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Color(0xff333244)
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Age", style: TextStyle(
                          color: Color(0xff8B8C9E),
                          fontWeight: FontWeight.w300,
                          fontSize: 20

                      ),),
                      Text("26", style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 40
                      ),),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 40,
                            height: 42,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey,
                            ),
                            child: Icon(
                              Icons.remove,
                              color: Colors.white,
                              size: 30,
                            ),
                          ),
                          SizedBox(width: 40),
                          Container(

                            width: 40,
                            height: 42,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey,
                            ),
                            child: Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 30,
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ) //Age
              ],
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
                MaterialPageRoute(builder: (context) => ResultScreen()),
              );
            },
            child: Container(
              height: 100,
              alignment: Alignment.center,
              child: Text(
                "Calculate",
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