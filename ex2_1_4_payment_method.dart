abstract class PaymentMethod {
  void pay(double amount);
}
class CreditCard implements PaymentMethod {
  @override
  void pay(double amount) {
    print('ชำระเงินด้วยบัตรเครดิต จำนวน $amount บาท');
  }
}
class PromptPay implements PaymentMethod {
  @override
  void pay(double amount) {
    print('ชำระเงินด้วย PromptPay จำนวน $amount บาท');
  }
}
class CashOnDelivery implements PaymentMethod {
  @override
  void pay(double amount) {
    print('ชำระเงินปลายทาง จำนวน $amount บาท');
  }
}

void main() {
  List<PaymentMethod> payments = [
    CreditCard(),
    PromptPay(),
    CashOnDelivery(),
  ];

  for (var payment in payments) {
    payment.pay(500);
  }
}