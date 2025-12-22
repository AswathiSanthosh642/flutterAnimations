import 'package:flutter/material.dart';

class MySlivers extends StatelessWidget {
  const MySlivers({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,

            // floating: true,
            //
            // snap: true,

            backgroundColor: Colors.red,
            titleTextStyle:const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600),
            // title: Text("My SliverAppBar"),
            leading: IconButton(onPressed: (){}, icon: Icon(Icons.menu,color: Colors.white,)),
            actions: [
              IconButton(onPressed: (){}, icon: Icon(Icons.settings,color: Colors.white,)),
              IconButton(onPressed: (){}, icon: Icon(Icons.shopping_cart,color: Colors.white,)),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: const Text("My SliverApp Bar",style: TextStyle(color: Colors.white),),
              collapseMode: CollapseMode.pin,
              centerTitle: true,
              background: Stack(
                fit: StackFit.expand,
                children:[
                  Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRICXMByawdmRD0-2ClchdSb30q9EY8K4s61g&s",fit: .cover,),
                  // Container(color: Colors.black.withValues(alpha: .2),),
              ],
            ),
          ),
          ),

          SliverList(delegate: SliverChildBuilderDelegate(
            (context,index){
                return Card(
                  elevation: 6,//bydefault 4
                  margin: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(backgroundColor: Colors.red,),
                    subtitle: Text("List item$index"),
                    trailing: Icon(Icons.eighteen_mp),
                    onTap: (){},
                  ),
                );
            },
            childCount: 30,
            //improves app performance by keeping state alive
            addAutomaticKeepAlives: true,
            //addSemantic for accessibility like showing item is which number(30-40)
            addSemanticIndexes: true,
            //it helps to avoid unnecessary redraws
            addRepaintBoundaries: true,

          ),
          ),
        ],
      ),
    );
  }
}
