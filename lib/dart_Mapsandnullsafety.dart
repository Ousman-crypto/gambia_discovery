void main(){
  List<Map<String,dynamic>>businesses = [
    {
      'name':'Sukuta Game Station',
      'category':'Entertainment',
      'location':'Sukuta',
      'Rating':4.5,
    },
    {
      'name':'Abass Barbershop',
      'category':'Personal care',
      'location':'Sukuta',
      'Rating':4.8,
    },
    {
      'name':'Bungalow Restaurant',
      'category':'Food',
      'location':'Kololi',
      'Rating':4.7,
    },
  ];

  for(var business in businesses){
     print('Business name is ${business['name']} and the category is ${business['category']}. Location is ${business['location']} and rating is ${business['Rating']}');
  }
}