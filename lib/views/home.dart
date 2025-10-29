import 'package:flutter/material.dart';
import 'package:luminarapijune25/services/apiService.dart';
import 'package:luminarapijune25/services/userservice.dart';
import 'package:luminarapijune25/views/addproduct.dart';

import '../models/productsall/Data.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  UserService userService=UserService();
  ApiService apiService=ApiService();
  List<Data>? productlist=[];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetch();
  }
  Future<void> fetch() async {
    var key=await userService.getAccessToken();
    productlist=await apiService.getproducts(key!);
    setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Product List"),),
      body: _body(),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context) {
          return Productsaddpage();
        }));
      },child: Text("Add"),),
    );
  }
 Widget _body(){
    if(productlist==null || productlist!.isEmpty){
      return Center(child: CircularProgressIndicator(),);
    }else{
      return ListView.builder(itemCount: productlist!.length,
        itemBuilder: (BuildContext context, int index) {
        return ListTile(
          leading: CircleAvatar(backgroundImage: NetworkImage("${productlist![index].imageUrl}"),),
          title: Text("${productlist![index].name}"),
          subtitle: Text("${productlist![index].description}"),
          trailing: Text("${productlist![index].price}"),
        );
        },);
    }
  }
}
