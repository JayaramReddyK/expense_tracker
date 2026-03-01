import 'package:flutter/material.dart';
import 'package:expense_tracker/pages/expense_list_screen.dart';
import 'package:provider/provider.dart';
import 'package:expense_tracker/providers/expense_provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:expense_tracker/models/expense.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  Hive.registerAdapter(ExpenseAdapter());
  await Hive.openBox<Expense>('expenses');
  runApp(const MyApp());
 }

 class MyApp extends StatelessWidget{
   const MyApp({super.key});

   @override
   Widget build(BuildContext context){
    return ChangeNotifierProvider(
      create:(_)=>ExpenseProvider(),
        child: const  MaterialApp(
          debugShowCheckedModeBanner: false,

          home: ExpenseListScreen(),

        ),
    );

  }
 }