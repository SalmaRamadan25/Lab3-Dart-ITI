// 1. Explain the difference between Class and Object with a real-life example.

// class : blueprint (مخطط) , object : instance of class (نسخة من المخطط)
// example :
class Car {
  int year;
  Car(this.year); // parameterized constructor
}

void main() {
  Car c1 = Car(2025); // object
  print(c1.year);

  // 2. What is a Constructor? What types of constructors does Dart support?
  // constructor is a special method that runs when object is created
  // types : default , parameterized , named

  // 3. How does Dart handle Access Modifiers? 
  // everything is public by default
  // to make variable private => use _ (underscore)
  
  // 4. What is Encapsulation? 
  // encapsulation => hide data (not anyone can access private data)
  
  // example with getter & setter
  BankAccount acc = BankAccount();
  acc.balance = 500; // setter
  print(acc.balance); // getter

  // 5. Why should we use a Setter instead of making a variable public?
  // because setter controls access (validation) 
  // but public variable = anyone can change without rules
}

// Example for Encapsulation
class BankAccount {
  double _balance = 0; // private variable

  // getter
  double get balance => _balance;

  // setter
  set balance(double amount) {
    if (amount >= 0) {
      _balance = amount;
    } else {
      print("Invalid balance!");
    }
  }
}
