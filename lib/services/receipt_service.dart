import 'dart:convert';
import 'package:http/http.dart' as http;


class ReceiptService {


  static Future<void> sendReceipt({
    required String message,
  }) async {


    await http.post(

      Uri.parse(
        "https://your-backend.com/api/receipt",
      ),


      headers: {
        "Content-Type": "application/json",
      },


      body: jsonEncode({

        "message": message

      }),

    );


  }


}