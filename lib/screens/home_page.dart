import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future? myFuture;
  bool isLoading = false;
  var myList = [];

  Future<List> fetchData() async {
    setState(() {
      isLoading = true;
    });
    try {
      var url = Uri.https('dummyjson.com', 'products');
      var response = await http.get(url);
      setState(() {
        isLoading = false;
      });
      print("response status: ${response.statusCode}");
      print("body : ${response.body}");
      Map<String, dynamic> myMap = json.decode(response.body);
      myList = myMap['products'];
      return myList;
    } catch(error) {
      setState(() {
        isLoading = false;
      });
      throw error;
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    myFuture = fetchData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 50),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("List view",style: TextStyle(
                fontSize: 33
              ),),
              Expanded(
                child: FutureBuilder<dynamic>(
                  future: myFuture,
                  builder: (context, snapshot) {
                    if(!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator(),);
                    }
                    return ListView.builder(
                      itemCount: snapshot.data.length,
                      itemBuilder: (context, index) {
                        return Container(
                          width: double.infinity,
                          margin: EdgeInsets.all(10),
                          padding: EdgeInsets.only(left: 10, right: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              width: 2,
                              color: Colors.green,
                            ),
                            color: Colors.black,
                          ),
                          alignment: Alignment.center,
                          child: Column(
                            children: [
                              Image.network(
                                snapshot.data[index]['thumbnail'].toString(),
                              ),
                              Text(
                                snapshot.data[index]["title"].toString(),
                                style: TextStyle(fontSize: 22,color: Colors.white),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
