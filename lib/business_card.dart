import 'package:flutter/material.dart';

class BusinessCard extends StatelessWidget{
  final String name;
  final String category;
  final String location;
  final bool isOpen;

  const BusinessCard({
    super.key,
    required this.name,
    required this.category,
    required this.location,
    this.isOpen = true
  });

  @override
  Widget build(BuildContext content){
    return Container(
      margin:const EdgeInsets.all(12),
      padding:const EdgeInsets.all(16),
      decoration:BoxDecoration(
        color:const Color(0xff16213e),
        borderRadius:BorderRadius.circular(16),
        border:Border.all(color:const Color(0xff334155)),
      ),
      child:Column(
        crossAxisAlignment:CrossAxisAlignment.start,
        children:[
          Text(
            name,
            style:const TextStyle(
              color:Colors.white,
              fontSize:18,
              fontWeight:FontWeight.bold,
            ),
          ),
          const SizedBox(height:8),
          Text(
            category,
            style:const TextStyle(color:Color(0xff4ecdc4),fontSize:14),
          ),
          const SizedBox(height:4),
          Text(
            location,
            style:const TextStyle(color:Colors.grey,fontSize:13),
          ),
          const SizedBox(height:8),
          Container(
            padding:const EdgeInsets.symmetric(horizontal:8,vertical:4),
            decoration:BoxDecoration(
              color:isOpen ? Colors.green:Colors.red,
              borderRadius:BorderRadius.circular(8),
            ),
            child:Text(
              isOpen ? 'Open':'Closed',
              style:const TextStyle(color:Colors.white,fontSize:12),
            ),
          ),
        ],
      ),
    );
  }
}