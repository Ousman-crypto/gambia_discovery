 String formatBusiness(String name,String category,String location){
    return 'Welcome to Discover Gambia $name. You are located in $location and you belong to $category category';
  }

/* void main(){
  String name = "Abass barbershop";
  String category = "Personal care";
  String location = "Sukuta";

  print(formatBusiness(name, category, location) );
} */
void main(){
  print(formatBusiness("Abass Barbershop", "Personal care", "Sukuta"));
  print(formatBusiness("Bungalow Restaurant", "Restaurant", "Kololi"));
  print(formatBusiness("Sukuta Game Station", "Entertainment", "Sukuta"));

}
