import 'package:flutter/material.dart';

void main() {
  runApp(CounterApp()); 
}

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(), 
    );
  }
}

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int numbers = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF2E1E47),
      body: Column(
        children: [
          SizedBox(height: 80),
          Text(
            "Counter App",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFFFFD700),
              fontFamily: 'Georgia',
            ),
          ),
          Expanded(
            child: Center(
              child: Container(
                padding: EdgeInsets.all(40),
                decoration: BoxDecoration(
                   shape: BoxShape.circle,
                   color: Color(0xFF5E3E87),
                   boxShadow: [
                     BoxShadow(
                       color: Colors.black54,
                       blurRadius: 30,
                       offset: Offset(0, 15),
                     )
                   ],
                 ),
                 child: Column(
                   mainAxisSize: MainAxisSize.min,
                   children: [
                     AnimatedSwitcher(
                       duration: Duration(milliseconds: 500),
                       transitionBuilder: (child, animation) {
                         return ScaleTransition(scale: animation, child: child);
                       },
                       child: Text(
                         "$numbers",
                         key: ValueKey<int>(numbers),
                         style: TextStyle(
                           fontSize: 100,
                           fontWeight: FontWeight.bold,
                           color: Color(0xFFFFD700),
                         )
                       )
                     ),
                     SizedBox(height: 30),
                     Row(
                       mainAxisAlignment: MainAxisAlignment.spaceAround,
                       children: [
                         IconButton(
                           icon: Icon(Icons.remove_circle, color: Color(0xFFFFD700), size: 60),
                           onPressed: () {
                             setState(() {
                               if (numbers > 0) numbers--;
                             });
                           },
                         ),
                         IconButton(
                           icon: Icon(Icons.add_circle, color: Color(0xFFFFD700), size: 60),
                           onPressed: () {
                             setState(() {
                               numbers++;
                             });
                           },
                         )
                       ],
                     )
                   ],
                 ),
               )
             )
          )
        ],
      )
    );
  }
}
