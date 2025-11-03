
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fikra/e-commerce/data/product_model.dart';

import 'package:fikra/e-commerce/presentation/widgets/product_widget.dart';
import 'package:http/http.dart';

class AllProducts extends StatefulWidget {
  AllProducts({super.key});

  @override
  State<AllProducts> createState() => _MainAppState();
}

class _MainAppState extends State<AllProducts> {

  @override
  void initState()
  {
    fetchData();
  }

  List<Widget> screens = [Text('Home'), Text('Cart'), Text('Settings')];
  int index = 0;
  List <ProductModel> products = [];

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My First App'),
        backgroundColor: Colors.amber,
        actions: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: Center(
        child: ListView.builder(itemBuilder : (context,index){
         return ProductWidget(model: products[index]);

        },
        itemCount: products.length,
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        
        currentIndex: index,
        onTap: (value) {
          setState(() {
            index = value;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
            activeIcon: Icon(Icons.home_filled),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            activeIcon: Icon(Icons.shopping_bag),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: 'settings',
          ),
        ],
      ),
    );
  }

  fetchData() async {
    var response = await get(Uri.parse('https://fakestoreapi.com/products'));
    log(response.body);
    var data = jsonDecode(response.body);
    for (Map map in data)
    {
       ProductModel model = ProductModel.fromJson(map);
       setState(() {
         products.add(model);
       });


    }
  }
}