import 'package:bmi_app/const.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(BMIApp());
}

class BMIApp extends StatelessWidget {
  const BMIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double userage = 25;
  double userheight = 160;
  double userweight = 70;
  bool? maleselected;
  bool? femaleselected;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text(
              "BMI ",
              style: TextStyle(
                color: primarycolor,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text("calculator", style: TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisAlignment: .spaceEvenly,
          children: [
            Text(
              "Body mass index (BMI) is a measure of body fat based on height and weight that applies to adult men and women.",
              style: TextStyle(fontSize: 16),
            ),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        maleselected = true;
                        femaleselected = false;
                      });
                    },

                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: maleselected == true ? 70 : 60,
                          backgroundColor: Colors.grey,
                          backgroundImage: NetworkImage(
                            "https://img.freepik.com/premium-vector/isolated-smiling-young-man-avatar-solid-vector-illustration_803054-190.jpg",
                          ),
                        ),

                        Text(
                          "Male",
                          style: TextStyle(
                            fontSize: maleselected == true ? 25 : 20,
                            fontWeight: maleselected == true ? .bold : .normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        maleselected = false;
                        femaleselected = true;
                      });
                    },

                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: femaleselected == true ? 70 : 60,
                          backgroundColor: Colors.grey,
                          backgroundImage: NetworkImage(
                            "https://img.freepik.com/premium-vector/avatar-illustration-beautiful-smiling-young-woman_207579-978.jpg",
                          ),
                        ),

                        Text(
                          "Female",
                          style: TextStyle(
                            fontSize: femaleselected == true ? 25 : 20,
                            fontWeight: femaleselected == true
                                ? .bold
                                : .normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            _customSlider(
              text: "Age",
              sliderminvalue: 5,
              slidermaxvalue: 100,
              icon: Icons.timer_outlined,
              slidervalue: userage,
              onChanged: (value) {
                setState(() {
                  userage = value;
                });
              },
            ),
            _customSlider(
              text: "Height",
              sliderminvalue: 80,
              slidermaxvalue: 200,
              icon: Icons.timer_outlined,
              slidervalue: userheight,
              onChanged: (value) {
                setState(() {
                  userheight = value;
                });
              },
            ),
            _customSlider(
              text: "Weight",
              sliderminvalue: 35,
              slidermaxvalue: 150,
              icon: Icons.timer_outlined,
              slidervalue: userweight,
              onChanged: (value) {
                setState(() {
                  userweight = value;
                });
              },
            ),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    double bmi =
                        userweight / ((userheight / 100) * (userheight / 100));
                    String message = "";
                    if (bmi < 18.5) {
                      message = "You are underweight.";
                    } else if (bmi >= 18.5 && bmi < 25) {
                      message = "You have a normal weight.";
                    } else if (bmi >= 25 && bmi < 30) {
                      message = "You are overweight.";
                    } else {
                      message = "You are obese.";
                    }
                    return AlertDialog(
                      title: Text("Your BMI is ${bmi.toStringAsFixed(2)}"),
                      content: Text(message),
                    );
                  },
                );
              },

              style: ButtonStyle(
                minimumSize: WidgetStatePropertyAll(Size(double.infinity, 50)),

                backgroundColor: WidgetStatePropertyAll(primarycolor),
              ),
              child: Text(
                "Calculate your BMI ->",
                style: TextStyle(color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _customSlider({
    required String text,
    required double sliderminvalue,
    required double slidermaxvalue,
    required IconData? icon,
    required double slidervalue,
    required Function(double) onChanged,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Color(0xff23252A),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 7.5)],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Column(
              children: [
                Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 51, 56, 66),
                    borderRadius: BorderRadius.circular(2),
                    boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 3)],
                  ),
                  child: Icon(icon),
                ),
                SizedBox(height: 5),
                Text(
                  text,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 5,
            child: Slider(
              label: slidervalue.round().toString(),
              divisions: (slidermaxvalue - sliderminvalue).round(),
              activeColor: primarycolor,
              value: slidervalue,
              onChanged: onChanged,
              min: sliderminvalue,
              max: slidermaxvalue,
            ),
          ),
        ],
      ),
    );
  }
}
