import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff9f5f2),

      body: Container(
        margin: EdgeInsets.only(top: 50.0, left: 20.0, right: 20.0),
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      "Hi Bijoy!",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 22.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text("Let's start your quiz now."),
                  ],
                ),

                Spacer(),

                ClipRRect(
                  borderRadius: BorderRadius.circular(60),
                  child: Image.asset(
                    'images/profile.png',
                    height: 70,
                    width: 70,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),

            SizedBox(height: 20.0),

            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(left: 10.0),
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 228, 227, 227),
                      borderRadius: BorderRadius.circular(10.0),
                    ),

                    child: TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Search by Quiz Catergory',
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 20.0),

                Container(
                  height: 45.0,
                  width: 45.0,

                  decoration: BoxDecoration(
                    color: Color(0xff699795),
                    borderRadius: BorderRadius.circular(10.0),
                  ),

                  child: Icon(Icons.search, color: Colors.white),
                ),
              ],
            ),

            SizedBox(height: 20.0),

            Image.asset(
              'images/banner.png',
              height: 100,
              width: 400,
              fit: BoxFit.cover,
            ),

            SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Explore by Categoies',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  "See All",
                  style: TextStyle(color: Color.fromARGB(141, 0, 0, 0)),
                ),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Image.asset(
                  'images/space.png',
                  height: 150.0,
                  width: 150.0,

                  fit: BoxFit.cover,
                ),
                SizedBox(width: 180.0),
                Image.asset(
                  'images/education.png',
                  height: 150.0,
                  width: 150.0,
                  fit: BoxFit.cover,
                ),
              ],
            ),

            SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Image.asset(
                  'images/music.png',
                  height: 150.0,
                  width: 150.0,
                  fit: BoxFit.cover,
                ),
                SizedBox(width: 180.0),

                Image.asset(
                  'images/history.png',
                  height: 150.0,
                  width: 150.0,
                  fit: BoxFit.cover,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
