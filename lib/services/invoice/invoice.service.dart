import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/services/core/api.service.dart';
import 'package:tipapp/services/invoice/dto/create_invoice.dart';
import 'package:tipapp/services/tip/model/tip.dart';

export "model/invoice.dart";

class TipService {
  static Future<CreateInvoiceResponse> createInvoice(String userId, double totalAmount, {Currency currency = Currency.AED}) async {
    final response = await http.post("/invoices", payload: {
      'UserID': userId,
      'PaymentMethod': "paymentMethod456",
      'TotalAmount': totalAmount,
      'Status': true,
      "Currency": currency.toString(),
    });
    return CreateInvoiceResponse.fromJson(response["data"]);
  }

  static Future<double> getBalance() async {
    final response = await http.get("/invoices/balance");
    return response["data"]?["balance"] != null ? double.parse(response["data"]["balance"]) : 0.0;
  }
}
