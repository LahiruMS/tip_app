class Invoice {
  final String userId;
  final String paymentMethod;
  final int totalAmount;
  final bool status;
  final int invoiceId;
  final DateTime createdAt;
  final DateTime updatedAt;

  Invoice({
    required this.userId,
    required this.paymentMethod,
    required this.totalAmount,
    required this.status,
    required this.invoiceId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Invoice.fromJson(Map<String, dynamic> json) {
    return Invoice(
      userId: json['UserID'],
      paymentMethod: json['PaymentMethod'],
      totalAmount:
          (json['TotalAmount'] as num).toInt(), // Convert double to int
      status: json['Status'],
      invoiceId: json['InvoiceID'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}

class InvoiceResponse {
  final Invoice invoice;
  final int balance;
  final String message;

  InvoiceResponse({
    required this.invoice,
    required this.balance,
    required this.message,
  });

  factory InvoiceResponse.fromJson(Map<String, dynamic> json) {
    return InvoiceResponse(
      invoice: Invoice.fromJson(json['data']['invoice']),
      balance:
          (json['data']['balance'] as num).toInt(), // Convert double to int
      message: json['message'],
    );
  }
}
