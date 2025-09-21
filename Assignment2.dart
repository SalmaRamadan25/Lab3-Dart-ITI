class BankAccount {
  int _balance = 0;  

  int get balance => _balance;

  set deposit(int amount) {
    if (amount > 0) {
      _balance += amount;  
    } else {
      print("Amount must be greater than 0");
    }
  }
}

void main() {
  BankAccount b1 = BankAccount();

  b1.deposit = 1000;  
  print("Balance: ${b1.balance}"); 

  b1.deposit = -200;  
  print("Balance: ${b1.balance}");
}
