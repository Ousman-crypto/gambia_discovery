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
    print('Welcome to Discover Gambia $name. You belong to $category located in $location. Your whatsapp is $whatsapp');
  }
}

class BusinessDirectory{
  List<Business>businesses = [];

  void addBusiness(Business business){
    businesses.add(business);
  }
  List<Business>searchByCategory(String category){
    List<Business>results = [];
    for(var business in businesses){
      if(business.category == category){
        results.add(business);
      }
    }
    return results;
  }
  void displayAll(){
    for(var business in businesses){
      business.display();
    }
  }
}

void main(){
  BusinessDirectory directory = BusinessDirectory();
  directory.addBusiness(Business(name:'Sukuta Game Station', category: 'Entertainment', location: 'Sukuta', whatsapp: '+220 5432678' ));
  directory.addBusiness(Business(name: 'Bungalow Restaurant', category: 'Restaurant', location: 'Kololi', whatsapp: '+220 9876543'));
  directory.addBusiness(Business(name: 'Abass Berbarshop', category: 'Personal care', location: 'Sukuta', whatsapp: '+220 4747389'));
  directory.addBusiness(Business(name: 'Ocean Bay Restaurant', category: 'Restaurant', location: 'Bakau', whatsapp: '+220 9933884'));
  directory.addBusiness(Business(name: 'Serrekunda Bookstore', category: 'Bookstore', location: 'Serrekunda', whatsapp: '+220 7748843'));

  var restaurants = directory.searchByCategory('Restaurant');
    for(var r in restaurants){
      r.display();
    }
  directory.displayAll();
}