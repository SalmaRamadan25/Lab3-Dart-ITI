// 1. Class Product
class Product {
  int _id;
  String _name;
  double _price;

  Product(this._id, this._name, this._price);

  // Getter
  int get id => _id;
  String get name => _name;
  double get price => _price;

  // Setter 
  set price(double value) {
    if (value > 0) {
      _price = value;
    } else {
      print("Price must be greater than 0");
    }
  }
}

// 2. Class Cart
class Cart {
  List<Product> products = [];

  void addProduct(Product p) {
    products.add(p);
    print("${p.name} added to cart");
  }

  void removeProduct(Product p) {
    products.remove(p);
    print("${p.name} removed from cart");
  }

  void showCart() {
    double total = 0;
    print("=== Cart Contents ===");
    for (var p in products) {
      print("Product: ${p.name}, Price: ${p.price}");
      total += p.price;
    }
    print("Total Price: $total");
  }
}

// 3. Main
void main() {
  // Create products
  Product p1 = Product(1, "Laptop", 15000);
  Product p2 = Product(2, "Phone", 8000);
  Product p3 = Product(3, "Headphones", 500);

  Cart cart = Cart();

  cart.addProduct(p1);
  cart.addProduct(p2);

  cart.showCart();
}
