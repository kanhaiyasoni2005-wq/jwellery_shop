import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:jwellery_shop/app/theme/app_theme.dart';
import 'package:jwellery_shop/bottomnavigation.dart';
import 'package:jwellery_shop/features/api_fatch/domain/metal_provider.dart';
import 'package:jwellery_shop/features/bill_book/domain/khata_provider.dart';
import 'package:jwellery_shop/features/bill_book/domain/transaction.dart';
import 'package:jwellery_shop/features/home/domain/product_provider.dart';
import 'package:jwellery_shop/firebase_options.dart';
import 'package:provider/provider.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options:DefaultFirebaseOptions.currentPlatform,
  );
  runApp
  (
    MultiProvider(
      
      providers: [
       ChangeNotifierProvider(create: (_)=>TransactionProvider()),
        ChangeNotifierProvider(create: (_)=>MetalProvider()),
      ChangeNotifierProvider(create: (_)=>ProductProvider()),
      ChangeNotifierProvider(create: (_)=>KhataProvider())
    ],
    child:  const MyApp()
    ));


   
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      title: 'Flutter Demo',
      theme: AppTheme.lightTheme,
     
      home: Bottomnavigation()
      // MetalScreen(),
      
      // Scaffold(appBar: AppBar(title: Text("kon"),),
      // body: Center(
      //   child: Text("Working"),
      // ),)
    );
  }
}

