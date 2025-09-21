class User {
  String _username = "";  

  set username(String name) {
    if (name.isNotEmpty) {
      _username = name;
    } else {
      print("Username cannot be empty!");
    }
  }

  String get username => _username;
}

void main() {
  User u1 = User();

  u1.username = "Salma";   
  print(u1.username);      

  u1.username = "";        
  print(u1.username);    
}
