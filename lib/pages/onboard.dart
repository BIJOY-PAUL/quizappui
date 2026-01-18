import 'package:flutter/material.dart';
import 'package:quizappui/pages/bottomnav.dart';

class Onboard extends StatefulWidget {
  const Onboard({super.key});

  @override
  State<Onboard> createState() => _OnboardState();
}

class _OnboardState extends State<Onboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff9f5f2),

      body: Container(
        margin: EdgeInsets.only(top: 40.0),
        child: Column(
          children: [
            Image.asset('images/onboard.png'),
            SizedBox(height: 30.0),

            Text(
              'Embark on the Ultimate\nQuiz Adventure!',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                fontSize: 30.0,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 50.0),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => BottomNav()),
                );
              },
              child: Material(
                elevation: 10.0,
                borderRadius: BorderRadius.circular(30.0),
                child: Container(
                  height: 100.0,
                  width: 100.0,

                  decoration: BoxDecoration(
                    color: Color(0xff699795),
                    borderRadius: BorderRadius.circular(30.0),
                  ),

                  child: Icon(
                    Icons.arrow_forward,
                    size: 40.0,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
