import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CountertState();
}

class _CountertState extends State<Counter> {

  int  _counter  =0 ;
  String countarkey = 'counter';

  @override
  void initState() {
    super.initState();
    
     readcounter();
 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(onPressed: () {
                 setState(() {
                    _counter--;
                    saveCounter(_counter);
                 });
                }, child: Icon(Icons.remove)),
                Text(_counter.toString() , style: Theme.of(context).textTheme.headlineMedium),
                TextButton(onPressed: () {
                 setState(() {
                    _counter++;
                    saveCounter(_counter);
                 });
                }, child: Icon(Icons.add))
              ],
            ),
          ],
        ),
      ),
    );
  }


  saveCounter(int counter) async{

    final prefs = await SharedPreferences.getInstance();
    prefs.setInt(countarkey, _counter);
  }
  

  readcounter() async
  {
      final prefs = await SharedPreferences.getInstance();
     
     
  setState(() {
     _counter = prefs.getInt(countarkey) ?? 0;
  });
  }

}
