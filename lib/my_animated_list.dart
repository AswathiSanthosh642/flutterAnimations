import 'package:flutter/material.dart';

class MyAnimatedList extends StatefulWidget {
  const MyAnimatedList({super.key});

  @override
  State<MyAnimatedList> createState() => _MyAnimatedListState();
}

class _MyAnimatedListState extends State<MyAnimatedList> {
  final List<String> _list=["Aswathi"];
  // final GlobalKey<AnimatedListState> _listkey=GlobalKey();
  final  _listkey=GlobalKey<AnimatedListState>();
  void _additem(String item){
    final length=_list.length;
    _list.add(item);
    _listkey.currentState!.insertItem(length);
  }
  TextEditingController textEditingController=TextEditingController();

  void _removeitem(int index){
    final removeitem=_list[index];
    _list.removeAt(index);
    _listkey.currentState!.removeItem(index,(context,animation){
      return SizeTransition(
        sizeFactor: animation,
        child: Card(
          elevation: 5,
          child: ListTile(
            title: Text("${removeitem}"),
            trailing: IconButton(onPressed: (){
            }, icon: Icon(Icons.delete)),
          ),
        ),);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Animated List"),),
      body: AnimatedList(
        key: _listkey,
        initialItemCount: _list.length ,
        itemBuilder: (BuildContext context,int index,Animation<double> animation){
          return Dismissible(
            key: ValueKey(_list[index]),
            direction: DismissDirection.startToEnd,
            onDismissed: (_)=>_removeitem(index),
            background: Container(
              color: Colors.red,
              alignment: Alignment.center,
              padding: EdgeInsets.only(right: 200),
              child: Icon(Icons.delete,color: Colors.white,),
            ),
            child: SizeTransition(
              sizeFactor: animation,
              child: Card(
                elevation: 5,
                child: ListTile(
                  title: Text("${_list[index]}"),
                  trailing: IconButton(onPressed: (){
                    _removeitem(index);
                  }, icon: Icon(Icons.delete)),
                ),
            ),),
          );
        },  
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        showModalBottomSheet(context: context, builder: (BuildContext context){
          return Container(
            child: Column(
              mainAxisAlignment: .center,
              children: [
                TextField(
                  controller: textEditingController,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(),
                  hintText:"data" ),
                ),
                ElevatedButton(onPressed: (){
                  Navigator.pop(context);
                  _additem(textEditingController.text.trim());
                  setState(() {
                    textEditingController.clear();
                  });
                  },
                child: Text("Add")),
              ],
            ),
          );
        }
        );
      }
      ),
    );
  }
}
