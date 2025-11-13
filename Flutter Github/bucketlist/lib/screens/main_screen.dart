import 'package:bucketlist/screens/add_screen.dart';
import 'package:bucketlist/screens/view_screen.dart';
import 'package:flutter/material.dart';
// ignore: implementation_imports
import 'package:flutter/src/widgets/framework.dart';
import 'package:dio/dio.dart';
class Mainscreen extends StatefulWidget {
  const Mainscreen({super.key});

  @override
  State<Mainscreen> createState() => _MainscreenState();
}

class _MainscreenState extends State<Mainscreen> {
  List<dynamic>bucketlistData=[];
  bool isLoading =false;
  bool isError = false;
 Future <void> getData()async{
  // Handle Errors GraceFully

  setState(() {
      isLoading = true;    
  });
  try{
    Response response = await Dio().get("https://flutterapitest123-101f6-default-rtdb.firebaseio.com/bucketlist.json");
    
    if(response.data is List){
             bucketlistData=response.data;
    }
    else{
      bucketlistData=[];
    }
    isLoading =false;
    isError =false;
    setState(() {
      
    });
 
  }
  catch(e){
    isLoading =false;
    isError =true;
    setState(() {
      
    });
  }
  }
  @override
  void initState() {
    getData();
    super.initState();
    
  }
  Widget errorwidget({required String errorText}){
return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.warning),
             Text(errorText),
            ElevatedButton(onPressed:getData, child: const Text("Try Again"))
            ],
          ),
        ) ;
  }
  Widget listDataWidget(){

    List <dynamic> filteredList =bucketlistData.where((element) => (!element?["Completed"])).toList();
    return filteredList.isEmpty ? const Center(child: Text("No Data In Bucket List")) : ListView.builder(
          itemCount: bucketlistData.length,
          itemBuilder: (BuildContext context, int index) {
            return  (bucketlistData[index] is Map &&  ((!bucketlistData[index]?["Completed"])))? Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(
                
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context){
                    return  ViewItemScreen(
                      index: index,
                      title: bucketlistData[index]['Item'] ?? "" ,
                      image: bucketlistData[index]['Image'] ?? ""  ,);
                  })).then((value){
                    if(value=="Refresh"){
                      getData();
                    }
                  });
                },
                leading: CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage(bucketlistData[index]?['Image'] ?? ""),),
                title: Text(bucketlistData[index]?['Item']??""),
                trailing: Text(bucketlistData[index]?['Cost'].toString()?? ""),
                ),
            ):const SizedBox();
          },
        );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context){
          return  AddBucketListScreen(newIndex: bucketlistData.length);
        }
        )
        ).then((value){
          if (value=="refresh"){
            getData();
          }

        });
      },
      shape:const CircleBorder(),
      child:const Icon(Icons.add),
      ),
      appBar: AppBar(
        title: const Text("Bucket List"),
      actions: [InkWell(
        onTap: getData,
        child:const Padding(
          padding:  EdgeInsets.all(8.0),
          child: Icon(Icons.refresh),
        ))],
      ),
      body: RefreshIndicator(
        onRefresh: () async{
          getData();
        },
        child:isLoading?
        const Center(child: CircularProgressIndicator()) 
        :isError 
        ?  errorwidget(errorText: "Error Might Be Occur In Your Code") 
        :listDataWidget() 
      ),
    );
  }
}