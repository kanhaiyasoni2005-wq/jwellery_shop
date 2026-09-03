import 'package:flutter/material.dart';
import 'package:jwellery_shop/features/bill_book/data/khata_model.dart';
import 'package:jwellery_shop/features/bill_book/domain/khata_provider.dart';
import 'package:provider/provider.dart';

class CreateKhata extends StatelessWidget{
  @override 
  Widget build(BuildContext context) {
    TextEditingController nameController = TextEditingController();
    TextEditingController mobileController = TextEditingController();   
    TextEditingController addressController = TextEditingController();
    TextEditingController noteController = TextEditingController();
    TextEditingController initialBalanceController = TextEditingController(); 
    return Scaffold(
      appBar:  AppBar(title: Text("Create Khata "),),

      body: Padding(padding: EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start ,
          children: [
            Text("full Name"),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: "Enter your Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                
        
                )
              ),
            ),
            SizedBox(height: 20,),
            Text("Mobile Number"),
            TextField(
              controller: mobileController,
              decoration: InputDecoration(
                hintText: "Enter your Mobile number",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
                )
              ),
            ),
            SizedBox(height: 20,),
            Text("Address"),
            TextField(
              controller: addressController ,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: "Entery your Address",
                border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
        
                )
              )
            ),
            SizedBox(height: 20),
            Text("Initial Balance"),
            TextField(
              controller: initialBalanceController,
              decoration: InputDecoration(
                hintText: "Enter your Initial Balnace",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
        
                )
              )
            ),
            SizedBox(height: 20,),
            Text("Note"),
            TextField(
              controller: noteController,
              maxLength: 50,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Enter your Note",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                )
                
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly ,
              children: [
                OutlinedButton(onPressed: (){}, child: Text("cancel")),
                ElevatedButton(onPressed: (){

                 final data = KhataModel(
                    name: nameController.text,
                    mobileno: mobileController.text,
                    address: addressController.text,
                    initialBalance: double.tryParse(initialBalanceController.text) ?? 0.0,
                    note: noteController.text,
                    createdAt: DateTime.now(),
                    updatedAt: DateTime.now(),
                  );
                  context.read<KhataProvider>().addkhata(data);
                  Navigator.pop(context);
                }, child: Text("Save"))
              ],
            )
        
          ],
        ),
      )));
    
  }
}