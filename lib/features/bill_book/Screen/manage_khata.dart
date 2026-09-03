import 'package:flutter/material.dart';
import 'package:jwellery_shop/app/constants/app_textstyle.dart';
import 'package:jwellery_shop/features/bill_book/Screen/client_detail_page.dart';
import 'package:jwellery_shop/features/bill_book/Screen/create_Khata.dart';
import 'package:jwellery_shop/features/bill_book/domain/khata_provider.dart';
import 'package:provider/provider.dart';

class manage_khata extends StatefulWidget {
  const manage_khata({super.key});

  @override
  State<manage_khata> createState() => _manage_khataState();
}
class _manage_khataState extends State<manage_khata> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<KhataProvider>().getkhata();
    
  }
  @override
  Widget build(BuildContext context) {
    final khata = context.watch<KhataProvider>().khata;
    return Scaffold(
      appBar: AppBar(title: Text("manage khata"),),
      body: Padding(padding: EdgeInsets.all(20),
     
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Search by name or number",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),

                )
              )
            ),
            SizedBox(height: 20 ,),
            Expanded(
              child: ListView.builder(
                itemCount: khata.length,
                itemBuilder: (context,index){
                final data = khata[index];
                return ListTile(
                  leading: CircleAvatar(child: Icon(Icons.person),),
                  title: Text(data.name,style: AppTextStyles.sectionTitle,),
                  subtitle: Text(data.mobileno,),
                  trailing: IconButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context){
                      return KhataDetailPage(khataId: data.id.toString(), clientName: data.name, initialBalance: data.initialBalance);
                    }));
                  }, icon: Icon(Icons.arrow_forward_ios)),
                );
              }),
            ),
            // Spacer(),
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateKhata()));
            }, child: Text("Add Client"))

          ],
        ),

      ),
    );
}
}