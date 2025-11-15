import 'package:bkash/bkash.dart';
import 'package:flutter/cupertino.dart';
void onButtonTap()async{}

 double totelPrice = 350.0;

// bkash
final bkash = Bkash(logResponse: true);

 Future bkashPryment(BuildContext cotext)async{
   try{
     final response = await bkash.pay(context: cotext,
         amount: totelPrice,
         merchantInvoiceNumber: '01747252164');

     print(response.trxId);
     print(response.trxId);

   }on BkashFailure catch(e){
     print(e.message);
   }
 }