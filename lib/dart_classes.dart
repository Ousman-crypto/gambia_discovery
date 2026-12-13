/*class Business{
  String name;
  String category;
  String location;

  bool isOpen;

  Business({
    required this.name,
    required this.category,
    required this.location,
    this.isOpen = true,
});
 void display() {
    print('$name ($category) — $location');
    print(isOpen ? 'Open now' : 'Closed');
  }
}

void main() {
  Business b1 = Business(
    name: 'Sukuta Game Station',
    category: 'Entertainment',
    location: 'Sukuta',
  );
  
  b1.display();

}*/
class Business{
  String name;
  String category;
  String location;
  String whatsapp;
  bool isOpen;

  Business({
    required this.name,
    required this.category,
    required this.location,
    required this.whatsapp,
    this.isOpen = true,
  });

  void display(){
    print('Welcome to Discover Gambia $name. You belong to $category located in $location. Your whatsapp is $whatsapp. ');
    print(isOpen ? 'Open now' : 'Closed');
  }
}
  void main(){
    Business b1 = Business(name: 'Sukuta Game Station', category: 'Entertainment', location: 'Sukuta', whatsapp: '+220 700 1234');
    Business b2 = Business(name: 'Bungalow Restaurant', category: 'Restaurant', location: 'Serrekunda', whatsapp: '+220 553 0000');
    Business b3 = Business(name: 'Abass Barbershop', category: 'Personal care', location: 'Sukuta', whatsapp: '+220 723 4567');

  b1.display();
  b2.display();
  b3.display();
  }

